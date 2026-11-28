package com.jo0sef.flow;
/* loaded from: classes.dex */
public class MainActivity extends android.app.Activity {
    static boolean authed = false;
    static com.jo0sef.flow.MainActivity cur = null;
    static int lastTab = -1;
    boolean askedShared;
    boolean askedSupport;
    int bottomInset;
    android.widget.FrameLayout content;
    android.view.View cover;
    boolean locked;
    android.widget.LinearLayout mini;
    android.widget.ImageView miniArt;
    android.widget.ImageView miniPlay;
    android.widget.TextView miniTitle;
    com.jo0sef.flow.MainActivity.UriCb pendingPick;
    boolean pickingFile;
    java.lang.Runnable playListener;
    com.jo0sef.flow.PlayerView playerView;
    android.widget.FrameLayout root;
    boolean supportShowing;
    int tab;
    android.widget.LinearLayout tabbar;
    int topInset;
    com.jo0sef.flow.Screen[] screens = new com.jo0sef.flow.Screen[4];
    android.view.View[] views = new android.view.View[4];
    final java.util.List<android.view.View> overlays = new java.util.ArrayList();

    /* loaded from: classes.dex */
    interface UriCb {
        void on(java.util.List<android.net.Uri> list);
    }

    /* JADX INFO: Access modifiers changed from: package-private */
    /* renamed from: lambda$onCreate$0$com-jo0sef-flow-MainActivity  reason: not valid java name */
    public /* synthetic */ void m64lambda$onCreate$0$comjo0sefflowMainActivity() {
        try {
            com.jo0sef.flow.Updater.auto(this);
        } catch (java.lang.Throwable unused) {
        }
    }

    @Override // android.app.Activity
    protected void onCreate(android.os.Bundle bundle) {
        super.onCreate(bundle);
        cur = this;
        com.jo0sef.flow.S.init(this);
        com.jo0sef.flow.Ui.density = getResources().getDisplayMetrics().density;
        com.jo0sef.flow.Mgr.load();
        try {
            com.jo0sef.flow.Mgr.resumePending();
        } catch (java.lang.Throwable unused) {
        }
        com.jo0sef.flow.Updater.main.postDelayed(new java.lang.Runnable() { // from class: com.jo0sef.flow.MainActivity$$ExternalSyntheticLambda2
            @Override // java.lang.Runnable
            public final void run() {
                com.jo0sef.flow.MainActivity.this.m64lambda$onCreate$0$comjo0sefflowMainActivity();
            }
        }, 4000L);
        com.jo0sef.flow.Engine.init(this);
        com.jo0sef.flow.Engine.updateIfDue();
        if (android.os.Build.VERSION.SDK_INT >= 33 && checkSelfPermission("android.permission.POST_NOTIFICATIONS") != 0) {
            requestPermissions(new java.lang.String[]{"android.permission.POST_NOTIFICATIONS"}, 7);
        }
        getWindow().getDecorView().setSystemUiVisibility((com.jo0sef.flow.S.light() ? 8192 : 0) | 1792);
        getWindow().setStatusBarColor(0);
        getWindow().setNavigationBarColor(0);
        this.topInset = com.jo0sef.flow.Ui.dp(28.0f);
        this.bottomInset = com.jo0sef.flow.Ui.dp(16.0f);
        android.widget.FrameLayout frameLayout = new android.widget.FrameLayout(this);
        this.root = frameLayout;
        frameLayout.setLayoutDirection(com.jo0sef.flow.S.isAr() ? 1 : 0);
        setContentView(this.root);
        this.root.setOnApplyWindowInsetsListener(new android.view.View.OnApplyWindowInsetsListener() { // from class: com.jo0sef.flow.MainActivity$$ExternalSyntheticLambda3
            @Override // android.view.View.OnApplyWindowInsetsListener
            public final android.view.WindowInsets onApplyWindowInsets(android.view.View view, android.view.WindowInsets windowInsets) {
                return com.jo0sef.flow.MainActivity.this.m65lambda$onCreate$1$comjo0sefflowMainActivity(view, windowInsets);
            }
        });
        build();
        handleIntent(getIntent());
    }

    /* JADX INFO: Access modifiers changed from: package-private */
    /* renamed from: lambda$onCreate$1$com-jo0sef-flow-MainActivity  reason: not valid java name */
    public /* synthetic */ android.view.WindowInsets m65lambda$onCreate$1$comjo0sefflowMainActivity(android.view.View view, android.view.WindowInsets windowInsets) {
        int systemWindowInsetTop = windowInsets.getSystemWindowInsetTop();
        int systemWindowInsetBottom = windowInsets.getSystemWindowInsetBottom();
        if (systemWindowInsetTop != this.topInset || systemWindowInsetBottom != this.bottomInset) {
            this.topInset = systemWindowInsetTop;
            this.bottomInset = systemWindowInsetBottom;
            layoutChrome();
        }
        return windowInsets.consumeSystemWindowInsets();
    }

    @Override // android.app.Activity
    protected void onNewIntent(android.content.Intent intent) {
        super.onNewIntent(intent);
        handleIntent(intent);
    }

    void handleIntent(android.content.Intent intent) {
        java.lang.String dataString;
        if (intent == null) {
            return;
        }
        if ("android.intent.action.SEND".equals(intent.getAction())) {
            java.lang.String stringExtra = intent.getStringExtra("android.intent.extra.TEXT");
            if (stringExtra != null) {
                java.util.regex.Matcher matcher = java.util.regex.Pattern.compile("https?://\\S+").matcher(stringExtra);
                if (matcher.find()) {
                    dataString = matcher.group();
                }
            }
            dataString = null;
        } else {
            if ("android.intent.action.VIEW".equals(intent.getAction()) && intent.getData() != null) {
                dataString = intent.getDataString();
            }
            dataString = null;
        }
        if (dataString != null) {
            intent.setAction(null);
            startLink(dataString);
        }
    }

    void build() {
        this.root.removeAllViews();
        this.overlays.clear();
        this.playerView = null;
        this.root.addView(new com.jo0sef.flow.Ui.Aurora(this), new android.widget.FrameLayout.LayoutParams(-1, -1));
        android.widget.FrameLayout frameLayout = new android.widget.FrameLayout(this);
        this.content = frameLayout;
        this.root.addView(frameLayout, new android.widget.FrameLayout.LayoutParams(-1, -1));
        this.screens[0] = new com.jo0sef.flow.AddScreen(this);
        this.screens[1] = new com.jo0sef.flow.DownloadsScreen(this);
        this.screens[2] = new com.jo0sef.flow.FilesScreen(this);
        this.screens[3] = new com.jo0sef.flow.SettingsScreen(this);
        for (int i = 0; i < 4; i++) {
            this.views[i] = this.screens[i].build();
            this.views[i].setVisibility(8);
            this.content.addView(this.views[i], new android.widget.FrameLayout.LayoutParams(-1, -1));
        }
        android.widget.LinearLayout linearLayout = new android.widget.LinearLayout(this);
        this.mini = linearLayout;
        linearLayout.setGravity(16);
        this.mini.setPaddingRelative(com.jo0sef.flow.Ui.dp(10.0f), 0, com.jo0sef.flow.Ui.dp(2.0f), 0);
        com.jo0sef.flow.Ui.glass(this.mini, 24.0f);
        android.widget.ImageView imageView = new android.widget.ImageView(this);
        this.miniArt = imageView;
        imageView.setScaleType(android.widget.ImageView.ScaleType.CENTER_CROP);
        this.miniArt.setClipToOutline(true);
        this.miniArt.setOutlineProvider(new android.view.ViewOutlineProvider() { // from class: com.jo0sef.flow.MainActivity.1
            @Override // android.view.ViewOutlineProvider
            public void getOutline(android.view.View view, android.graphics.Outline outline) {
                outline.setRoundRect(0, 0, view.getWidth(), view.getHeight(), com.jo0sef.flow.Ui.dp(9.0f));
            }
        });
        this.mini.addView(this.miniArt, com.jo0sef.flow.Ui.lp(com.jo0sef.flow.Ui.dp(40.0f), com.jo0sef.flow.Ui.dp(40.0f)));
        android.widget.TextView tv = com.jo0sef.flow.Ui.tv(this, "", 14.0f, true, com.jo0sef.flow.S.text());
        this.miniTitle = tv;
        tv.setMaxLines(1);
        this.miniTitle.setEllipsize(android.text.TextUtils.TruncateAt.END);
        this.miniTitle.setPaddingRelative(com.jo0sef.flow.Ui.dp(10.0f), 0, com.jo0sef.flow.Ui.dp(6.0f), 0);
        this.mini.addView(this.miniTitle, com.jo0sef.flow.Ui.lpw(1.0f));
        android.widget.ImageView iconBtn = com.jo0sef.flow.Ui.iconBtn(this, com.jo0sef.flow.R.drawable.ic_play, 46.0f, 24.0f, com.jo0sef.flow.S.text(), new android.view.View.OnClickListener() { // from class: com.jo0sef.flow.MainActivity$$ExternalSyntheticLambda5
            @Override // android.view.View.OnClickListener
            public final void onClick(android.view.View view) {
                com.jo0sef.flow.Player.toggle();
            }
        });
        this.miniPlay = iconBtn;
        this.mini.addView(iconBtn);
        this.mini.addView(com.jo0sef.flow.Ui.iconBtn(this, com.jo0sef.flow.R.drawable.ic_close, 46.0f, 20.0f, com.jo0sef.flow.S.sub(), new android.view.View.OnClickListener() { // from class: com.jo0sef.flow.MainActivity$$ExternalSyntheticLambda6
            @Override // android.view.View.OnClickListener
            public final void onClick(android.view.View view) {
                com.jo0sef.flow.MainActivity.this.m56lambda$build$3$comjo0sefflowMainActivity(view);
            }
        }));
        this.mini.setOnClickListener(new android.view.View.OnClickListener() { // from class: com.jo0sef.flow.MainActivity$$ExternalSyntheticLambda7
            @Override // android.view.View.OnClickListener
            public final void onClick(android.view.View view) {
                com.jo0sef.flow.MainActivity.this.m57lambda$build$4$comjo0sefflowMainActivity(view);
            }
        });
        this.mini.setVisibility(8);
        this.root.addView(this.mini, new android.widget.FrameLayout.LayoutParams(-1, com.jo0sef.flow.Ui.dp(56.0f), 80));
        android.widget.LinearLayout linearLayout2 = new android.widget.LinearLayout(this);
        this.tabbar = linearLayout2;
        linearLayout2.setGravity(16);
        this.tabbar.setPaddingRelative(com.jo0sef.flow.Ui.dp(4.0f), com.jo0sef.flow.Ui.dp(6.0f), com.jo0sef.flow.Ui.dp(4.0f), com.jo0sef.flow.Ui.dp(6.0f));
        this.tabbar.setBackgroundColor(com.jo0sef.flow.S.light() ? -419956484 : com.jo0sef.flow.S.black() ? -234881024 : -435944442);
        int[] iArr = {com.jo0sef.flow.R.drawable.ic_add, com.jo0sef.flow.R.drawable.ic_download, com.jo0sef.flow.R.drawable.ic_folder, com.jo0sef.flow.R.drawable.ic_settings};
        java.lang.String[] strArr = {com.jo0sef.flow.S.t("Add"), com.jo0sef.flow.S.t("Downloads"), com.jo0sef.flow.S.t("Files"), com.jo0sef.flow.S.t("Settings")};
        for (final int i2 = 0; i2 < 4; i2++) {
            android.widget.LinearLayout linearLayout3 = new android.widget.LinearLayout(this);
            linearLayout3.setOrientation(1);
            linearLayout3.setGravity(17);
            linearLayout3.setTag(java.lang.Integer.valueOf(i2));
            android.widget.ImageView icon = com.jo0sef.flow.Ui.icon(this, iArr[i2], 26.0f, com.jo0sef.flow.S.sub());
            android.widget.LinearLayout.LayoutParams layoutParams = new android.widget.LinearLayout.LayoutParams(com.jo0sef.flow.Ui.dp(26.0f), com.jo0sef.flow.Ui.dp(26.0f));
            layoutParams.gravity = 1;
            linearLayout3.addView(icon, layoutParams);
            android.widget.TextView tv2 = com.jo0sef.flow.Ui.tv(this, strArr[i2], 11.0f, true, com.jo0sef.flow.S.sub());
            tv2.setPaddingRelative(0, com.jo0sef.flow.Ui.dp(3.0f), 0, 0);
            tv2.setMaxLines(1);
            tv2.setGravity(17);
            linearLayout3.addView(tv2, new android.widget.LinearLayout.LayoutParams(-1, -2));
            linearLayout3.setOnClickListener(new android.view.View.OnClickListener() { // from class: com.jo0sef.flow.MainActivity$$ExternalSyntheticLambda8
                @Override // android.view.View.OnClickListener
                public final void onClick(android.view.View view) {
                    com.jo0sef.flow.MainActivity.this.m58lambda$build$5$comjo0sefflowMainActivity(i2, view);
                }
            });
            this.tabbar.addView(linearLayout3, com.jo0sef.flow.Ui.lpw(1.0f));
            ((android.widget.LinearLayout.LayoutParams) linearLayout3.getLayoutParams()).height = -1;
        }
        this.root.addView(this.tabbar, new android.widget.FrameLayout.LayoutParams(-1, com.jo0sef.flow.Ui.dp(60.0f), 80));
        this.playListener = new java.lang.Runnable() { // from class: com.jo0sef.flow.MainActivity$$ExternalSyntheticLambda9
            @Override // java.lang.Runnable
            public final void run() {
                com.jo0sef.flow.MainActivity.this.playerChanged();
            }
        };
        com.jo0sef.flow.Player.listeners.add(this.playListener);
        layoutChrome();
        if (lastTab < 0) {
            lastTab = java.lang.Math.max(0, java.lang.Math.min(2, com.jo0sef.flow.S.sp.getInt("hometab", 0)));
        }
        selectTab(java.lang.Math.max(0, java.lang.Math.min(3, lastTab)));
        playerChanged();
    }

    /* JADX INFO: Access modifiers changed from: package-private */
    /* renamed from: lambda$build$3$com-jo0sef-flow-MainActivity  reason: not valid java name */
    public /* synthetic */ void m56lambda$build$3$comjo0sefflowMainActivity(android.view.View view) {
        stopPlayer();
    }

    /* JADX INFO: Access modifiers changed from: package-private */
    /* renamed from: lambda$build$4$com-jo0sef-flow-MainActivity  reason: not valid java name */
    public /* synthetic */ void m57lambda$build$4$comjo0sefflowMainActivity(android.view.View view) {
        openPlayer();
    }

    /* JADX INFO: Access modifiers changed from: package-private */
    /* renamed from: lambda$build$5$com-jo0sef-flow-MainActivity  reason: not valid java name */
    public /* synthetic */ void m58lambda$build$5$comjo0sefflowMainActivity(int i, android.view.View view) {
        if (i == this.tab && i == 2) {
            ((com.jo0sef.flow.FilesScreen) this.screens[2]).goRoot();
        }
        selectTab(i);
    }

    @Override // android.app.Activity
    protected void onDestroy() {
        com.jo0sef.flow.Player.listeners.remove(this.playListener);
        com.jo0sef.flow.PlayerView playerView = this.playerView;
        if (playerView != null) {
            playerView.detach();
        }
        super.onDestroy();
        if (cur == this) {
            cur = null;
        }
    }

    void layoutChrome() {
        android.widget.FrameLayout.LayoutParams layoutParams = (android.widget.FrameLayout.LayoutParams) this.tabbar.getLayoutParams();
        layoutParams.setMargins(0, 0, 0, 0);
        layoutParams.height = com.jo0sef.flow.Ui.dp(60.0f) + this.bottomInset;
        this.tabbar.setPaddingRelative(com.jo0sef.flow.Ui.dp(4.0f), com.jo0sef.flow.Ui.dp(6.0f), com.jo0sef.flow.Ui.dp(4.0f), com.jo0sef.flow.Ui.dp(6.0f) + this.bottomInset);
        this.tabbar.setLayoutParams(layoutParams);
        int dp = com.jo0sef.flow.Ui.dp(60.0f) + this.bottomInset + com.jo0sef.flow.Ui.dp(8.0f);
        android.widget.FrameLayout.LayoutParams layoutParams2 = (android.widget.FrameLayout.LayoutParams) this.mini.getLayoutParams();
        layoutParams2.setMargins(com.jo0sef.flow.Ui.dp(18.0f), 0, com.jo0sef.flow.Ui.dp(18.0f), dp);
        this.mini.setLayoutParams(layoutParams2);
        updateContentMargin();
        this.content.setPaddingRelative(0, this.topInset, 0, 0);
    }

    void updateContentMargin() {
        int dp = com.jo0sef.flow.Ui.dp(60.0f) + this.bottomInset;
        boolean z = this.mini.getVisibility() == 0;
        android.widget.FrameLayout.LayoutParams layoutParams = (android.widget.FrameLayout.LayoutParams) this.content.getLayoutParams();
        layoutParams.bottomMargin = dp + (z ? com.jo0sef.flow.Ui.dp(64.0f) : 0);
        this.content.setLayoutParams(layoutParams);
    }

    /* JADX INFO: Access modifiers changed from: package-private */
    public void selectTab(int i) {
        if (i != this.tab || this.views[i].getVisibility() != 0) {
            this.screens[this.tab].onHide();
        }
        this.tab = i;
        lastTab = i;
        int i2 = 0;
        while (i2 < 4) {
            this.views[i2].setVisibility(i2 == i ? 0 : 8);
            i2++;
        }
        int i3 = 0;
        while (i3 < 4) {
            android.widget.LinearLayout linearLayout = (android.widget.LinearLayout) this.tabbar.getChildAt(i3);
            int accent = i3 == i ? com.jo0sef.flow.S.accent() : com.jo0sef.flow.S.light() ? -7696743 : -7434605;
            ((android.widget.ImageView) linearLayout.getChildAt(0)).setColorFilter(accent);
            ((android.widget.TextView) linearLayout.getChildAt(1)).setTextColor(accent);
            linearLayout.setBackground(null);
            i3++;
        }
        this.screens[i].onShow();
    }

    /* JADX INFO: Access modifiers changed from: package-private */
    public void rebuild() {
        recreate();
    }

    /* JADX INFO: Access modifiers changed from: package-private */
    public void refreshFiles() {
        ((com.jo0sef.flow.FilesScreen) this.screens[2]).reload();
    }

    /* JADX INFO: Access modifiers changed from: package-private */
    public void showInFiles(java.io.File file) {
        selectTab(2);
        com.jo0sef.flow.FilesScreen filesScreen = (com.jo0sef.flow.FilesScreen) this.screens[2];
        if (file == null || !file.exists()) {
            file = com.jo0sef.flow.S.docs();
        }
        filesScreen.open(file);
    }

    /* JADX INFO: Access modifiers changed from: package-private */
    public void openTrash() {
        overlay(new com.jo0sef.flow.TrashView(this));
    }

    /* JADX INFO: Access modifiers changed from: package-private */
    public void openBrowser() {
        overlay(new com.jo0sef.flow.BrowserView(this));
    }

    /* JADX INFO: Access modifiers changed from: package-private */
    public void openTools() {
        overlay(new com.jo0sef.flow.ToolsView(this));
    }

    void overlay(android.view.View view) {
        this.overlays.add(view);
        this.root.addView(view, new android.widget.FrameLayout.LayoutParams(-1, -1));
    }

    /* JADX INFO: Access modifiers changed from: package-private */
    public void closeOverlay(android.view.View view) {
        this.overlays.remove(view);
        this.root.removeView(view);
        com.jo0sef.flow.PlayerView playerView = this.playerView;
        if (view == playerView) {
            playerView.detach();
            this.playerView = null;
            playerChanged();
        }
        if ((view instanceof com.jo0sef.flow.TrashView) || (view instanceof com.jo0sef.flow.ToolsView)) {
            refreshFiles();
        }
    }

    @Override // android.app.Activity
    public void onBackPressed() {
        if (this.overlays.isEmpty()) {
            if (this.screens[this.tab].back()) {
                return;
            }
            moveTaskToBack(true);
            return;
        }
        java.util.List<android.view.View> list = this.overlays;
        android.view.View view = list.get(list.size() - 1);
        if (view instanceof com.jo0sef.flow.BrowserView) {
            com.jo0sef.flow.BrowserView browserView = (com.jo0sef.flow.BrowserView) view;
            if (browserView.web.canGoBack()) {
                browserView.web.goBack();
                return;
            }
        }
        if (view == this.playerView) {
            minimizePlayer();
        } else {
            closeOverlay(view);
        }
    }

    /* JADX INFO: Access modifiers changed from: package-private */
    public void showImage(final java.io.File file) {
        final android.widget.FrameLayout frameLayout = new android.widget.FrameLayout(this);
        frameLayout.setBackgroundColor(-16777216);
        frameLayout.setClickable(true);
        final android.widget.ImageView imageView = new android.widget.ImageView(this);
        imageView.setScaleType(android.widget.ImageView.ScaleType.FIT_CENTER);
        imageView.setImageBitmap(com.jo0sef.flow.Thumbs.decodeFile(file, 2048));
        frameLayout.addView(imageView, new android.widget.FrameLayout.LayoutParams(-1, -1));
        final android.view.ScaleGestureDetector scaleGestureDetector = new android.view.ScaleGestureDetector(this, new android.view.ScaleGestureDetector.SimpleOnScaleGestureListener() { // from class: com.jo0sef.flow.MainActivity.2
            float s = 1.0f;

            @Override // android.view.ScaleGestureDetector.SimpleOnScaleGestureListener, android.view.ScaleGestureDetector.OnScaleGestureListener
            public boolean onScale(android.view.ScaleGestureDetector scaleGestureDetector2) {
                float max = java.lang.Math.max(1.0f, java.lang.Math.min(5.0f, this.s * scaleGestureDetector2.getScaleFactor()));
                this.s = max;
                imageView.setScaleX(max);
                imageView.setScaleY(this.s);
                return true;
            }
        });
        imageView.setOnTouchListener(new android.view.View.OnTouchListener() { // from class: com.jo0sef.flow.MainActivity$$ExternalSyntheticLambda15
            @Override // android.view.View.OnTouchListener
            public final boolean onTouch(android.view.View view, android.view.MotionEvent motionEvent) {
                return com.jo0sef.flow.MainActivity.lambda$showImage$6(scaleGestureDetector, view, motionEvent);
            }
        });
        android.widget.LinearLayout linearLayout = new android.widget.LinearLayout(this);
        linearLayout.setGravity(16);
        linearLayout.setPaddingRelative(com.jo0sef.flow.Ui.dp(6.0f), 0, com.jo0sef.flow.Ui.dp(6.0f), 0);
        com.jo0sef.flow.Ui.glass(linearLayout, 26.0f);
        linearLayout.addView(com.jo0sef.flow.Ui.iconBtn(this, com.jo0sef.flow.R.drawable.ic_back, 48.0f, 24.0f, -1, new android.view.View.OnClickListener() { // from class: com.jo0sef.flow.MainActivity$$ExternalSyntheticLambda16
            @Override // android.view.View.OnClickListener
            public final void onClick(android.view.View view) {
                com.jo0sef.flow.MainActivity.this.m69lambda$showImage$7$comjo0sefflowMainActivity(frameLayout, view);
            }
        }));
        android.widget.TextView tv = com.jo0sef.flow.Ui.tv(this, com.jo0sef.flow.S.cleanTitle(file.getName()), 15.0f, true, -1);
        tv.setMaxLines(1);
        tv.setEllipsize(android.text.TextUtils.TruncateAt.MIDDLE);
        linearLayout.addView(tv, com.jo0sef.flow.Ui.lpw(1.0f));
        linearLayout.addView(com.jo0sef.flow.Ui.iconBtn(this, com.jo0sef.flow.R.drawable.ic_more, 48.0f, 22.0f, -1, new android.view.View.OnClickListener() { // from class: com.jo0sef.flow.MainActivity$$ExternalSyntheticLambda17
            @Override // android.view.View.OnClickListener
            public final void onClick(android.view.View view) {
                com.jo0sef.flow.MainActivity.this.m71lambda$showImage$9$comjo0sefflowMainActivity(file, view);
            }
        }));
        android.widget.FrameLayout.LayoutParams layoutParams = new android.widget.FrameLayout.LayoutParams(-1, com.jo0sef.flow.Ui.dp(52.0f), 48);
        layoutParams.setMargins(com.jo0sef.flow.Ui.dp(14.0f), this.topInset + com.jo0sef.flow.Ui.dp(8.0f), com.jo0sef.flow.Ui.dp(14.0f), 0);
        frameLayout.addView(linearLayout, layoutParams);
        overlay(frameLayout);
    }

    /* JADX INFO: Access modifiers changed from: package-private */
    public static /* synthetic */ boolean lambda$showImage$6(android.view.ScaleGestureDetector scaleGestureDetector, android.view.View view, android.view.MotionEvent motionEvent) {
        scaleGestureDetector.onTouchEvent(motionEvent);
        return true;
    }

    /* JADX INFO: Access modifiers changed from: package-private */
    /* renamed from: lambda$showImage$7$com-jo0sef-flow-MainActivity  reason: not valid java name */
    public /* synthetic */ void m69lambda$showImage$7$comjo0sefflowMainActivity(android.widget.FrameLayout frameLayout, android.view.View view) {
        closeOverlay(frameLayout);
    }

    /* JADX INFO: Access modifiers changed from: package-private */
    /* renamed from: lambda$showImage$8$com-jo0sef-flow-MainActivity  reason: not valid java name */
    public /* synthetic */ void m70lambda$showImage$8$comjo0sefflowMainActivity(java.io.File file, int i) {
        if (i == 0) {
            com.jo0sef.flow.Actions.share(this, file);
        } else {
            com.jo0sef.flow.Actions.saveToDevice(this, file);
        }
    }

    /* JADX INFO: Access modifiers changed from: package-private */
    /* renamed from: lambda$showImage$9$com-jo0sef-flow-MainActivity  reason: not valid java name */
    public /* synthetic */ void m71lambda$showImage$9$comjo0sefflowMainActivity(final java.io.File file, android.view.View view) {
        com.jo0sef.flow.Ui.choose(this, file.getName(), new java.lang.String[]{com.jo0sef.flow.S.t("Share"), com.jo0sef.flow.S.t("Save to device")}, new com.jo0sef.flow.Ui.Pick() { // from class: com.jo0sef.flow.MainActivity$$ExternalSyntheticLambda0
            @Override // com.jo0sef.flow.Ui.Pick
            public final void on(int i) {
                com.jo0sef.flow.MainActivity.this.m70lambda$showImage$8$comjo0sefflowMainActivity(file, i);
            }
        });
    }

    /* JADX INFO: Access modifiers changed from: package-private */
    public void playFile(java.io.File file) {
        com.jo0sef.flow.PlayerView playerView = this.playerView;
        if (playerView != null) {
            closeOverlay(playerView);
        }
        com.jo0sef.flow.Player.start(this, file);
        openPlayer();
    }

    void openPlayer() {
        if (com.jo0sef.flow.Player.active() && this.playerView == null) {
            com.jo0sef.flow.PlayerView playerView = new com.jo0sef.flow.PlayerView(this);
            this.playerView = playerView;
            overlay(playerView);
            playerChanged();
        }
    }

    /* JADX INFO: Access modifiers changed from: package-private */
    public void minimizePlayer() {
        com.jo0sef.flow.PlayerView playerView = this.playerView;
        if (playerView != null) {
            closeOverlay(playerView);
        }
    }

    /* JADX INFO: Access modifiers changed from: package-private */
    public void stopPlayer() {
        com.jo0sef.flow.PlayerView playerView = this.playerView;
        if (playerView != null) {
            closeOverlay(playerView);
        }
        com.jo0sef.flow.Player.stop();
    }

    /* JADX INFO: Access modifiers changed from: package-private */
    public void playerChanged() {
        boolean z = com.jo0sef.flow.Player.active() && this.playerView == null;
        boolean z2 = this.mini.getVisibility() == 0;
        this.mini.setVisibility(z ? 0 : 8);
        if (z != z2) {
            updateContentMargin();
        }
        if (z) {
            this.miniTitle.setText(com.jo0sef.flow.Player.title);
            this.miniPlay.setImageResource(com.jo0sef.flow.Player.playing() ? com.jo0sef.flow.R.drawable.ic_pause : com.jo0sef.flow.R.drawable.ic_play);
            if (com.jo0sef.flow.Player.cover != null) {
                this.miniArt.setImageBitmap(com.jo0sef.flow.Player.cover);
                this.miniArt.setBackground(null);
            } else {
                this.miniArt.setImageResource(com.jo0sef.flow.Player.audio ? com.jo0sef.flow.R.drawable.ic_music : com.jo0sef.flow.R.drawable.ic_movie);
                this.miniArt.setColorFilter(com.jo0sef.flow.S.accent());
                this.miniArt.setBackground(com.jo0sef.flow.Ui.rect(com.jo0sef.flow.S.alpha(com.jo0sef.flow.S.accent(), 0.2f), 9.0f));
                this.miniArt.setPaddingRelative(com.jo0sef.flow.Ui.dp(8.0f), com.jo0sef.flow.Ui.dp(8.0f), com.jo0sef.flow.Ui.dp(8.0f), com.jo0sef.flow.Ui.dp(8.0f));
            }
            if (com.jo0sef.flow.Player.cover != null) {
                this.miniArt.clearColorFilter();
                this.miniArt.setPaddingRelative(0, 0, 0, 0);
            }
        }
    }

    @Override // android.app.Activity
    protected void onStop() {
        super.onStop();
        if (!com.jo0sef.flow.Player.audio) {
            com.jo0sef.flow.Player.setSurface(null);
        }
        if (com.jo0sef.flow.S.sp.getBoolean("applock", false) && com.jo0sef.flow.S.sp.getBoolean("lockleave", true) && !this.pickingFile) {
            authed = false;
        }
    }

    /* JADX INFO: Access modifiers changed from: package-private */
    /* renamed from: maybeSupport */
    public void m66lambda$onResume$13$comjo0sefflowMainActivity() {
        if (isFinishing() || isDestroyed() || this.supportShowing) {
            return;
        }
        java.lang.String format = new java.text.SimpleDateFormat("yyyyMMdd", java.util.Locale.US).format(new java.util.Date());
        if (this.askedSupport || format.equals(com.jo0sef.flow.S.sp.getString("supportDay", ""))) {
            folderPrompt();
            return;
        }
        this.supportShowing = true;
        this.askedSupport = true;
        com.jo0sef.flow.S.sp.edit().putString("supportDay", format).apply();
        android.app.AlertDialog create = com.jo0sef.flow.Ui.builder(this).setTitle("\u200fادعم Flow").setMessage("\u200fFlow مجاني، وتعبت فيه عشان يفيدك ❤\n\u200fلو عجبك وحابب تدعمني، تقدر تدعمني على إنستا باي أو اتصالات كاش.\n\u200fشكرا لاستخدامك Flow.").setPositiveButton("InstaPay", new android.content.DialogInterface.OnClickListener() { // from class: com.jo0sef.flow.MainActivity$$ExternalSyntheticLambda22
            @Override // android.content.DialogInterface.OnClickListener
            public final void onClick(android.content.DialogInterface dialogInterface, int i) {
                com.jo0sef.flow.MainActivity.this.m61lambda$maybeSupport$10$comjo0sefflowMainActivity(dialogInterface, i);
            }
        }).setNeutralButton("انسخ رقم كاش", new android.content.DialogInterface.OnClickListener() { // from class: com.jo0sef.flow.MainActivity$$ExternalSyntheticLambda23
            @Override // android.content.DialogInterface.OnClickListener
            public final void onClick(android.content.DialogInterface dialogInterface, int i) {
                com.jo0sef.flow.MainActivity.this.m62lambda$maybeSupport$11$comjo0sefflowMainActivity(dialogInterface, i);
            }
        }).setNegativeButton("بعدين", (android.content.DialogInterface.OnClickListener) null).create();
        create.setOnDismissListener(new android.content.DialogInterface.OnDismissListener() { // from class: com.jo0sef.flow.MainActivity$$ExternalSyntheticLambda24
            @Override // android.content.DialogInterface.OnDismissListener
            public final void onDismiss(android.content.DialogInterface dialogInterface) {
                com.jo0sef.flow.MainActivity.this.m63lambda$maybeSupport$12$comjo0sefflowMainActivity(dialogInterface);
            }
        });
        create.setCanceledOnTouchOutside(false);
        create.setCancelable(false);
        com.jo0sef.flow.Ui.show(create);
        try {
            create.getWindow().getDecorView().setLayoutDirection(1);
            android.widget.TextView textView = (android.widget.TextView) create.findViewById(16908299);
            if (textView != null) {
                textView.setTextDirection(4);
                textView.setTextAlignment(5);
            }
            int identifier = getResources().getIdentifier("alertTitle", "id", "android");
            android.widget.TextView textView2 = identifier != 0 ? (android.widget.TextView) create.findViewById(identifier) : null;
            if (textView2 != null) {
                textView2.setTextDirection(4);
                textView2.setTextAlignment(5);
            }
        } catch (java.lang.Throwable unused) {
        }
    }

    /* JADX INFO: Access modifiers changed from: package-private */
    /* renamed from: lambda$maybeSupport$10$com-jo0sef-flow-MainActivity  reason: not valid java name */
    public /* synthetic */ void m61lambda$maybeSupport$10$comjo0sefflowMainActivity(android.content.DialogInterface dialogInterface, int i) {
        try {
            startActivity(new android.content.Intent("android.intent.action.VIEW", android.net.Uri.parse("https://ipn.eg/S/youssefelbaheriy/instapay/0sXT6v")));
        } catch (java.lang.Throwable unused) {
        }
    }

    /* JADX INFO: Access modifiers changed from: package-private */
    /* renamed from: lambda$maybeSupport$11$com-jo0sef-flow-MainActivity  reason: not valid java name */
    public /* synthetic */ void m62lambda$maybeSupport$11$comjo0sefflowMainActivity(android.content.DialogInterface dialogInterface, int i) {
        ((android.content.ClipboardManager) getSystemService("clipboard")).setPrimaryClip(android.content.ClipData.newPlainText("u", "01551295248"));
        com.jo0sef.flow.Ui.toast(this, "اتنسخ: 01551295248");
    }

    /* JADX INFO: Access modifiers changed from: package-private */
    /* renamed from: lambda$maybeSupport$12$com-jo0sef-flow-MainActivity  reason: not valid java name */
    public /* synthetic */ void m63lambda$maybeSupport$12$comjo0sefflowMainActivity(android.content.DialogInterface dialogInterface) {
        this.supportShowing = false;
        try {
            folderPrompt();
        } catch (java.lang.Throwable unused) {
        }
    }

    @Override // android.app.Activity
    protected void onResume() {
        super.onResume();
        this.root.postDelayed(new java.lang.Runnable() { // from class: com.jo0sef.flow.MainActivity$$ExternalSyntheticLambda13
            @Override // java.lang.Runnable
            public final void run() {
                com.jo0sef.flow.MainActivity.this.m66lambda$onResume$13$comjo0sefflowMainActivity();
            }
        }, 1000L);
        if (com.jo0sef.flow.S.sharedAllowed()) {
            new java.lang.Thread(new java.lang.Runnable() { // from class: com.jo0sef.flow.MainActivity$$ExternalSyntheticLambda14
                @Override // java.lang.Runnable
                public final void run() {
                    com.jo0sef.flow.MainActivity.this.m68lambda$onResume$15$comjo0sefflowMainActivity();
                }
            }).start();
        }
    }

    /* JADX INFO: Access modifiers changed from: package-private */
    /* renamed from: lambda$onResume$14$com-jo0sef-flow-MainActivity  reason: not valid java name */
    public /* synthetic */ void m67lambda$onResume$14$comjo0sefflowMainActivity(int i) {
        try {
            refreshFiles();
            com.jo0sef.flow.Ui.toast(this, com.jo0sef.flow.S.l("Imported from the Flow folder: ", "اتستورد من فولدر Flow: ") + i);
        } catch (java.lang.Throwable unused) {
        }
    }

    /* JADX INFO: Access modifiers changed from: package-private */
    /* renamed from: lambda$onResume$15$com-jo0sef-flow-MainActivity  reason: not valid java name */
    public /* synthetic */ void m68lambda$onResume$15$comjo0sefflowMainActivity() {
        final int syncShared = com.jo0sef.flow.S.syncShared();
        if (syncShared > 0) {
            runOnUiThread(new java.lang.Runnable() { // from class: com.jo0sef.flow.MainActivity$$ExternalSyntheticLambda11
                @Override // java.lang.Runnable
                public final void run() {
                    com.jo0sef.flow.MainActivity.this.m67lambda$onResume$14$comjo0sefflowMainActivity(syncShared);
                }
            });
        }
    }

    void folderPrompt() {
        if (com.jo0sef.flow.S.sharedAllowed() || this.supportShowing || isFinishing() || isDestroyed() || this.askedShared || com.jo0sef.flow.S.sp.getBoolean("sharedAsked", false) || this.screens == null) {
            return;
        }
        this.askedShared = true;
        com.jo0sef.flow.S.sp.edit().putBoolean("sharedAsked", true).apply();
        com.jo0sef.flow.Ui.confirm(this, com.jo0sef.flow.S.l("Create the Flow folder?", "نعمل فولدر Flow؟"), com.jo0sef.flow.S.l("Flow can create a \"Flow\" folder in your phone storage. Drop files or folders into it and they appear in the app when you open it. This needs \"All files access\".", "Flow يقدر يعمل فولدر اسمه Flow في ذاكرة الموبايل. حط فيه ملفات أو فولدرات وهتظهر في التطبيق أول ما تفتحه. ده محتاج صلاحية \"الوصول لكل الملفات\"."), com.jo0sef.flow.S.l("Allow", "اسمح"), new java.lang.Runnable() { // from class: com.jo0sef.flow.MainActivity$$ExternalSyntheticLambda4
            @Override // java.lang.Runnable
            public final void run() {
                com.jo0sef.flow.MainActivity.this.m60lambda$folderPrompt$16$comjo0sefflowMainActivity();
            }
        });
    }

    /* JADX INFO: Access modifiers changed from: package-private */
    /* renamed from: askShared */
    public void m60lambda$folderPrompt$16$comjo0sefflowMainActivity() {
        try {
            if (android.os.Build.VERSION.SDK_INT >= 30) {
                this.pickingFile = true;
                try {
                    startActivity(new android.content.Intent("android.settings.MANAGE_APP_ALL_FILES_ACCESS_PERMISSION", android.net.Uri.parse("package:" + getPackageName())));
                } catch (java.lang.Exception unused) {
                    startActivity(new android.content.Intent("android.settings.MANAGE_ALL_FILES_ACCESS_PERMISSION"));
                }
            } else if (android.os.Build.VERSION.SDK_INT < 29) {
                requestPermissions(new java.lang.String[]{"android.permission.READ_EXTERNAL_STORAGE", "android.permission.WRITE_EXTERNAL_STORAGE"}, 8);
            }
        } catch (java.lang.Throwable unused2) {
        }
    }

    @Override // android.app.Activity
    public void onRequestPermissionsResult(int i, java.lang.String[] strArr, int[] iArr) {
        super.onRequestPermissionsResult(i, strArr, iArr);
        if (i == 8) {
            onResume();
        }
    }

    /* JADX INFO: Access modifiers changed from: package-private */
    public void pickFolder(com.jo0sef.flow.MainActivity.UriCb uriCb) {
        this.pendingPick = uriCb;
        this.pickingFile = true;
        startActivityForResult(new android.content.Intent("android.intent.action.OPEN_DOCUMENT_TREE"), 13);
    }

    @Override // android.app.Activity
    protected void onStart() {
        super.onStart();
        checkLock();
    }

    void checkLock() {
        if (com.jo0sef.flow.S.sp.getBoolean("applock", false) && !authed && this.cover == null) {
            android.app.KeyguardManager keyguardManager = (android.app.KeyguardManager) getSystemService("keyguard");
            if (keyguardManager == null || !keyguardManager.isDeviceSecure()) {
                authed = true;
                return;
            }
            android.widget.FrameLayout frameLayout = new android.widget.FrameLayout(this);
            this.cover = frameLayout;
            frameLayout.setBackgroundColor(com.jo0sef.flow.S.bg());
            this.cover.setClickable(true);
            ((android.widget.FrameLayout) this.cover).addView(com.jo0sef.flow.Ui.ctr(com.jo0sef.flow.Ui.tv(this, com.jo0sef.flow.S.l("Flow is locked. Tap to unlock.", "فلو مقفول. اضغط للفتح."), 16.0f, true)), new android.widget.FrameLayout.LayoutParams(-1, -2, 17));
            this.cover.setOnClickListener(new android.view.View.OnClickListener() { // from class: com.jo0sef.flow.MainActivity$$ExternalSyntheticLambda21
                @Override // android.view.View.OnClickListener
                public final void onClick(android.view.View view) {
                    com.jo0sef.flow.MainActivity.this.m59lambda$checkLock$17$comjo0sefflowMainActivity(view);
                }
            });
            this.root.addView(this.cover, new android.widget.FrameLayout.LayoutParams(-1, -1));
            askAuth();
        }
    }

    /* JADX INFO: Access modifiers changed from: package-private */
    /* renamed from: lambda$checkLock$17$com-jo0sef-flow-MainActivity  reason: not valid java name */
    public /* synthetic */ void m59lambda$checkLock$17$comjo0sefflowMainActivity(android.view.View view) {
        askAuth();
    }

    void askAuth() {
        android.content.Intent createConfirmDeviceCredentialIntent = ((android.app.KeyguardManager) getSystemService("keyguard")).createConfirmDeviceCredentialIntent("Flow", com.jo0sef.flow.S.l("Unlock Flow", "افتح فلو"));
        if (createConfirmDeviceCredentialIntent != null) {
            startActivityForResult(createConfirmDeviceCredentialIntent, 12);
        }
    }

    /* JADX INFO: Access modifiers changed from: package-private */
    public void startLink(java.lang.String str) {
        java.lang.String str2;
        selectTab(0);
        try {
            str2 = new java.net.URI(str).getHost();
        } catch (java.lang.Exception unused) {
            str2 = null;
        }
        if (com.jo0sef.flow.S.platformHost(str2)) {
            startLinkEx(str, false);
            return;
        }
        com.jo0sef.flow.Mgr.add(str);
        selectTab(1);
    }

    /* JADX INFO: Access modifiers changed from: package-private */
    public void askBattery() {
        try {
            if (((android.os.PowerManager) getSystemService("power")).isIgnoringBatteryOptimizations(getPackageName())) {
                return;
            }
            android.app.AlertDialog.Builder message = com.jo0sef.flow.Ui.builder(this).setTitle(com.jo0sef.flow.S.l("Keep downloads running", "خلي التنزيل يكمل")).setMessage(com.jo0sef.flow.S.l("To keep downloading with the screen off or the app closed, allow Flow to ignore battery optimization.", "عشان التنزيل يكمل والشاشة مقفولة أو التطبيق مقفول، اسمح لفلو يتجاهل توفير البطارية."));
            message.setPositiveButton(com.jo0sef.flow.S.l("Allow", "اسمح"), new android.content.DialogInterface.OnClickListener() { // from class: com.jo0sef.flow.MainActivity$$ExternalSyntheticLambda10
                @Override // android.content.DialogInterface.OnClickListener
                public final void onClick(android.content.DialogInterface dialogInterface, int i) {
                    com.jo0sef.flow.MainActivity.this.m55lambda$askBattery$18$comjo0sefflowMainActivity(dialogInterface, i);
                }
            });
            message.setNegativeButton(com.jo0sef.flow.S.l("Not now", "مش دلوقتي"), (android.content.DialogInterface.OnClickListener) null);
            com.jo0sef.flow.Ui.show(message.create());
        } catch (java.lang.Exception unused) {
        }
    }

    /* JADX INFO: Access modifiers changed from: package-private */
    /* renamed from: lambda$askBattery$18$com-jo0sef-flow-MainActivity  reason: not valid java name */
    public /* synthetic */ void m55lambda$askBattery$18$comjo0sefflowMainActivity(android.content.DialogInterface dialogInterface, int i) {
        requestBattery();
    }

    /* JADX INFO: Access modifiers changed from: package-private */
    public void requestBattery() {
        try {
            startActivity(new android.content.Intent("android.settings.REQUEST_IGNORE_BATTERY_OPTIMIZATIONS", android.net.Uri.parse("package:" + getPackageName())));
        } catch (java.lang.Exception unused) {
        }
    }

    void startLinkEx2(final java.lang.String str, java.lang.String str2) {
        android.app.AlertDialog.Builder message = com.jo0sef.flow.Ui.builder(this).setTitle(com.jo0sef.flow.S.l("Could not read this link", "معرفتش أقرا الرابط ده")).setMessage(str2);
        message.setPositiveButton(com.jo0sef.flow.S.l("Open in Browser", "افتح في المتصفح"), new android.content.DialogInterface.OnClickListener() { // from class: com.jo0sef.flow.MainActivity$$ExternalSyntheticLambda1
            @Override // android.content.DialogInterface.OnClickListener
            public final void onClick(android.content.DialogInterface dialogInterface, int i) {
                com.jo0sef.flow.MainActivity.this.m76lambda$startLinkEx2$19$comjo0sefflowMainActivity(str, dialogInterface, i);
            }
        });
        message.setNegativeButton("OK", (android.content.DialogInterface.OnClickListener) null);
        com.jo0sef.flow.Ui.show(message.create());
    }

    /* JADX INFO: Access modifiers changed from: package-private */
    /* renamed from: lambda$startLinkEx2$19$com-jo0sef-flow-MainActivity  reason: not valid java name */
    public /* synthetic */ void m76lambda$startLinkEx2$19$comjo0sefflowMainActivity(java.lang.String str, android.content.DialogInterface dialogInterface, int i) {
        com.jo0sef.flow.BrowserView browserView = new com.jo0sef.flow.BrowserView(this);
        overlay(browserView);
        browserView.go(str);
    }

    void startLinkEx(final java.lang.String str, final boolean z) {
        final android.app.AlertDialog busy = com.jo0sef.flow.Ui.busy(this, com.jo0sef.flow.S.l("Reading the link...", "بقرا الرابط..."));
        com.jo0sef.flow.Engine.extract(str, new com.jo0sef.flow.Engine.Result() { // from class: com.jo0sef.flow.MainActivity$$ExternalSyntheticLambda12
            @Override // com.jo0sef.flow.Engine.Result
            public final void on(org.json.JSONObject jSONObject, java.lang.String str2) {
                com.jo0sef.flow.MainActivity.this.m75lambda$startLinkEx$23$comjo0sefflowMainActivity(busy, str, z, jSONObject, str2);
            }
        });
    }

    /* JADX INFO: Access modifiers changed from: package-private */
    /* renamed from: lambda$startLinkEx$23$com-jo0sef-flow-MainActivity  reason: not valid java name */
    public /* synthetic */ void m75lambda$startLinkEx$23$comjo0sefflowMainActivity(android.app.AlertDialog alertDialog, final java.lang.String str, boolean z, org.json.JSONObject jSONObject, final java.lang.String str2) {
        alertDialog.dismiss();
        if (jSONObject != null) {
            overlay(new com.jo0sef.flow.PickerView(this, jSONObject));
        } else if (str2 == null) {
            com.jo0sef.flow.Mgr.add(str);
            selectTab(1);
        } else if (str.contains("instagram.com") && !z) {
            final android.app.AlertDialog busy = com.jo0sef.flow.Ui.busy(this, com.jo0sef.flow.S.l("Trying another way...", "بجرب طريقة تانية..."));
            com.jo0sef.flow.IgWeb.fetch(this, str, new com.jo0sef.flow.Engine.Result() { // from class: com.jo0sef.flow.MainActivity$$ExternalSyntheticLambda19
                @Override // com.jo0sef.flow.Engine.Result
                public final void on(org.json.JSONObject jSONObject2, java.lang.String str3) {
                    com.jo0sef.flow.MainActivity.this.m72lambda$startLinkEx$20$comjo0sefflowMainActivity(busy, str, str2, jSONObject2, str3);
                }
            });
        } else {
            android.app.AlertDialog.Builder title = com.jo0sef.flow.Ui.builder(this).setTitle(com.jo0sef.flow.S.l("Could not read this link", "معرفتش أقرا الرابط ده"));
            android.app.AlertDialog.Builder message = title.setMessage(str2 + com.jo0sef.flow.S.l("\n\nIf this site changed recently, try Settings > Downloads > Update now.", "\n\nلو الموقع اتغير قريب، جرب الإعدادات > التنزيلات > حدّث دلوقتي."));
            if (!z) {
                message.setPositiveButton(com.jo0sef.flow.S.l("Try updating extractors", "جرّب تحدّث أدوات الاستخراج"), new android.content.DialogInterface.OnClickListener() { // from class: com.jo0sef.flow.MainActivity$$ExternalSyntheticLambda20
                    @Override // android.content.DialogInterface.OnClickListener
                    public final void onClick(android.content.DialogInterface dialogInterface, int i) {
                        com.jo0sef.flow.MainActivity.this.m74lambda$startLinkEx$22$comjo0sefflowMainActivity(str, dialogInterface, i);
                    }
                });
            }
            message.setNegativeButton("OK", (android.content.DialogInterface.OnClickListener) null);
            com.jo0sef.flow.Ui.show(message.create());
        }
    }

    /* JADX INFO: Access modifiers changed from: package-private */
    /* renamed from: lambda$startLinkEx$20$com-jo0sef-flow-MainActivity  reason: not valid java name */
    public /* synthetic */ void m72lambda$startLinkEx$20$comjo0sefflowMainActivity(android.app.AlertDialog alertDialog, java.lang.String str, java.lang.String str2, org.json.JSONObject jSONObject, java.lang.String str3) {
        alertDialog.dismiss();
        if (jSONObject != null) {
            overlay(new com.jo0sef.flow.PickerView(this, jSONObject));
            return;
        }
        if (str3 != null) {
            str2 = str3;
        }
        startLinkEx2(str, str2);
    }

    /* JADX INFO: Access modifiers changed from: package-private */
    /* renamed from: lambda$startLinkEx$21$com-jo0sef-flow-MainActivity  reason: not valid java name */
    public /* synthetic */ void m73lambda$startLinkEx$21$comjo0sefflowMainActivity(android.app.AlertDialog alertDialog, java.lang.String str, java.lang.String str2, boolean z) {
        alertDialog.dismiss();
        startLinkEx(str, true);
    }

    /* JADX INFO: Access modifiers changed from: package-private */
    /* renamed from: lambda$startLinkEx$22$com-jo0sef-flow-MainActivity  reason: not valid java name */
    public /* synthetic */ void m74lambda$startLinkEx$22$comjo0sefflowMainActivity(final java.lang.String str, android.content.DialogInterface dialogInterface, int i) {
        final android.app.AlertDialog busy = com.jo0sef.flow.Ui.busy(this, com.jo0sef.flow.S.l("Updating extractors...", "بحدّث أدوات الاستخراج..."));
        com.jo0sef.flow.Engine.update(new com.jo0sef.flow.Engine.Done() { // from class: com.jo0sef.flow.MainActivity$$ExternalSyntheticLambda18
            @Override // com.jo0sef.flow.Engine.Done
            public final void on(java.lang.String str2, boolean z) {
                com.jo0sef.flow.MainActivity.this.m73lambda$startLinkEx$21$comjo0sefflowMainActivity(busy, str, str2, z);
            }
        });
    }

    /* JADX INFO: Access modifiers changed from: package-private */
    public void pickFiles(java.lang.String str, com.jo0sef.flow.MainActivity.UriCb uriCb) {
        this.pendingPick = uriCb;
        this.pickingFile = true;
        android.content.Intent intent = new android.content.Intent("android.intent.action.OPEN_DOCUMENT");
        intent.addCategory("android.intent.category.OPENABLE");
        intent.putExtra("android.intent.extra.ALLOW_MULTIPLE", true);
        if (str.contains(",")) {
            intent.setType("*/*");
            intent.putExtra("android.intent.extra.MIME_TYPES", str.split(","));
        } else {
            intent.setType(str);
        }
        startActivityForResult(intent, 11);
    }

    @Override // android.app.Activity
    protected void onActivityResult(int i, int i2, android.content.Intent intent) {
        super.onActivityResult(i, i2, intent);
        if (i == 12) {
            if (i2 == -1) {
                authed = true;
                android.view.View view = this.cover;
                if (view != null) {
                    this.root.removeView(view);
                    this.cover = null;
                    return;
                }
                return;
            }
            return;
        }
        this.pickingFile = false;
        if (i == 13) {
            if (i2 != -1 || intent == null || intent.getData() == null || this.pendingPick == null) {
                return;
            }
            java.util.ArrayList arrayList = new java.util.ArrayList();
            arrayList.add(intent.getData());
            com.jo0sef.flow.MainActivity.UriCb uriCb = this.pendingPick;
            this.pendingPick = null;
            uriCb.on(arrayList);
        } else if (i == 11 && i2 == -1 && intent != null && this.pendingPick != null) {
            java.util.ArrayList arrayList2 = new java.util.ArrayList();
            if (intent.getClipData() != null) {
                for (int i3 = 0; i3 < intent.getClipData().getItemCount(); i3++) {
                    arrayList2.add(intent.getClipData().getItemAt(i3).getUri());
                }
            } else if (intent.getData() != null) {
                arrayList2.add(intent.getData());
            }
            com.jo0sef.flow.MainActivity.UriCb uriCb2 = this.pendingPick;
            this.pendingPick = null;
            uriCb2.on(arrayList2);
        }
    }
}
