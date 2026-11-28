package com.jo0sef.flow;
/* JADX INFO: Access modifiers changed from: package-private */
/* loaded from: classes.dex */
public class SettingsScreen extends com.jo0sef.flow.Screen {
    static final int BLUE = -16087809;
    static final int BROWN = -6126498;
    static final int GRAY = -7434605;
    static final int GREEN = -13577896;
    static final int INDIGO = -10593050;
    static final int ORANGE = -24822;
    static final int PINK = -51361;
    static final int PURPLE = -4236558;
    static final int RED = -47814;
    static final int TEAL = -10169601;
    static final int YELLOW = -10742;
    final java.util.ArrayList<java.lang.Runnable> builders;
    android.widget.TextView engineRow;
    android.widget.FrameLayout host;
    final java.util.ArrayList<android.view.View> stack;

    /* JADX INFO: Access modifiers changed from: package-private */
    /* loaded from: classes.dex */
    public interface Fill {
        void on(android.widget.LinearLayout linearLayout);
    }

    /* JADX INFO: Access modifiers changed from: package-private */
    public static /* synthetic */ void lambda$push2$0() {
    }

    /* JADX INFO: Access modifiers changed from: package-private */
    @Override // com.jo0sef.flow.Screen
    public void onShow() {
    }

    /* JADX INFO: Access modifiers changed from: package-private */
    public SettingsScreen(com.jo0sef.flow.MainActivity mainActivity) {
        super(mainActivity);
        this.stack = new java.util.ArrayList<>();
        this.builders = new java.util.ArrayList<>();
    }

    /* JADX INFO: Access modifiers changed from: package-private */
    @Override // com.jo0sef.flow.Screen
    public android.view.View build() {
        this.host = new android.widget.FrameLayout(this.a);
        push(null, new com.jo0sef.flow.SettingsScreen.Fill() { // from class: com.jo0sef.flow.SettingsScreen$$ExternalSyntheticLambda0
            @Override // com.jo0sef.flow.SettingsScreen.Fill
            public final void on(android.widget.LinearLayout linearLayout) {
                com.jo0sef.flow.SettingsScreen.this.rootFill(linearLayout);
            }
        });
        return this.host;
    }

    /* JADX INFO: Access modifiers changed from: package-private */
    @Override // com.jo0sef.flow.Screen
    public boolean back() {
        if (this.stack.size() > 1) {
            pop();
            return true;
        }
        return false;
    }

    void push(java.lang.String str, com.jo0sef.flow.SettingsScreen.Fill fill) {
        push2(str, fill);
    }

    void push2(final java.lang.String str, final com.jo0sef.flow.SettingsScreen.Fill fill) {
        new java.lang.Runnable[1][0] = new java.lang.Runnable() { // from class: com.jo0sef.flow.SettingsScreen$$ExternalSyntheticLambda34
            @Override // java.lang.Runnable
            public final void run() {
                com.jo0sef.flow.SettingsScreen.lambda$push2$0();
            }
        };
        android.view.View make = make(str, fill);
        if (!this.stack.isEmpty()) {
            java.util.ArrayList<android.view.View> arrayList = this.stack;
            arrayList.get(arrayList.size() - 1).setVisibility(8);
        }
        this.stack.add(make);
        this.builders.add(new java.lang.Runnable() { // from class: com.jo0sef.flow.SettingsScreen$$ExternalSyntheticLambda35
            @Override // java.lang.Runnable
            public final void run() {
                com.jo0sef.flow.SettingsScreen.this.m102lambda$push2$1$comjo0sefflowSettingsScreen(str, fill);
            }
        });
        this.host.addView(make, new android.widget.FrameLayout.LayoutParams(-1, -1));
    }

    void pop() {
        java.util.ArrayList<android.view.View> arrayList = this.stack;
        java.util.ArrayList<java.lang.Runnable> arrayList2 = this.builders;
        arrayList2.remove(arrayList2.size() - 1);
        this.host.removeView(arrayList.remove(arrayList.size() - 1));
        java.util.ArrayList<android.view.View> arrayList3 = this.stack;
        arrayList3.get(arrayList3.size() - 1).setVisibility(0);
    }

    /* JADX INFO: Access modifiers changed from: package-private */
    /* renamed from: refreshTop */
    public void m102lambda$push2$1$comjo0sefflowSettingsScreen(java.lang.String str, com.jo0sef.flow.SettingsScreen.Fill fill) {
        java.util.ArrayList<android.view.View> arrayList = this.stack;
        android.view.View view = arrayList.get(arrayList.size() - 1);
        int indexOfChild = this.host.indexOfChild(view);
        android.view.View make = make(str, fill);
        this.host.removeView(view);
        this.host.addView(make, indexOfChild, new android.widget.FrameLayout.LayoutParams(-1, -1));
        java.util.ArrayList<android.view.View> arrayList2 = this.stack;
        arrayList2.set(arrayList2.size() - 1, make);
    }

    void refresh() {
        if (this.builders.isEmpty()) {
            return;
        }
        java.util.ArrayList<java.lang.Runnable> arrayList = this.builders;
        arrayList.get(arrayList.size() - 1).run();
    }

    android.view.View make(java.lang.String str, com.jo0sef.flow.SettingsScreen.Fill fill) {
        android.widget.LinearLayout linearLayout = new android.widget.LinearLayout(this.a);
        linearLayout.setOrientation(1);
        if (str == null) {
            android.widget.TextView tv = com.jo0sef.flow.Ui.tv(this.a, com.jo0sef.flow.S.t("Settings"), 34.0f, true);
            tv.setPaddingRelative(com.jo0sef.flow.Ui.dp(20.0f), com.jo0sef.flow.Ui.dp(10.0f), com.jo0sef.flow.Ui.dp(20.0f), com.jo0sef.flow.Ui.dp(6.0f));
            linearLayout.addView(tv);
        } else {
            android.widget.LinearLayout linearLayout2 = new android.widget.LinearLayout(this.a);
            linearLayout2.setGravity(16);
            linearLayout2.setPaddingRelative(com.jo0sef.flow.Ui.dp(8.0f), com.jo0sef.flow.Ui.dp(6.0f), com.jo0sef.flow.Ui.dp(16.0f), com.jo0sef.flow.Ui.dp(6.0f));
            android.widget.ImageView iconBtn = com.jo0sef.flow.Ui.iconBtn(this.a, com.jo0sef.flow.R.drawable.ic_back, 44.0f, 24.0f, com.jo0sef.flow.S.text(), new android.view.View.OnClickListener() { // from class: com.jo0sef.flow.SettingsScreen$$ExternalSyntheticLambda46
                @Override // android.view.View.OnClickListener
                public final void onClick(android.view.View view) {
                    com.jo0sef.flow.SettingsScreen.this.m100lambda$make$2$comjo0sefflowSettingsScreen(view);
                }
            });
            if (com.jo0sef.flow.S.isAr()) {
                iconBtn.setScaleX(-1.0f);
            }
            linearLayout2.addView(iconBtn);
            linearLayout2.addView(com.jo0sef.flow.Ui.tv(this.a, str, 22.0f, true), com.jo0sef.flow.Ui.lpw(1.0f));
            linearLayout.addView(linearLayout2);
        }
        android.widget.ScrollView scrollView = new android.widget.ScrollView(this.a);
        scrollView.setOverScrollMode(2);
        android.widget.LinearLayout linearLayout3 = new android.widget.LinearLayout(this.a);
        linearLayout3.setOrientation(1);
        linearLayout3.setPaddingRelative(com.jo0sef.flow.Ui.dp(16.0f), com.jo0sef.flow.Ui.dp(6.0f), com.jo0sef.flow.Ui.dp(16.0f), com.jo0sef.flow.Ui.dp(24.0f));
        scrollView.addView(linearLayout3);
        fill.on(linearLayout3);
        linearLayout.addView(scrollView, new android.widget.LinearLayout.LayoutParams(-1, 0, 1.0f));
        return linearLayout;
    }

    /* JADX INFO: Access modifiers changed from: package-private */
    /* renamed from: lambda$make$2$com-jo0sef-flow-SettingsScreen  reason: not valid java name */
    public /* synthetic */ void m100lambda$make$2$comjo0sefflowSettingsScreen(android.view.View view) {
        back();
    }

    void rebuildAll() {
        this.a.rebuild();
    }

    android.widget.LinearLayout card(android.widget.LinearLayout linearLayout, java.lang.String str) {
        if (str != null) {
            android.widget.TextView tv = com.jo0sef.flow.Ui.tv(this.a, str.toUpperCase(com.jo0sef.flow.S.isAr() ? java.util.Locale.ROOT : java.util.Locale.US), 12.0f, true, com.jo0sef.flow.S.sub());
            tv.setPaddingRelative(com.jo0sef.flow.Ui.dp(16.0f), com.jo0sef.flow.Ui.dp(14.0f), 0, com.jo0sef.flow.Ui.dp(6.0f));
            linearLayout.addView(tv);
        }
        android.widget.LinearLayout linearLayout2 = new android.widget.LinearLayout(this.a);
        linearLayout2.setOrientation(1);
        com.jo0sef.flow.Ui.glass(linearLayout2, 20.0f);
        linearLayout.addView(linearLayout2, com.jo0sef.flow.Ui.margins(com.jo0sef.flow.Ui.lp(-1, -2), 0.0f, str != null ? 0.0f : 14.0f, 0.0f, 0.0f));
        return linearLayout2;
    }

    void footer(android.widget.LinearLayout linearLayout, java.lang.String str) {
        android.widget.TextView tv = com.jo0sef.flow.Ui.tv(this.a, str, 12.0f, false, com.jo0sef.flow.S.sub());
        tv.setPaddingRelative(com.jo0sef.flow.Ui.dp(16.0f), com.jo0sef.flow.Ui.dp(6.0f), com.jo0sef.flow.Ui.dp(16.0f), 0);
        linearLayout.addView(tv);
    }

    void divider(android.widget.LinearLayout linearLayout) {
        android.view.View view = new android.view.View(this.a);
        view.setBackgroundColor(com.jo0sef.flow.S.light() ? 335544320 : 536870911);
        android.widget.LinearLayout.LayoutParams lp = com.jo0sef.flow.Ui.lp(-1, java.lang.Math.max(1, com.jo0sef.flow.Ui.dp(0.5f)));
        lp.setMarginStart(com.jo0sef.flow.Ui.dp(58.0f));
        linearLayout.addView(view, lp);
    }

    android.widget.LinearLayout rowBase(android.widget.LinearLayout linearLayout, int i, int i2, java.lang.String str, java.lang.String str2) {
        if (linearLayout.getChildCount() > 0) {
            divider(linearLayout);
        }
        android.widget.LinearLayout linearLayout2 = new android.widget.LinearLayout(this.a);
        linearLayout2.setGravity(16);
        linearLayout2.setPaddingRelative(com.jo0sef.flow.Ui.dp(14.0f), com.jo0sef.flow.Ui.dp(10.0f), com.jo0sef.flow.Ui.dp(14.0f), com.jo0sef.flow.Ui.dp(10.0f));
        linearLayout2.setMinimumHeight(com.jo0sef.flow.Ui.dp(52.0f));
        if (i != 0) {
            android.widget.FrameLayout frameLayout = new android.widget.FrameLayout(this.a);
            android.graphics.drawable.GradientDrawable gradientDrawable = new android.graphics.drawable.GradientDrawable(android.graphics.drawable.GradientDrawable.Orientation.TL_BR, new int[]{com.jo0sef.flow.Ui.lighten(i2, 0.22f), i2});
            gradientDrawable.setCornerRadius(com.jo0sef.flow.Ui.dp(8.0f));
            gradientDrawable.setStroke(java.lang.Math.max(1, com.jo0sef.flow.Ui.dp(0.6f)), 872415231);
            frameLayout.setBackground(gradientDrawable);
            frameLayout.addView(com.jo0sef.flow.Ui.icon(this.a, i, 19.0f, -1), new android.widget.FrameLayout.LayoutParams(com.jo0sef.flow.Ui.dp(19.0f), com.jo0sef.flow.Ui.dp(19.0f), 17));
            android.widget.LinearLayout.LayoutParams lp = com.jo0sef.flow.Ui.lp(com.jo0sef.flow.Ui.dp(30.0f), com.jo0sef.flow.Ui.dp(30.0f));
            lp.setMarginEnd(com.jo0sef.flow.Ui.dp(14.0f));
            linearLayout2.addView(frameLayout, lp);
        }
        linearLayout2.addView(com.jo0sef.flow.Ui.tv(this.a, str, 16.0f, true, (i2 == 0 && i == 0) ? RED : com.jo0sef.flow.S.text()), com.jo0sef.flow.Ui.lpw(1.0f));
        if (str2 != null) {
            android.widget.TextView tv = com.jo0sef.flow.Ui.tv(this.a, str2, 14.0f, false, com.jo0sef.flow.S.sub());
            tv.setMaxLines(1);
            tv.setEllipsize(android.text.TextUtils.TruncateAt.END);
            tv.setMaxWidth(com.jo0sef.flow.Ui.dp(170.0f));
            android.widget.LinearLayout.LayoutParams lp2 = com.jo0sef.flow.Ui.lp(-2, -2);
            lp2.setMarginStart(com.jo0sef.flow.Ui.dp(8.0f));
            linearLayout2.addView(tv, lp2);
        }
        linearLayout.addView(linearLayout2, com.jo0sef.flow.Ui.lp(-1, -2));
        return linearLayout2;
    }

    void nav(android.widget.LinearLayout linearLayout, int i, int i2, java.lang.String str, java.lang.String str2, final java.lang.Runnable runnable) {
        android.widget.LinearLayout rowBase = rowBase(linearLayout, i, i2, str, str2);
        android.widget.ImageView icon = com.jo0sef.flow.Ui.icon(this.a, com.jo0sef.flow.R.drawable.ic_chevron, 16.0f, com.jo0sef.flow.S.sub());
        if (com.jo0sef.flow.S.isAr()) {
            icon.setScaleX(-1.0f);
        }
        android.widget.LinearLayout.LayoutParams lp = com.jo0sef.flow.Ui.lp(com.jo0sef.flow.Ui.dp(16.0f), com.jo0sef.flow.Ui.dp(16.0f));
        lp.setMarginStart(com.jo0sef.flow.Ui.dp(6.0f));
        rowBase.addView(icon, lp);
        rowBase.setOnClickListener(new android.view.View.OnClickListener() { // from class: com.jo0sef.flow.SettingsScreen$$ExternalSyntheticLambda68
            @Override // android.view.View.OnClickListener
            public final void onClick(android.view.View view) {
                runnable.run();
            }
        });
    }

    void plain(android.widget.LinearLayout linearLayout, int i, int i2, java.lang.String str, java.lang.String str2) {
        rowBase(linearLayout, i, i2, str, str2);
    }

    void action(android.widget.LinearLayout linearLayout, int i, int i2, java.lang.String str, final java.lang.Runnable runnable) {
        rowBase(linearLayout, i, i2, str, null).setOnClickListener(new android.view.View.OnClickListener() { // from class: com.jo0sef.flow.SettingsScreen$$ExternalSyntheticLambda59
            @Override // android.view.View.OnClickListener
            public final void onClick(android.view.View view) {
                runnable.run();
            }
        });
    }

    void danger(android.widget.LinearLayout linearLayout, java.lang.String str, final java.lang.Runnable runnable) {
        rowBase(linearLayout, 0, 0, str, null).setOnClickListener(new android.view.View.OnClickListener() { // from class: com.jo0sef.flow.SettingsScreen$$ExternalSyntheticLambda57
            @Override // android.view.View.OnClickListener
            public final void onClick(android.view.View view) {
                runnable.run();
            }
        });
    }

    /* JADX INFO: Access modifiers changed from: package-private */
    public static /* synthetic */ void lambda$sw$6(java.lang.String str, java.lang.Runnable runnable, boolean z) {
        com.jo0sef.flow.S.sp.edit().putBoolean(str, z).apply();
        if (runnable != null) {
            runnable.run();
        }
    }

    void sw(android.widget.LinearLayout linearLayout, int i, int i2, java.lang.String str, final java.lang.String str2, boolean z, final java.lang.Runnable runnable) {
        rowBase(linearLayout, i, i2, str, null).addView(new com.jo0sef.flow.Ui.Sw(this.a, com.jo0sef.flow.S.sp.getBoolean(str2, z), new com.jo0sef.flow.Ui.Sw.Ch() { // from class: com.jo0sef.flow.SettingsScreen$$ExternalSyntheticLambda64
            @Override // com.jo0sef.flow.Ui.Sw.Ch
            public final void on(boolean z2) {
                com.jo0sef.flow.SettingsScreen.lambda$sw$6(str2, runnable, z2);
            }
        }));
    }

    void check(android.widget.LinearLayout linearLayout, int i, int i2, java.lang.String str, boolean z, final java.lang.Runnable runnable) {
        android.widget.LinearLayout rowBase = rowBase(linearLayout, i, i2, str, null);
        if (z) {
            rowBase.addView(com.jo0sef.flow.Ui.icon(this.a, com.jo0sef.flow.R.drawable.ic_check, 20.0f, com.jo0sef.flow.S.accent()));
        }
        rowBase.setOnClickListener(new android.view.View.OnClickListener() { // from class: com.jo0sef.flow.SettingsScreen$$ExternalSyntheticLambda44
            @Override // android.view.View.OnClickListener
            public final void onClick(android.view.View view) {
                runnable.run();
            }
        });
    }

    void seg(android.widget.LinearLayout linearLayout, java.lang.String str, java.lang.String[] strArr, int i, final com.jo0sef.flow.Ui.Pick pick) {
        android.widget.LinearLayout card = card(linearLayout, null);
        card.setPaddingRelative(com.jo0sef.flow.Ui.dp(16.0f), com.jo0sef.flow.Ui.dp(14.0f), com.jo0sef.flow.Ui.dp(16.0f), com.jo0sef.flow.Ui.dp(16.0f));
        card.addView(com.jo0sef.flow.Ui.tv(this.a, str, 16.0f, true), com.jo0sef.flow.Ui.lp(-2, -2));
        android.widget.LinearLayout linearLayout2 = new android.widget.LinearLayout(this.a);
        linearLayout2.setPaddingRelative(com.jo0sef.flow.Ui.dp(3.0f), com.jo0sef.flow.Ui.dp(3.0f), com.jo0sef.flow.Ui.dp(3.0f), com.jo0sef.flow.Ui.dp(3.0f));
        linearLayout2.setBackground(com.jo0sef.flow.Ui.rect(com.jo0sef.flow.S.light() ? 335544320 : 637534208, 12.0f));
        final int i2 = 0;
        while (true) {
            if (i2 < strArr.length) {
                android.widget.TextView tv = com.jo0sef.flow.Ui.tv(this.a, strArr[i2], 14.0f, true, i2 != i ? com.jo0sef.flow.S.text() : -1);
                tv.setGravity(17);
                tv.setPaddingRelative(0, com.jo0sef.flow.Ui.dp(8.0f), 0, com.jo0sef.flow.Ui.dp(8.0f));
                if (i2 == i) {
                    tv.setBackground(com.jo0sef.flow.Ui.rect(com.jo0sef.flow.S.accent(), 9.0f));
                }
                tv.setOnClickListener(new android.view.View.OnClickListener() { // from class: com.jo0sef.flow.SettingsScreen$$ExternalSyntheticLambda63
                    @Override // android.view.View.OnClickListener
                    public final void onClick(android.view.View view) {
                        com.jo0sef.flow.Ui.Pick.this.on(i2);
                    }
                });
                linearLayout2.addView(tv, new android.widget.LinearLayout.LayoutParams(0, -2, 1.0f));
                i2++;
            } else {
                card.addView(linearLayout2, com.jo0sef.flow.Ui.margins(com.jo0sef.flow.Ui.lp(-1, -2), 0.0f, 12.0f, 0.0f, 0.0f));
                return;
            }
        }
    }

    void text(android.widget.LinearLayout linearLayout, java.lang.String str) {
        android.widget.LinearLayout card = card(linearLayout, null);
        card.setPaddingRelative(com.jo0sef.flow.Ui.dp(16.0f), com.jo0sef.flow.Ui.dp(14.0f), com.jo0sef.flow.Ui.dp(16.0f), com.jo0sef.flow.Ui.dp(14.0f));
        android.widget.TextView tv = com.jo0sef.flow.Ui.tv(this.a, str, 14.0f, false, com.jo0sef.flow.S.sub());
        tv.setLineSpacing(0.0f, 1.15f);
        card.addView(tv);
    }

    void open(java.lang.String str) {
        try {
            android.content.Intent intent = new android.content.Intent("android.intent.action.VIEW", android.net.Uri.parse(str));
            intent.addFlags(268435456);
            this.a.startActivity(intent);
        } catch (java.lang.Exception unused) {
        }
    }

    /* JADX INFO: Access modifiers changed from: package-private */
    public void rootFill(android.widget.LinearLayout linearLayout) {
        java.lang.String str;
        java.lang.String str2;
        brand(linearLayout);
        android.widget.LinearLayout card = card(linearLayout, null);
        nav(card, com.jo0sef.flow.R.drawable.ic_info, BLUE, com.jo0sef.flow.S.t("About"), null, new java.lang.Runnable() { // from class: com.jo0sef.flow.SettingsScreen$$ExternalSyntheticLambda16
            @Override // java.lang.Runnable
            public final void run() {
                com.jo0sef.flow.SettingsScreen.this.m118lambda$rootFill$9$comjo0sefflowSettingsScreen();
            }
        });
        nav(card, com.jo0sef.flow.R.drawable.ic_help, ORANGE, "FAQ", null, new java.lang.Runnable() { // from class: com.jo0sef.flow.SettingsScreen$$ExternalSyntheticLambda23
            @Override // java.lang.Runnable
            public final void run() {
                com.jo0sef.flow.SettingsScreen.this.m103lambda$rootFill$10$comjo0sefflowSettingsScreen();
            }
        });
        nav(card, com.jo0sef.flow.R.drawable.ic_user, TEAL, com.jo0sef.flow.S.l("Support & developer", "الدعم والمطور"), null, new java.lang.Runnable() { // from class: com.jo0sef.flow.SettingsScreen$$ExternalSyntheticLambda24
            @Override // java.lang.Runnable
            public final void run() {
                com.jo0sef.flow.SettingsScreen.this.m104lambda$rootFill$11$comjo0sefflowSettingsScreen();
            }
        });
        android.widget.LinearLayout card2 = card(linearLayout, null);
        nav(card2, com.jo0sef.flow.R.drawable.ic_palette, PINK, com.jo0sef.flow.S.l("Appearance & theme", "الشكل والثيم"), null, new java.lang.Runnable() { // from class: com.jo0sef.flow.SettingsScreen$$ExternalSyntheticLambda25
            @Override // java.lang.Runnable
            public final void run() {
                com.jo0sef.flow.SettingsScreen.this.m105lambda$rootFill$12$comjo0sefflowSettingsScreen();
            }
        });
        nav(card2, com.jo0sef.flow.R.drawable.ic_globe, INDIGO, com.jo0sef.flow.S.t("Language"), com.jo0sef.flow.S.isAr() ? "العربية" : "English", new java.lang.Runnable() { // from class: com.jo0sef.flow.SettingsScreen$$ExternalSyntheticLambda26
            @Override // java.lang.Runnable
            public final void run() {
                com.jo0sef.flow.SettingsScreen.this.m106lambda$rootFill$13$comjo0sefflowSettingsScreen();
            }
        });
        nav(card2, com.jo0sef.flow.R.drawable.ic_home, ORANGE, com.jo0sef.flow.S.l("Home page", "الصفحة الرئيسية"), null, new java.lang.Runnable() { // from class: com.jo0sef.flow.SettingsScreen$$ExternalSyntheticLambda27
            @Override // java.lang.Runnable
            public final void run() {
                com.jo0sef.flow.SettingsScreen.this.m107lambda$rootFill$14$comjo0sefflowSettingsScreen();
            }
        });
        nav(card2, com.jo0sef.flow.R.drawable.ic_globe, BLUE, com.jo0sef.flow.S.t("Browser"), null, new java.lang.Runnable() { // from class: com.jo0sef.flow.SettingsScreen$$ExternalSyntheticLambda28
            @Override // java.lang.Runnable
            public final void run() {
                com.jo0sef.flow.SettingsScreen.this.m108lambda$rootFill$15$comjo0sefflowSettingsScreen();
            }
        });
        android.widget.LinearLayout card3 = card(linearLayout, null);
        nav(card3, com.jo0sef.flow.R.drawable.ic_download, GREEN, com.jo0sef.flow.S.t("Downloads"), null, new java.lang.Runnable() { // from class: com.jo0sef.flow.SettingsScreen$$ExternalSyntheticLambda29
            @Override // java.lang.Runnable
            public final void run() {
                com.jo0sef.flow.SettingsScreen.this.m109lambda$rootFill$16$comjo0sefflowSettingsScreen();
            }
        });
        nav(card3, com.jo0sef.flow.R.drawable.ic_folder, YELLOW, com.jo0sef.flow.S.l("File settings", "إعدادات الملفات"), null, new java.lang.Runnable() { // from class: com.jo0sef.flow.SettingsScreen$$ExternalSyntheticLambda30
            @Override // java.lang.Runnable
            public final void run() {
                com.jo0sef.flow.SettingsScreen.this.m110lambda$rootFill$17$comjo0sefflowSettingsScreen();
            }
        });
        nav(card3, com.jo0sef.flow.R.drawable.ic_storage, TEAL, com.jo0sef.flow.S.l("Cloud storage", "التخزين السحابي"), null, new java.lang.Runnable() { // from class: com.jo0sef.flow.SettingsScreen$$ExternalSyntheticLambda31
            @Override // java.lang.Runnable
            public final void run() {
                com.jo0sef.flow.SettingsScreen.this.m111lambda$rootFill$18$comjo0sefflowSettingsScreen();
            }
        });
        java.lang.String l = com.jo0sef.flow.S.l("Protection", "الحماية");
        if (com.jo0sef.flow.S.sp.getBoolean("applock", false)) {
            str = "On";
            str2 = "شغال";
        } else {
            str = "Off";
            str2 = "مقفول";
        }
        nav(card3, com.jo0sef.flow.R.drawable.ic_lock, GREEN, l, com.jo0sef.flow.S.l(str, str2), new java.lang.Runnable() { // from class: com.jo0sef.flow.SettingsScreen$$ExternalSyntheticLambda17
            @Override // java.lang.Runnable
            public final void run() {
                com.jo0sef.flow.SettingsScreen.this.m112lambda$rootFill$19$comjo0sefflowSettingsScreen();
            }
        });
        nav(card3, com.jo0sef.flow.R.drawable.ic_play, PURPLE, com.jo0sef.flow.S.l("Player settings", "إعدادات المشغّل"), null, new java.lang.Runnable() { // from class: com.jo0sef.flow.SettingsScreen$$ExternalSyntheticLambda18
            @Override // java.lang.Runnable
            public final void run() {
                com.jo0sef.flow.SettingsScreen.this.m113lambda$rootFill$20$comjo0sefflowSettingsScreen();
            }
        });
        android.widget.LinearLayout card4 = card(linearLayout, null);
        nav(card4, com.jo0sef.flow.R.drawable.ic_doc, GRAY, com.jo0sef.flow.S.l("Legal", "قانوني"), null, new java.lang.Runnable() { // from class: com.jo0sef.flow.SettingsScreen$$ExternalSyntheticLambda19
            @Override // java.lang.Runnable
            public final void run() {
                com.jo0sef.flow.SettingsScreen.this.m114lambda$rootFill$21$comjo0sefflowSettingsScreen();
            }
        });
        nav(card4, com.jo0sef.flow.R.drawable.ic_storage, BROWN, com.jo0sef.flow.S.l("Storage", "التخزين"), null, new java.lang.Runnable() { // from class: com.jo0sef.flow.SettingsScreen$$ExternalSyntheticLambda20
            @Override // java.lang.Runnable
            public final void run() {
                com.jo0sef.flow.SettingsScreen.this.m115lambda$rootFill$22$comjo0sefflowSettingsScreen();
            }
        });
        android.widget.LinearLayout card5 = card(linearLayout, null);
        danger(card5, com.jo0sef.flow.S.l("Clear temp files", "مسح الملفات المؤقتة") + "  (" + com.jo0sef.flow.S.size(com.jo0sef.flow.S.dirSize(com.jo0sef.flow.S.tempDir())) + ")", new java.lang.Runnable() { // from class: com.jo0sef.flow.SettingsScreen$$ExternalSyntheticLambda21
            @Override // java.lang.Runnable
            public final void run() {
                com.jo0sef.flow.SettingsScreen.this.m116lambda$rootFill$23$comjo0sefflowSettingsScreen();
            }
        });
        danger(card5, com.jo0sef.flow.S.l("Clear download history", "مسح سجل التنزيلات"), new java.lang.Runnable() { // from class: com.jo0sef.flow.SettingsScreen$$ExternalSyntheticLambda22
            @Override // java.lang.Runnable
            public final void run() {
                com.jo0sef.flow.SettingsScreen.this.m117lambda$rootFill$24$comjo0sefflowSettingsScreen();
            }
        });
    }

    /* JADX INFO: Access modifiers changed from: package-private */
    /* renamed from: lambda$rootFill$9$com-jo0sef-flow-SettingsScreen  reason: not valid java name */
    public /* synthetic */ void m118lambda$rootFill$9$comjo0sefflowSettingsScreen() {
        push(com.jo0sef.flow.S.t("About"), new com.jo0sef.flow.SettingsScreen.Fill() { // from class: com.jo0sef.flow.SettingsScreen$$ExternalSyntheticLambda55
            @Override // com.jo0sef.flow.SettingsScreen.Fill
            public final void on(android.widget.LinearLayout linearLayout) {
                com.jo0sef.flow.SettingsScreen.this.about(linearLayout);
            }
        });
    }

    /* JADX INFO: Access modifiers changed from: package-private */
    /* renamed from: lambda$rootFill$10$com-jo0sef-flow-SettingsScreen  reason: not valid java name */
    public /* synthetic */ void m103lambda$rootFill$10$comjo0sefflowSettingsScreen() {
        push("FAQ", new com.jo0sef.flow.SettingsScreen.Fill() { // from class: com.jo0sef.flow.SettingsScreen$$ExternalSyntheticLambda45
            @Override // com.jo0sef.flow.SettingsScreen.Fill
            public final void on(android.widget.LinearLayout linearLayout) {
                com.jo0sef.flow.SettingsScreen.this.faq(linearLayout);
            }
        });
    }

    /* JADX INFO: Access modifiers changed from: package-private */
    /* renamed from: lambda$rootFill$11$com-jo0sef-flow-SettingsScreen  reason: not valid java name */
    public /* synthetic */ void m104lambda$rootFill$11$comjo0sefflowSettingsScreen() {
        push(com.jo0sef.flow.S.l("Support & developer", "الدعم والمطور"), new com.jo0sef.flow.SettingsScreen.Fill() { // from class: com.jo0sef.flow.SettingsScreen$$ExternalSyntheticLambda58
            @Override // com.jo0sef.flow.SettingsScreen.Fill
            public final void on(android.widget.LinearLayout linearLayout) {
                com.jo0sef.flow.SettingsScreen.this.support(linearLayout);
            }
        });
    }

    /* JADX INFO: Access modifiers changed from: package-private */
    /* renamed from: lambda$rootFill$12$com-jo0sef-flow-SettingsScreen  reason: not valid java name */
    public /* synthetic */ void m105lambda$rootFill$12$comjo0sefflowSettingsScreen() {
        push(com.jo0sef.flow.S.l("Appearance & theme", "الشكل والثيم"), new com.jo0sef.flow.SettingsScreen.Fill() { // from class: com.jo0sef.flow.SettingsScreen$$ExternalSyntheticLambda6
            @Override // com.jo0sef.flow.SettingsScreen.Fill
            public final void on(android.widget.LinearLayout linearLayout) {
                com.jo0sef.flow.SettingsScreen.this.appearance(linearLayout);
            }
        });
    }

    /* JADX INFO: Access modifiers changed from: package-private */
    /* renamed from: lambda$rootFill$13$com-jo0sef-flow-SettingsScreen  reason: not valid java name */
    public /* synthetic */ void m106lambda$rootFill$13$comjo0sefflowSettingsScreen() {
        push(com.jo0sef.flow.S.t("Language"), new com.jo0sef.flow.SettingsScreen.Fill() { // from class: com.jo0sef.flow.SettingsScreen$$ExternalSyntheticLambda53
            @Override // com.jo0sef.flow.SettingsScreen.Fill
            public final void on(android.widget.LinearLayout linearLayout) {
                com.jo0sef.flow.SettingsScreen.this.language(linearLayout);
            }
        });
    }

    /* JADX INFO: Access modifiers changed from: package-private */
    /* renamed from: lambda$rootFill$14$com-jo0sef-flow-SettingsScreen  reason: not valid java name */
    public /* synthetic */ void m107lambda$rootFill$14$comjo0sefflowSettingsScreen() {
        push(com.jo0sef.flow.S.l("Home page", "الصفحة الرئيسية"), new com.jo0sef.flow.SettingsScreen.Fill() { // from class: com.jo0sef.flow.SettingsScreen$$ExternalSyntheticLambda60
            @Override // com.jo0sef.flow.SettingsScreen.Fill
            public final void on(android.widget.LinearLayout linearLayout) {
                com.jo0sef.flow.SettingsScreen.this.home(linearLayout);
            }
        });
    }

    /* JADX INFO: Access modifiers changed from: package-private */
    /* renamed from: lambda$rootFill$15$com-jo0sef-flow-SettingsScreen  reason: not valid java name */
    public /* synthetic */ void m108lambda$rootFill$15$comjo0sefflowSettingsScreen() {
        push(com.jo0sef.flow.S.t("Browser"), new com.jo0sef.flow.SettingsScreen.Fill() { // from class: com.jo0sef.flow.SettingsScreen$$ExternalSyntheticLambda52
            @Override // com.jo0sef.flow.SettingsScreen.Fill
            public final void on(android.widget.LinearLayout linearLayout) {
                com.jo0sef.flow.SettingsScreen.this.browser(linearLayout);
            }
        });
    }

    /* JADX INFO: Access modifiers changed from: package-private */
    /* renamed from: lambda$rootFill$16$com-jo0sef-flow-SettingsScreen  reason: not valid java name */
    public /* synthetic */ void m109lambda$rootFill$16$comjo0sefflowSettingsScreen() {
        push(com.jo0sef.flow.S.t("Downloads"), new com.jo0sef.flow.SettingsScreen.Fill() { // from class: com.jo0sef.flow.SettingsScreen$$ExternalSyntheticLambda3
            @Override // com.jo0sef.flow.SettingsScreen.Fill
            public final void on(android.widget.LinearLayout linearLayout) {
                com.jo0sef.flow.SettingsScreen.this.downloads(linearLayout);
            }
        });
    }

    /* JADX INFO: Access modifiers changed from: package-private */
    /* renamed from: lambda$rootFill$17$com-jo0sef-flow-SettingsScreen  reason: not valid java name */
    public /* synthetic */ void m110lambda$rootFill$17$comjo0sefflowSettingsScreen() {
        push(com.jo0sef.flow.S.l("File settings", "إعدادات الملفات"), new com.jo0sef.flow.SettingsScreen.Fill() { // from class: com.jo0sef.flow.SettingsScreen$$ExternalSyntheticLambda56
            @Override // com.jo0sef.flow.SettingsScreen.Fill
            public final void on(android.widget.LinearLayout linearLayout) {
                com.jo0sef.flow.SettingsScreen.this.fileSettings(linearLayout);
            }
        });
    }

    /* JADX INFO: Access modifiers changed from: package-private */
    /* renamed from: lambda$rootFill$18$com-jo0sef-flow-SettingsScreen  reason: not valid java name */
    public /* synthetic */ void m111lambda$rootFill$18$comjo0sefflowSettingsScreen() {
        push(com.jo0sef.flow.S.l("Cloud storage", "التخزين السحابي"), new com.jo0sef.flow.SettingsScreen.Fill() { // from class: com.jo0sef.flow.SettingsScreen$$ExternalSyntheticLambda15
            @Override // com.jo0sef.flow.SettingsScreen.Fill
            public final void on(android.widget.LinearLayout linearLayout) {
                com.jo0sef.flow.SettingsScreen.this.cloud(linearLayout);
            }
        });
    }

    /* JADX INFO: Access modifiers changed from: package-private */
    /* renamed from: lambda$rootFill$19$com-jo0sef-flow-SettingsScreen  reason: not valid java name */
    public /* synthetic */ void m112lambda$rootFill$19$comjo0sefflowSettingsScreen() {
        push(com.jo0sef.flow.S.l("Protection", "الحماية"), new com.jo0sef.flow.SettingsScreen.Fill() { // from class: com.jo0sef.flow.SettingsScreen$$ExternalSyntheticLambda32
            @Override // com.jo0sef.flow.SettingsScreen.Fill
            public final void on(android.widget.LinearLayout linearLayout) {
                com.jo0sef.flow.SettingsScreen.this.protection(linearLayout);
            }
        });
    }

    /* JADX INFO: Access modifiers changed from: package-private */
    /* renamed from: lambda$rootFill$20$com-jo0sef-flow-SettingsScreen  reason: not valid java name */
    public /* synthetic */ void m113lambda$rootFill$20$comjo0sefflowSettingsScreen() {
        push(com.jo0sef.flow.S.l("Player settings", "إعدادات المشغّل"), new com.jo0sef.flow.SettingsScreen.Fill() { // from class: com.jo0sef.flow.SettingsScreen$$ExternalSyntheticLambda66
            @Override // com.jo0sef.flow.SettingsScreen.Fill
            public final void on(android.widget.LinearLayout linearLayout) {
                com.jo0sef.flow.SettingsScreen.this.player(linearLayout);
            }
        });
    }

    /* JADX INFO: Access modifiers changed from: package-private */
    /* renamed from: lambda$rootFill$21$com-jo0sef-flow-SettingsScreen  reason: not valid java name */
    public /* synthetic */ void m114lambda$rootFill$21$comjo0sefflowSettingsScreen() {
        push(com.jo0sef.flow.S.l("Legal", "قانوني"), new com.jo0sef.flow.SettingsScreen.Fill() { // from class: com.jo0sef.flow.SettingsScreen$$ExternalSyntheticLambda43
            @Override // com.jo0sef.flow.SettingsScreen.Fill
            public final void on(android.widget.LinearLayout linearLayout) {
                com.jo0sef.flow.SettingsScreen.this.legal(linearLayout);
            }
        });
    }

    /* JADX INFO: Access modifiers changed from: package-private */
    /* renamed from: lambda$rootFill$22$com-jo0sef-flow-SettingsScreen  reason: not valid java name */
    public /* synthetic */ void m115lambda$rootFill$22$comjo0sefflowSettingsScreen() {
        push(com.jo0sef.flow.S.l("Storage", "التخزين"), new com.jo0sef.flow.SettingsScreen.Fill() { // from class: com.jo0sef.flow.SettingsScreen$$ExternalSyntheticLambda33
            @Override // com.jo0sef.flow.SettingsScreen.Fill
            public final void on(android.widget.LinearLayout linearLayout) {
                com.jo0sef.flow.SettingsScreen.this.storage(linearLayout);
            }
        });
    }

    /* JADX INFO: Access modifiers changed from: package-private */
    /* renamed from: lambda$rootFill$23$com-jo0sef-flow-SettingsScreen  reason: not valid java name */
    public /* synthetic */ void m116lambda$rootFill$23$comjo0sefflowSettingsScreen() {
        com.jo0sef.flow.S.deleteTree(com.jo0sef.flow.S.tempDir());
        com.jo0sef.flow.Thumbs.clear();
        com.jo0sef.flow.Ui.toast(this.a, com.jo0sef.flow.S.l("Cleared", "اتمسح"));
        refresh();
    }

    /* JADX INFO: Access modifiers changed from: package-private */
    /* renamed from: lambda$rootFill$24$com-jo0sef-flow-SettingsScreen  reason: not valid java name */
    public /* synthetic */ void m117lambda$rootFill$24$comjo0sefflowSettingsScreen() {
        java.util.Iterator it = new java.util.ArrayList(com.jo0sef.flow.Mgr.jobs).iterator();
        while (it.hasNext()) {
            com.jo0sef.flow.Job job = (com.jo0sef.flow.Job) it.next();
            if (job.state != 0 && job.state != 1 && job.state != 5) {
                com.jo0sef.flow.Mgr.remove(job);
            }
        }
        com.jo0sef.flow.Ui.toast(this.a, com.jo0sef.flow.S.l("Cleared", "اتمسح"));
    }

    void brand(android.widget.LinearLayout linearLayout) {
        android.widget.LinearLayout linearLayout2 = new android.widget.LinearLayout(this.a);
        linearLayout2.setGravity(16);
        linearLayout2.setPaddingRelative(com.jo0sef.flow.Ui.dp(4.0f), com.jo0sef.flow.Ui.dp(8.0f), 0, com.jo0sef.flow.Ui.dp(4.0f));
        android.widget.ImageView imageView = new android.widget.ImageView(this.a);
        imageView.setImageResource(com.jo0sef.flow.R.mipmap.ic_launcher);
        imageView.setClipToOutline(true);
        imageView.setOutlineProvider(new android.view.ViewOutlineProvider() { // from class: com.jo0sef.flow.SettingsScreen.1
            @Override // android.view.ViewOutlineProvider
            public void getOutline(android.view.View view, android.graphics.Outline outline) {
                outline.setRoundRect(0, 0, view.getWidth(), view.getHeight(), com.jo0sef.flow.Ui.dp(18.0f));
            }
        });
        android.widget.LinearLayout.LayoutParams lp = com.jo0sef.flow.Ui.lp(com.jo0sef.flow.Ui.dp(72.0f), com.jo0sef.flow.Ui.dp(72.0f));
        lp.setMarginEnd(com.jo0sef.flow.Ui.dp(14.0f));
        linearLayout2.addView(imageView, lp);
        android.widget.LinearLayout linearLayout3 = new android.widget.LinearLayout(this.a);
        linearLayout3.setOrientation(1);
        android.widget.LinearLayout linearLayout4 = new android.widget.LinearLayout(this.a);
        linearLayout4.setGravity(16);
        linearLayout4.addView(com.jo0sef.flow.Ui.tv(this.a, "Flow", 26.0f, true));
        com.jo0sef.flow.MainActivity mainActivity = this.a;
        android.widget.TextView tv = com.jo0sef.flow.Ui.tv(mainActivity, "v" + com.jo0sef.flow.Updater.myVersion(), 12.0f, true, -1);
        tv.setGravity(17);
        tv.setBackground(com.jo0sef.flow.Ui.rect(com.jo0sef.flow.S.accent(), 10.0f));
        android.widget.LinearLayout.LayoutParams lp2 = com.jo0sef.flow.Ui.lp(com.jo0sef.flow.Ui.dp(46.0f), com.jo0sef.flow.Ui.dp(20.0f));
        lp2.setMarginStart(com.jo0sef.flow.Ui.dp(8.0f));
        linearLayout4.addView(tv, lp2);
        linearLayout3.addView(linearLayout4);
        android.widget.TextView tv2 = com.jo0sef.flow.Ui.tv(this.a, com.jo0sef.flow.S.l("Free. For personal use.", "مجاني. للاستخدام الشخصي."), 13.0f, false, com.jo0sef.flow.S.sub());
        tv2.setPaddingRelative(0, com.jo0sef.flow.Ui.dp(4.0f), 0, 0);
        linearLayout3.addView(tv2);
        linearLayout2.addView(linearLayout3);
        linearLayout.addView(linearLayout2);
    }

    /* JADX INFO: Access modifiers changed from: package-private */
    public void about(android.widget.LinearLayout linearLayout) {
        brand(linearLayout);
        android.widget.LinearLayout card = card(linearLayout, null);
        java.lang.String t = com.jo0sef.flow.S.t("Version");
        plain(card, com.jo0sef.flow.R.drawable.ic_info, BLUE, t, com.jo0sef.flow.Updater.myVersion() + " (" + com.jo0sef.flow.Updater.myCode() + ")");
        plain(card, com.jo0sef.flow.R.drawable.ic_clock, ORANGE, com.jo0sef.flow.S.l("Last update check", "آخر فحص للتحديث"), com.jo0sef.flow.Updater.lastResult());
        sw(card, com.jo0sef.flow.R.drawable.ic_download, GREEN, com.jo0sef.flow.S.l("Update automatically from GitHub", "حدّث تلقائي من GitHub"), "autoupdate", true, null);
        action(card, com.jo0sef.flow.R.drawable.ic_download, BLUE, com.jo0sef.flow.S.l("Check for app update", "دوّر على تحديث للتطبيق"), new java.lang.Runnable() { // from class: com.jo0sef.flow.SettingsScreen$$ExternalSyntheticLambda1
            @Override // java.lang.Runnable
            public final void run() {
                com.jo0sef.flow.SettingsScreen.this.m83lambda$about$25$comjo0sefflowSettingsScreen();
            }
        });
        java.lang.String l = com.jo0sef.flow.S.l("Extractor engine", "محرك الاستخراج");
        plain(card, com.jo0sef.flow.R.drawable.ic_tools, GREEN, l, "v" + com.jo0sef.flow.Engine.version);
        nav(card, com.jo0sef.flow.R.drawable.ic_doc, GRAY, com.jo0sef.flow.S.l("Source code", "الكود المصدري"), "GitHub", new java.lang.Runnable() { // from class: com.jo0sef.flow.SettingsScreen$$ExternalSyntheticLambda2
            @Override // java.lang.Runnable
            public final void run() {
                com.jo0sef.flow.SettingsScreen.this.m84lambda$about$26$comjo0sefflowSettingsScreen();
            }
        });
        text(linearLayout, com.jo0sef.flow.S.l("Flow downloads files and public videos with several fast connections at once, keeps them in My Files, and has a few tools (ringtone, extract audio). It is free, has no ads, and is made for personal use.", "فلو بيحمل الملفات والفيديوهات العامة بعدة اتصالات سريعة مع بعض، وبيحفظها في ملفاتي، وفيه أدوات (نغمة رنين، واستخراج الصوت). مجاني، من غير إعلانات، ومعمول للاستخدام الشخصي."));
    }

    /* JADX INFO: Access modifiers changed from: package-private */
    /* renamed from: lambda$about$25$com-jo0sef-flow-SettingsScreen  reason: not valid java name */
    public /* synthetic */ void m83lambda$about$25$comjo0sefflowSettingsScreen() {
        com.jo0sef.flow.Updater.manual(this.a);
    }

    /* JADX INFO: Access modifiers changed from: package-private */
    /* renamed from: lambda$about$26$com-jo0sef-flow-SettingsScreen  reason: not valid java name */
    public /* synthetic */ void m84lambda$about$26$comjo0sefflowSettingsScreen() {
        open("https://github.com/Jo0sef");
    }

    /* JADX INFO: Access modifiers changed from: package-private */
    public void faq(android.widget.LinearLayout linearLayout) {
        java.lang.String[][] strArr = {new java.lang.String[]{com.jo0sef.flow.S.l("Which sites work?", "إيه المواقع المدعومة؟"), com.jo0sef.flow.S.l("YouTube, Facebook, Instagram, TikTok and X (public videos), plus any direct file link.", "يوتيوب، فيسبوك، إنستجرام، تيك توك وX (الفيديوهات العامة)، وأي رابط ملف مباشر.")}, new java.lang.String[]{com.jo0sef.flow.S.l("Why is YouTube limited to 1080p?", "ليه يوتيوب لحد 1080p بس؟"), com.jo0sef.flow.S.l("Higher qualities use VP9/AV1, which Flow cannot merge into one MP4. Flow offers the H.264 qualities.", "الجودات الأعلى بتستخدم VP9/AV1 واللي فلو مبيدمجهاش في MP4 واحد. فلو بيعرض جودات H.264.")}, new java.lang.String[]{com.jo0sef.flow.S.l("A link stopped working", "رابط وقف يشتغل"), com.jo0sef.flow.S.l("Open Settings > Downloads > Update now. Sites change often.", "افتح الإعدادات > التنزيلات > حدّث دلوقتي. المواقع بتتغير كتير.")}, new java.lang.String[]{com.jo0sef.flow.S.l("Where are my files?", "فين ملفاتي؟"), com.jo0sef.flow.S.l("In My Files. Use Share or Save to device to move them out of the app.", "في ملفاتي. استخدم مشاركة أو احفظ على الجهاز عشان تنقلهم برا التطبيق.")}, new java.lang.String[]{com.jo0sef.flow.S.l("Can downloads continue in the background?", "التنزيل بيكمل في الخلفية؟"), com.jo0sef.flow.S.l("Yes. On Android, Flow keeps downloading with a notification after you leave the app. On iPhone, iOS only allows about 30 seconds.", "أيوه. على أندرويد فلو بيكمل تنزيل مع إشعار بعد ما تخرج من التطبيق. على الآيفون iOS بيسمح بحوالي 30 ثانية بس.")}, new java.lang.String[]{com.jo0sef.flow.S.l("How do I use a ringtone?", "أستخدم النغمة إزاي؟"), com.jo0sef.flow.S.l("Make it in Files > Tools > Ringtone, then share the file and set it from your phone settings.", "اعملها من ملفاتي > أدوات > نغمة رنين، وبعدين شاركها وظبطها من إعدادات الموبايل.")}};
        for (int i = 0; i < 6; i++) {
            java.lang.String[] strArr2 = strArr[i];
            android.widget.LinearLayout card = card(linearLayout, null);
            card.setPaddingRelative(com.jo0sef.flow.Ui.dp(16.0f), com.jo0sef.flow.Ui.dp(14.0f), com.jo0sef.flow.Ui.dp(16.0f), com.jo0sef.flow.Ui.dp(14.0f));
            card.addView(com.jo0sef.flow.Ui.tv(this.a, strArr2[0], 16.0f, true));
            android.widget.TextView tv = com.jo0sef.flow.Ui.tv(this.a, strArr2[1], 14.0f, false, com.jo0sef.flow.S.sub());
            tv.setPaddingRelative(0, com.jo0sef.flow.Ui.dp(6.0f), 0, 0);
            card.addView(tv);
        }
    }

    /* JADX INFO: Access modifiers changed from: package-private */
    public void support(android.widget.LinearLayout linearLayout) {
        android.widget.LinearLayout card = card(linearLayout, null);
        card.setPaddingRelative(com.jo0sef.flow.Ui.dp(16.0f), com.jo0sef.flow.Ui.dp(16.0f), com.jo0sef.flow.Ui.dp(16.0f), com.jo0sef.flow.Ui.dp(16.0f));
        card.addView(com.jo0sef.flow.Ui.tv(this.a, com.jo0sef.flow.S.t("Developer"), 12.0f, false, com.jo0sef.flow.S.sub()));
        card.addView(com.jo0sef.flow.Ui.tv(this.a, "Youssef elbaheriy", 22.0f, true));
        android.widget.LinearLayout card2 = card(linearLayout, "ادعمني");
        try {
            linearLayout.getChildAt(linearLayout.getChildCount() - 2).setLayoutDirection(1);
        } catch (java.lang.Throwable unused) {
        }
        card2.setLayoutDirection(1);
        android.widget.ImageView imageView = new android.widget.ImageView(this.a);
        imageView.setImageResource(com.jo0sef.flow.R.drawable.instapay_qr);
        imageView.setScaleType(android.widget.ImageView.ScaleType.FIT_CENTER);
        imageView.setAdjustViewBounds(true);
        imageView.setBackgroundColor(-1);
        imageView.setPadding(com.jo0sef.flow.Ui.dp(8.0f), com.jo0sef.flow.Ui.dp(8.0f), com.jo0sef.flow.Ui.dp(8.0f), com.jo0sef.flow.Ui.dp(8.0f));
        android.widget.LinearLayout.LayoutParams layoutParams = new android.widget.LinearLayout.LayoutParams(com.jo0sef.flow.Ui.dp(220.0f), com.jo0sef.flow.Ui.dp(236.0f));
        layoutParams.gravity = 1;
        layoutParams.topMargin = com.jo0sef.flow.Ui.dp(14.0f);
        layoutParams.bottomMargin = com.jo0sef.flow.Ui.dp(8.0f);
        card2.addView(imageView, layoutParams);
        nav(card2, com.jo0sef.flow.R.drawable.ic_import, -8699932, "InstaPay", "افتح اللينك", new java.lang.Runnable() { // from class: com.jo0sef.flow.SettingsScreen$$ExternalSyntheticLambda8
            @Override // java.lang.Runnable
            public final void run() {
                com.jo0sef.flow.SettingsScreen.this.m119lambda$support$27$comjo0sefflowSettingsScreen();
            }
        });
        nav(card2, com.jo0sef.flow.R.drawable.ic_paste, -8699932, "عنوان إنستا باي", "نسخ", new java.lang.Runnable() { // from class: com.jo0sef.flow.SettingsScreen$$ExternalSyntheticLambda9
            @Override // java.lang.Runnable
            public final void run() {
                com.jo0sef.flow.SettingsScreen.this.m120lambda$support$28$comjo0sefflowSettingsScreen();
            }
        });
        nav(card2, com.jo0sef.flow.R.drawable.ic_paste, -1957094, "اتصالات كاش", "نسخ الرقم", new java.lang.Runnable() { // from class: com.jo0sef.flow.SettingsScreen$$ExternalSyntheticLambda10
            @Override // java.lang.Runnable
            public final void run() {
                com.jo0sef.flow.SettingsScreen.this.m121lambda$support$29$comjo0sefflowSettingsScreen();
            }
        });
        android.widget.LinearLayout card3 = card(linearLayout, null);
        nav(card3, com.jo0sef.flow.R.drawable.ic_user, -15173646, "Facebook", null, new java.lang.Runnable() { // from class: com.jo0sef.flow.SettingsScreen$$ExternalSyntheticLambda11
            @Override // java.lang.Runnable
            public final void run() {
                com.jo0sef.flow.SettingsScreen.this.m122lambda$support$30$comjo0sefflowSettingsScreen();
            }
        });
        nav(card3, com.jo0sef.flow.R.drawable.ic_image, -2019220, "Instagram", null, new java.lang.Runnable() { // from class: com.jo0sef.flow.SettingsScreen$$ExternalSyntheticLambda12
            @Override // java.lang.Runnable
            public final void run() {
                com.jo0sef.flow.SettingsScreen.this.m123lambda$support$31$comjo0sefflowSettingsScreen();
            }
        });
        nav(card3, com.jo0sef.flow.R.drawable.ic_paste, -14298266, "WhatsApp", com.jo0sef.flow.S.l("Copy username", "نسخ اليوزر"), new java.lang.Runnable() { // from class: com.jo0sef.flow.SettingsScreen$$ExternalSyntheticLambda13
            @Override // java.lang.Runnable
            public final void run() {
                com.jo0sef.flow.SettingsScreen.this.m124lambda$support$32$comjo0sefflowSettingsScreen();
            }
        });
        nav(card3, com.jo0sef.flow.R.drawable.ic_tools, GRAY, "GitHub", null, new java.lang.Runnable() { // from class: com.jo0sef.flow.SettingsScreen$$ExternalSyntheticLambda14
            @Override // java.lang.Runnable
            public final void run() {
                com.jo0sef.flow.SettingsScreen.this.m125lambda$support$33$comjo0sefflowSettingsScreen();
            }
        });
    }

    /* JADX INFO: Access modifiers changed from: package-private */
    /* renamed from: lambda$support$27$com-jo0sef-flow-SettingsScreen  reason: not valid java name */
    public /* synthetic */ void m119lambda$support$27$comjo0sefflowSettingsScreen() {
        open("https://ipn.eg/S/youssefelbaheriy/instapay/0sXT6v");
    }

    /* JADX INFO: Access modifiers changed from: package-private */
    /* renamed from: lambda$support$28$com-jo0sef-flow-SettingsScreen  reason: not valid java name */
    public /* synthetic */ void m120lambda$support$28$comjo0sefflowSettingsScreen() {
        ((android.content.ClipboardManager) this.a.getSystemService("clipboard")).setPrimaryClip(android.content.ClipData.newPlainText("u", "youssefelbaheriy@instapay"));
        com.jo0sef.flow.Ui.toast(this.a, "اتنسخ: youssefelbaheriy@instapay");
    }

    /* JADX INFO: Access modifiers changed from: package-private */
    /* renamed from: lambda$support$29$com-jo0sef-flow-SettingsScreen  reason: not valid java name */
    public /* synthetic */ void m121lambda$support$29$comjo0sefflowSettingsScreen() {
        ((android.content.ClipboardManager) this.a.getSystemService("clipboard")).setPrimaryClip(android.content.ClipData.newPlainText("u", "01551295248"));
        com.jo0sef.flow.Ui.toast(this.a, "اتنسخ: 01551295248");
    }

    /* JADX INFO: Access modifiers changed from: package-private */
    /* renamed from: lambda$support$30$com-jo0sef-flow-SettingsScreen  reason: not valid java name */
    public /* synthetic */ void m122lambda$support$30$comjo0sefflowSettingsScreen() {
        open("https://www.facebook.com/share/1BSuPxYGiZ/?mibextid=wwXIfr");
    }

    /* JADX INFO: Access modifiers changed from: package-private */
    /* renamed from: lambda$support$31$com-jo0sef-flow-SettingsScreen  reason: not valid java name */
    public /* synthetic */ void m123lambda$support$31$comjo0sefflowSettingsScreen() {
        open("https://www.instagram.com/jo0seff?dmpr=enE5d2hzdndibGth&utm_source=qr");
    }

    /* JADX INFO: Access modifiers changed from: package-private */
    /* renamed from: lambda$support$32$com-jo0sef-flow-SettingsScreen  reason: not valid java name */
    public /* synthetic */ void m124lambda$support$32$comjo0sefflowSettingsScreen() {
        ((android.content.ClipboardManager) this.a.getSystemService("clipboard")).setPrimaryClip(android.content.ClipData.newPlainText("u", "jo0seff"));
        com.jo0sef.flow.Ui.toast(this.a, com.jo0sef.flow.S.l("WhatsApp username copied: jo0seff", "اتنسخ يوزر الواتساب: jo0seff"));
    }

    /* JADX INFO: Access modifiers changed from: package-private */
    /* renamed from: lambda$support$33$com-jo0sef-flow-SettingsScreen  reason: not valid java name */
    public /* synthetic */ void m125lambda$support$33$comjo0sefflowSettingsScreen() {
        open("https://github.com/Jo0sef");
    }

    /* JADX INFO: Access modifiers changed from: package-private */
    public void appearance(android.widget.LinearLayout linearLayout) {
        seg(linearLayout, com.jo0sef.flow.S.l("Background", "الخلفية"), new java.lang.String[]{com.jo0sef.flow.S.l("Aurora", "أورورا"), com.jo0sef.flow.S.t("Light"), com.jo0sef.flow.S.l("Pure black", "أسود خالص")}, com.jo0sef.flow.S.mode(), new com.jo0sef.flow.Ui.Pick() { // from class: com.jo0sef.flow.SettingsScreen$$ExternalSyntheticLambda36
            @Override // com.jo0sef.flow.Ui.Pick
            public final void on(int i) {
                com.jo0sef.flow.SettingsScreen.this.m85lambda$appearance$34$comjo0sefflowSettingsScreen(i);
            }
        });
        android.widget.LinearLayout card = card(linearLayout, null);
        card.setPaddingRelative(com.jo0sef.flow.Ui.dp(16.0f), com.jo0sef.flow.Ui.dp(14.0f), com.jo0sef.flow.Ui.dp(16.0f), com.jo0sef.flow.Ui.dp(20.0f));
        int i = 1;
        card.addView(com.jo0sef.flow.Ui.tv(this.a, com.jo0sef.flow.S.l("Color theme", "لون الثيم"), 16.0f, true));
        int i2 = 0;
        while (true) {
            int i3 = 3;
            if (i2 >= 3) {
                return;
            }
            android.widget.LinearLayout linearLayout2 = new android.widget.LinearLayout(this.a);
            linearLayout2.setGravity(17);
            linearLayout2.setWeightSum(3.0f);
            int i4 = 0;
            while (i4 < i3) {
                final int i5 = (i2 * 3) + i4;
                android.widget.FrameLayout frameLayout = new android.widget.FrameLayout(this.a);
                android.view.View view = new android.view.View(this.a);
                android.graphics.drawable.GradientDrawable gradientDrawable = new android.graphics.drawable.GradientDrawable(android.graphics.drawable.GradientDrawable.Orientation.TL_BR, com.jo0sef.flow.S.PALETTE[i5]);
                gradientDrawable.setShape(i);
                if (i5 == com.jo0sef.flow.S.accentIdx()) {
                    gradientDrawable.setStroke(com.jo0sef.flow.Ui.dp(3.0f), -1);
                }
                view.setBackground(gradientDrawable);
                frameLayout.addView(view, new android.widget.FrameLayout.LayoutParams(com.jo0sef.flow.Ui.dp(64.0f), com.jo0sef.flow.Ui.dp(64.0f), 17));
                if (i5 == com.jo0sef.flow.S.accentIdx()) {
                    frameLayout.addView(com.jo0sef.flow.Ui.icon(this.a, com.jo0sef.flow.R.drawable.ic_check, 24.0f, -1), new android.widget.FrameLayout.LayoutParams(com.jo0sef.flow.Ui.dp(24.0f), com.jo0sef.flow.Ui.dp(24.0f), 17));
                }
                frameLayout.setOnClickListener(new android.view.View.OnClickListener() { // from class: com.jo0sef.flow.SettingsScreen$$ExternalSyntheticLambda37
                    @Override // android.view.View.OnClickListener
                    public final void onClick(android.view.View view2) {
                        com.jo0sef.flow.SettingsScreen.this.m86lambda$appearance$35$comjo0sefflowSettingsScreen(i5, view2);
                    }
                });
                linearLayout2.addView(frameLayout, new android.widget.LinearLayout.LayoutParams(0, com.jo0sef.flow.Ui.dp(64.0f), 1.0f));
                i4++;
                i3 = 3;
                i = 1;
            }
            card.addView(linearLayout2, com.jo0sef.flow.Ui.margins(com.jo0sef.flow.Ui.lp(-1, -2), 0.0f, 14.0f, 0.0f, 0.0f));
            i2++;
            i = 1;
        }
    }

    /* JADX INFO: Access modifiers changed from: package-private */
    /* renamed from: lambda$appearance$34$com-jo0sef-flow-SettingsScreen  reason: not valid java name */
    public /* synthetic */ void m85lambda$appearance$34$comjo0sefflowSettingsScreen(int i) {
        com.jo0sef.flow.S.sp.edit().putInt("appearance", i).apply();
        this.a.rebuild();
    }

    /* JADX INFO: Access modifiers changed from: package-private */
    /* renamed from: lambda$appearance$35$com-jo0sef-flow-SettingsScreen  reason: not valid java name */
    public /* synthetic */ void m86lambda$appearance$35$comjo0sefflowSettingsScreen(int i, android.view.View view) {
        com.jo0sef.flow.S.sp.edit().putInt("accent", i).apply();
        this.a.rebuild();
    }

    /* JADX INFO: Access modifiers changed from: package-private */
    public void language(android.widget.LinearLayout linearLayout) {
        android.widget.LinearLayout card = card(linearLayout, null);
        check(card, com.jo0sef.flow.R.drawable.ic_info, BLUE, "English", !com.jo0sef.flow.S.isAr(), new java.lang.Runnable() { // from class: com.jo0sef.flow.SettingsScreen$$ExternalSyntheticLambda61
            @Override // java.lang.Runnable
            public final void run() {
                com.jo0sef.flow.SettingsScreen.this.m98lambda$language$36$comjo0sefflowSettingsScreen();
            }
        });
        check(card, com.jo0sef.flow.R.drawable.ic_info, GREEN, "العربية", com.jo0sef.flow.S.isAr(), new java.lang.Runnable() { // from class: com.jo0sef.flow.SettingsScreen$$ExternalSyntheticLambda62
            @Override // java.lang.Runnable
            public final void run() {
                com.jo0sef.flow.SettingsScreen.this.m99lambda$language$37$comjo0sefflowSettingsScreen();
            }
        });
    }

    /* JADX INFO: Access modifiers changed from: package-private */
    /* renamed from: lambda$language$36$com-jo0sef-flow-SettingsScreen  reason: not valid java name */
    public /* synthetic */ void m98lambda$language$36$comjo0sefflowSettingsScreen() {
        com.jo0sef.flow.S.sp.edit().putString("lang", "en").apply();
        this.a.rebuild();
    }

    /* JADX INFO: Access modifiers changed from: package-private */
    /* renamed from: lambda$language$37$com-jo0sef-flow-SettingsScreen  reason: not valid java name */
    public /* synthetic */ void m99lambda$language$37$comjo0sefflowSettingsScreen() {
        com.jo0sef.flow.S.sp.edit().putString("lang", "ar").apply();
        this.a.rebuild();
    }

    /* JADX INFO: Access modifiers changed from: package-private */
    public void home(android.widget.LinearLayout linearLayout) {
        android.widget.LinearLayout card = card(linearLayout, null);
        int i = com.jo0sef.flow.S.sp.getInt("hometab", 0);
        java.lang.String[] strArr = {com.jo0sef.flow.S.t("Add"), com.jo0sef.flow.S.t("Downloads"), com.jo0sef.flow.S.t("Files")};
        int[] iArr = {com.jo0sef.flow.R.drawable.ic_add, com.jo0sef.flow.R.drawable.ic_download, com.jo0sef.flow.R.drawable.ic_folder};
        final int i2 = 0;
        while (i2 < 3) {
            check(card, iArr[i2], com.jo0sef.flow.S.accent(), strArr[i2], i2 == i, new java.lang.Runnable() { // from class: com.jo0sef.flow.SettingsScreen$$ExternalSyntheticLambda54
                @Override // java.lang.Runnable
                public final void run() {
                    com.jo0sef.flow.SettingsScreen.this.m97lambda$home$38$comjo0sefflowSettingsScreen(i2);
                }
            });
            i2++;
        }
        footer(linearLayout, com.jo0sef.flow.S.l("The screen Flow opens on.", "الشاشة اللي فلو بيفتح عليها."));
    }

    /* JADX INFO: Access modifiers changed from: package-private */
    /* renamed from: lambda$home$38$com-jo0sef-flow-SettingsScreen  reason: not valid java name */
    public /* synthetic */ void m97lambda$home$38$comjo0sefflowSettingsScreen(int i) {
        com.jo0sef.flow.S.sp.edit().putInt("hometab", i).apply();
        refresh();
    }

    /* JADX INFO: Access modifiers changed from: package-private */
    public void browser(android.widget.LinearLayout linearLayout) {
        final java.lang.String string = com.jo0sef.flow.S.sp.getString("browserhome", "https://www.google.com");
        nav(card(linearLayout, null), com.jo0sef.flow.R.drawable.ic_home, ORANGE, com.jo0sef.flow.S.l("Home page", "الصفحة الرئيسية"), string.replace("https://", ""), new java.lang.Runnable() { // from class: com.jo0sef.flow.SettingsScreen$$ExternalSyntheticLambda47
            @Override // java.lang.Runnable
            public final void run() {
                com.jo0sef.flow.SettingsScreen.this.m88lambda$browser$40$comjo0sefflowSettingsScreen(string);
            }
        });
        android.widget.LinearLayout card = card(linearLayout, com.jo0sef.flow.S.l("Search engine", "محرك البحث"));
        int i = com.jo0sef.flow.S.sp.getInt("engine", 0);
        java.lang.String[] strArr = {"Google", "Bing", "DuckDuckGo"};
        final int i2 = 0;
        while (i2 < 3) {
            check(card, com.jo0sef.flow.R.drawable.ic_search, BLUE, strArr[i2], i2 == i, new java.lang.Runnable() { // from class: com.jo0sef.flow.SettingsScreen$$ExternalSyntheticLambda48
                @Override // java.lang.Runnable
                public final void run() {
                    com.jo0sef.flow.SettingsScreen.this.m89lambda$browser$41$comjo0sefflowSettingsScreen(i2);
                }
            });
            i2++;
        }
    }

    /* JADX INFO: Access modifiers changed from: package-private */
    /* renamed from: lambda$browser$39$com-jo0sef-flow-SettingsScreen  reason: not valid java name */
    public /* synthetic */ void m87lambda$browser$39$comjo0sefflowSettingsScreen(java.lang.String str) {
        if (!str.isEmpty() && !str.startsWith("http")) {
            str = "https://" + str;
        }
        com.jo0sef.flow.S.sp.edit().putString("browserhome", str).apply();
        refresh();
    }

    /* JADX INFO: Access modifiers changed from: package-private */
    /* renamed from: lambda$browser$40$com-jo0sef-flow-SettingsScreen  reason: not valid java name */
    public /* synthetic */ void m88lambda$browser$40$comjo0sefflowSettingsScreen(java.lang.String str) {
        com.jo0sef.flow.Ui.input(this.a, com.jo0sef.flow.S.l("Browser home page", "الصفحة الرئيسية للمتصفح"), str, "OK", new com.jo0sef.flow.Ui.Text() { // from class: com.jo0sef.flow.SettingsScreen$$ExternalSyntheticLambda67
            @Override // com.jo0sef.flow.Ui.Text
            public final void on(java.lang.String str2) {
                com.jo0sef.flow.SettingsScreen.this.m87lambda$browser$39$comjo0sefflowSettingsScreen(str2);
            }
        });
    }

    /* JADX INFO: Access modifiers changed from: package-private */
    /* renamed from: lambda$browser$41$com-jo0sef-flow-SettingsScreen  reason: not valid java name */
    public /* synthetic */ void m89lambda$browser$41$comjo0sefflowSettingsScreen(int i) {
        com.jo0sef.flow.S.sp.edit().putInt("engine", i).apply();
        refresh();
    }

    /* JADX INFO: Access modifiers changed from: package-private */
    public void cloud(android.widget.LinearLayout linearLayout) {
        text(linearLayout, com.jo0sef.flow.S.l("Flow does not have its own cloud. Your files are in the app folder, so you can move them to Google Drive, OneDrive or any other storage with Share or Save to device.", "فلو معندوش سحابة خاصة بيه. ملفاتك في فولدر التطبيق، فتقدر تنقلها لـ Google Drive أو OneDrive أو أي تخزين تاني بالمشاركة أو احفظ على الجهاز."));
        nav(card(linearLayout, null), com.jo0sef.flow.R.drawable.ic_folder, BLUE, com.jo0sef.flow.S.l("Open in Files app", "افتح في تطبيق الملفات"), null, new java.lang.Runnable() { // from class: com.jo0sef.flow.SettingsScreen$$ExternalSyntheticLambda51
            @Override // java.lang.Runnable
            public final void run() {
                com.jo0sef.flow.SettingsScreen.this.m90lambda$cloud$42$comjo0sefflowSettingsScreen();
            }
        });
    }

    /* JADX INFO: Access modifiers changed from: package-private */
    /* renamed from: lambda$cloud$42$com-jo0sef-flow-SettingsScreen  reason: not valid java name */
    public /* synthetic */ void m90lambda$cloud$42$comjo0sefflowSettingsScreen() {
        try {
            try {
                android.content.Intent intent = new android.content.Intent("android.intent.action.VIEW");
                intent.setDataAndType(android.net.Uri.parse("content://com.android.externalstorage.documents/root/primary"), "vnd.android.document/root");
                this.a.startActivity(intent);
            } catch (java.lang.Exception unused) {
            }
        } catch (java.lang.Exception unused2) {
            this.a.startActivity(new android.content.Intent("android.intent.action.GET_CONTENT").setType("*/*"));
        }
    }

    /* JADX INFO: Access modifiers changed from: package-private */
    public void protection(android.widget.LinearLayout linearLayout) {
        android.widget.LinearLayout card = card(linearLayout, null);
        sw(card, com.jo0sef.flow.R.drawable.ic_lock, GREEN, com.jo0sef.flow.S.l("App lock", "قفل التطبيق"), "applock", false, new java.lang.Runnable() { // from class: com.jo0sef.flow.SettingsScreen$$ExternalSyntheticLambda65
            @Override // java.lang.Runnable
            public final void run() {
                com.jo0sef.flow.SettingsScreen.lambda$protection$43();
            }
        });
        sw(card, com.jo0sef.flow.R.drawable.ic_repeat, ORANGE, com.jo0sef.flow.S.l("Lock when leaving the app", "اقفل لما أخرج من التطبيق"), "lockleave", true, null);
        footer(linearLayout, com.jo0sef.flow.S.l("Uses your screen lock (PIN, pattern, password or fingerprint). Set one in Android settings first.", "بيستخدم قفل الشاشة بتاعك (PIN أو نمط أو باسورد أو بصمة). فعّل واحد من إعدادات أندرويد الأول."));
    }

    /* JADX INFO: Access modifiers changed from: package-private */
    public static /* synthetic */ void lambda$protection$43() {
        if (com.jo0sef.flow.S.sp.getBoolean("applock", false)) {
            com.jo0sef.flow.MainActivity.authed = true;
        }
    }

    /* JADX INFO: Access modifiers changed from: package-private */
    public void folderPage(android.widget.LinearLayout linearLayout) {
        java.lang.String string = com.jo0sef.flow.S.sp.getString("dlfolder", "Downloads");
        java.util.ArrayList<java.lang.String> arrayList = new java.util.ArrayList();
        arrayList.add(".");
        java.io.File[] listFiles = com.jo0sef.flow.S.docs().listFiles();
        if (listFiles != null) {
            java.util.Arrays.sort(listFiles);
        }
        if (listFiles != null) {
            for (java.io.File file : listFiles) {
                if (file.isDirectory() && !file.getName().startsWith(".")) {
                    arrayList.add(file.getName());
                }
            }
        }
        if (!arrayList.contains("Downloads")) {
            arrayList.add(1, "Downloads");
        }
        android.widget.LinearLayout card = card(linearLayout, null);
        for (final java.lang.String str : arrayList) {
            check(card, com.jo0sef.flow.R.drawable.ic_folder, YELLOW, ".".equals(str) ? com.jo0sef.flow.S.t("Home") : str, str.equals(string), new java.lang.Runnable() { // from class: com.jo0sef.flow.SettingsScreen$$ExternalSyntheticLambda5
                @Override // java.lang.Runnable
                public final void run() {
                    com.jo0sef.flow.SettingsScreen.this.m96lambda$folderPage$44$comjo0sefflowSettingsScreen(str);
                }
            });
        }
        footer(linearLayout, com.jo0sef.flow.S.l("New downloads are saved here. Make more folders from My Files.", "التنزيلات الجديدة بتتحفظ هنا. اعمل مجلدات أكتر من ملفاتي."));
    }

    /* JADX INFO: Access modifiers changed from: package-private */
    /* renamed from: lambda$folderPage$44$com-jo0sef-flow-SettingsScreen  reason: not valid java name */
    public /* synthetic */ void m96lambda$folderPage$44$comjo0sefflowSettingsScreen(java.lang.String str) {
        com.jo0sef.flow.S.sp.edit().putString("dlfolder", str).apply();
        refresh();
    }

    /* JADX INFO: Access modifiers changed from: package-private */
    public void downloads(android.widget.LinearLayout linearLayout) {
        int i;
        int i2;
        java.lang.String string = com.jo0sef.flow.S.sp.getString("dlfolder", "Downloads");
        if (".".equals(string)) {
            string = com.jo0sef.flow.S.t("Home");
        }
        android.widget.LinearLayout card = card(linearLayout, null);
        nav(card, com.jo0sef.flow.R.drawable.ic_folder, YELLOW, com.jo0sef.flow.S.l("Download folder", "مجلد التنزيل"), string, new java.lang.Runnable() { // from class: com.jo0sef.flow.SettingsScreen$$ExternalSyntheticLambda39
            @Override // java.lang.Runnable
            public final void run() {
                com.jo0sef.flow.SettingsScreen.this.m91lambda$downloads$45$comjo0sefflowSettingsScreen();
            }
        });
        sw(card, com.jo0sef.flow.R.drawable.ic_wifi, BLUE, com.jo0sef.flow.S.l("Wi-Fi only", "واي فاي بس"), "wifionly", false, null);
        nav(card, com.jo0sef.flow.R.drawable.ic_clock, GREEN, com.jo0sef.flow.S.l("Keep downloading in background", "كمّل التنزيل في الخلفية"), com.jo0sef.flow.S.l("Battery setting", "إعداد البطارية"), new java.lang.Runnable() { // from class: com.jo0sef.flow.SettingsScreen$$ExternalSyntheticLambda40
            @Override // java.lang.Runnable
            public final void run() {
                com.jo0sef.flow.SettingsScreen.this.m92lambda$downloads$46$comjo0sefflowSettingsScreen();
            }
        });
        int i3 = com.jo0sef.flow.S.sp.getInt("conns", 6);
        if (i3 <= 2) {
            i = 0;
        } else if (i3 <= 4) {
            i = 1;
        } else if (i3 <= 6) {
            i2 = 2;
            seg(linearLayout, com.jo0sef.flow.S.l("Parallel connections", "عدد الاتصالات المتوازية"), new java.lang.String[]{"2", "4", "6", "8"}, i2, new com.jo0sef.flow.Ui.Pick() { // from class: com.jo0sef.flow.SettingsScreen$$ExternalSyntheticLambda41
                @Override // com.jo0sef.flow.Ui.Pick
                public final void on(int i4) {
                    com.jo0sef.flow.SettingsScreen.this.m93lambda$downloads$47$comjo0sefflowSettingsScreen(i4);
                }
            });
            android.widget.LinearLayout card2 = card(linearLayout, com.jo0sef.flow.S.l("Extractors (YouTube, Facebook, Instagram, TikTok, X)", "أدوات الاستخراج (يوتيوب، فيسبوك، إنستجرام، تيك توك، X)"));
            plain(card2, com.jo0sef.flow.R.drawable.ic_tools, GREEN, com.jo0sef.flow.S.l("Extractors", "أدوات الاستخراج"), com.jo0sef.flow.Engine.status());
            action(card2, com.jo0sef.flow.R.drawable.ic_download, BLUE, com.jo0sef.flow.S.l("Update now", "حدّث دلوقتي"), new java.lang.Runnable() { // from class: com.jo0sef.flow.SettingsScreen$$ExternalSyntheticLambda42
                @Override // java.lang.Runnable
                public final void run() {
                    com.jo0sef.flow.SettingsScreen.this.updateNow();
                }
            });
            sw(card2, com.jo0sef.flow.R.drawable.ic_clock, ORANGE, com.jo0sef.flow.S.l("Update automatically", "تحديث تلقائي"), "autoengine", true, null);
            footer(linearLayout, com.jo0sef.flow.S.l("Sites change often. Flow checks for new extractors when it opens and once a day, quietly. A new version is only kept if it passes a self-check, otherwise the old one stays. Only public videos work.", "المواقع بتتغير كتير. فلو بيدوّر على أدوات استخراج جديدة لما تفتحه ومرة كل يوم، من غير ما يزعجك. النسخة الجديدة بتتحفظ بس لو عدّت فحص ذاتي، وإلا القديمة بتفضل. الفيديوهات العامة بس هي اللي بتشتغل."));
        } else {
            i = 3;
        }
        i2 = i;
        seg(linearLayout, com.jo0sef.flow.S.l("Parallel connections", "عدد الاتصالات المتوازية"), new java.lang.String[]{"2", "4", "6", "8"}, i2, new com.jo0sef.flow.Ui.Pick() { // from class: com.jo0sef.flow.SettingsScreen$$ExternalSyntheticLambda41
            @Override // com.jo0sef.flow.Ui.Pick
            public final void on(int i4) {
                com.jo0sef.flow.SettingsScreen.this.m93lambda$downloads$47$comjo0sefflowSettingsScreen(i4);
            }
        });
        android.widget.LinearLayout card22 = card(linearLayout, com.jo0sef.flow.S.l("Extractors (YouTube, Facebook, Instagram, TikTok, X)", "أدوات الاستخراج (يوتيوب، فيسبوك، إنستجرام، تيك توك، X)"));
        plain(card22, com.jo0sef.flow.R.drawable.ic_tools, GREEN, com.jo0sef.flow.S.l("Extractors", "أدوات الاستخراج"), com.jo0sef.flow.Engine.status());
        action(card22, com.jo0sef.flow.R.drawable.ic_download, BLUE, com.jo0sef.flow.S.l("Update now", "حدّث دلوقتي"), new java.lang.Runnable() { // from class: com.jo0sef.flow.SettingsScreen$$ExternalSyntheticLambda42
            @Override // java.lang.Runnable
            public final void run() {
                com.jo0sef.flow.SettingsScreen.this.updateNow();
            }
        });
        sw(card22, com.jo0sef.flow.R.drawable.ic_clock, ORANGE, com.jo0sef.flow.S.l("Update automatically", "تحديث تلقائي"), "autoengine", true, null);
        footer(linearLayout, com.jo0sef.flow.S.l("Sites change often. Flow checks for new extractors when it opens and once a day, quietly. A new version is only kept if it passes a self-check, otherwise the old one stays. Only public videos work.", "المواقع بتتغير كتير. فلو بيدوّر على أدوات استخراج جديدة لما تفتحه ومرة كل يوم، من غير ما يزعجك. النسخة الجديدة بتتحفظ بس لو عدّت فحص ذاتي، وإلا القديمة بتفضل. الفيديوهات العامة بس هي اللي بتشتغل."));
    }

    /* JADX INFO: Access modifiers changed from: package-private */
    /* renamed from: lambda$downloads$45$com-jo0sef-flow-SettingsScreen  reason: not valid java name */
    public /* synthetic */ void m91lambda$downloads$45$comjo0sefflowSettingsScreen() {
        push(com.jo0sef.flow.S.l("Download folder", "مجلد التنزيل"), new com.jo0sef.flow.SettingsScreen.Fill() { // from class: com.jo0sef.flow.SettingsScreen$$ExternalSyntheticLambda38
            @Override // com.jo0sef.flow.SettingsScreen.Fill
            public final void on(android.widget.LinearLayout linearLayout) {
                com.jo0sef.flow.SettingsScreen.this.folderPage(linearLayout);
            }
        });
    }

    /* JADX INFO: Access modifiers changed from: package-private */
    /* renamed from: lambda$downloads$46$com-jo0sef-flow-SettingsScreen  reason: not valid java name */
    public /* synthetic */ void m92lambda$downloads$46$comjo0sefflowSettingsScreen() {
        this.a.requestBattery();
    }

    /* JADX INFO: Access modifiers changed from: package-private */
    /* renamed from: lambda$downloads$47$com-jo0sef-flow-SettingsScreen  reason: not valid java name */
    public /* synthetic */ void m93lambda$downloads$47$comjo0sefflowSettingsScreen(int i) {
        com.jo0sef.flow.S.sp.edit().putInt("conns", new int[]{2, 4, 6, 8}[i]).apply();
        refresh();
    }

    /* JADX INFO: Access modifiers changed from: package-private */
    /* renamed from: lambda$updateNow$48$com-jo0sef-flow-SettingsScreen  reason: not valid java name */
    public /* synthetic */ void m126lambda$updateNow$48$comjo0sefflowSettingsScreen(android.app.AlertDialog alertDialog, java.lang.String str, boolean z) {
        alertDialog.dismiss();
        com.jo0sef.flow.Ui.alert(this.a, com.jo0sef.flow.S.l("Extractors", "أدوات الاستخراج"), str);
        refresh();
    }

    /* JADX INFO: Access modifiers changed from: package-private */
    public void updateNow() {
        final android.app.AlertDialog busy = com.jo0sef.flow.Ui.busy(this.a, com.jo0sef.flow.S.l("Checking for updates...", "بشوف التحديثات..."));
        com.jo0sef.flow.Engine.update(new com.jo0sef.flow.Engine.Done() { // from class: com.jo0sef.flow.SettingsScreen$$ExternalSyntheticLambda7
            @Override // com.jo0sef.flow.Engine.Done
            public final void on(java.lang.String str, boolean z) {
                com.jo0sef.flow.SettingsScreen.this.m126lambda$updateNow$48$comjo0sefflowSettingsScreen(busy, str, z);
            }
        });
    }

    /* JADX INFO: Access modifiers changed from: package-private */
    public void fileSettings(android.widget.LinearLayout linearLayout) {
        int i = com.jo0sef.flow.S.sp.getInt("sortby", 0);
        android.widget.LinearLayout card = card(linearLayout, com.jo0sef.flow.S.l("Sort files by", "ترتيب الملفات حسب"));
        java.lang.String[] strArr = {com.jo0sef.flow.S.l("Name, A to Z", "الاسم، من أ إلى ي"), com.jo0sef.flow.S.l("Name, Z to A", "الاسم، من ي إلى أ"), com.jo0sef.flow.S.l("Date added, newest first", "تاريخ الإضافة، الأحدث الأول"), com.jo0sef.flow.S.l("Date added, oldest first", "تاريخ الإضافة، الأقدم الأول"), com.jo0sef.flow.S.l("Size, largest first", "الحجم، الأكبر الأول"), com.jo0sef.flow.S.l("Size, smallest first", "الحجم، الأصغر الأول")};
        int[] iArr = {0, 4, 1, 3, 2, 5};
        int[] iArr2 = {com.jo0sef.flow.R.drawable.ic_sort, com.jo0sef.flow.R.drawable.ic_sort, com.jo0sef.flow.R.drawable.ic_clock, com.jo0sef.flow.R.drawable.ic_clock, com.jo0sef.flow.R.drawable.ic_storage, com.jo0sef.flow.R.drawable.ic_storage};
        for (int i2 = 0; i2 < 6; i2++) {
            final int i3 = iArr[i2];
            check(card, iArr2[i2], com.jo0sef.flow.S.accent(), strArr[i2], i3 == i, new java.lang.Runnable() { // from class: com.jo0sef.flow.SettingsScreen$$ExternalSyntheticLambda49
                @Override // java.lang.Runnable
                public final void run() {
                    com.jo0sef.flow.SettingsScreen.this.m94lambda$fileSettings$49$comjo0sefflowSettingsScreen(i3);
                }
            });
        }
        sw(card(linearLayout, null), com.jo0sef.flow.R.drawable.ic_folder, YELLOW, com.jo0sef.flow.S.l("Folders first", "المجلدات الأول"), "foldersfirst", true, null);
        android.widget.LinearLayout card2 = card(linearLayout, null);
        nav(card2, com.jo0sef.flow.R.drawable.ic_trash, RED, com.jo0sef.flow.S.t("Trash"), null, new java.lang.Runnable() { // from class: com.jo0sef.flow.SettingsScreen$$ExternalSyntheticLambda50
            @Override // java.lang.Runnable
            public final void run() {
                com.jo0sef.flow.SettingsScreen.this.m95lambda$fileSettings$50$comjo0sefflowSettingsScreen();
            }
        });
        sw(card2, com.jo0sef.flow.R.drawable.ic_clock, ORANGE, com.jo0sef.flow.S.t("Empty Trash after 30 days"), "trash30", false, null);
        footer(linearLayout, com.jo0sef.flow.S.l("Deleted files go to Trash first.", "الملفات المحذوفة بتروح السلة الأول."));
    }

    /* JADX INFO: Access modifiers changed from: package-private */
    /* renamed from: lambda$fileSettings$49$com-jo0sef-flow-SettingsScreen  reason: not valid java name */
    public /* synthetic */ void m94lambda$fileSettings$49$comjo0sefflowSettingsScreen(int i) {
        com.jo0sef.flow.S.sp.edit().putInt("sortby", i).apply();
        refresh();
    }

    /* JADX INFO: Access modifiers changed from: package-private */
    /* renamed from: lambda$fileSettings$50$com-jo0sef-flow-SettingsScreen  reason: not valid java name */
    public /* synthetic */ void m95lambda$fileSettings$50$comjo0sefflowSettingsScreen() {
        this.a.openTrash();
    }

    /* JADX INFO: Access modifiers changed from: package-private */
    public void player(android.widget.LinearLayout linearLayout) {
        android.widget.LinearLayout card = card(linearLayout, null);
        sw(card, com.jo0sef.flow.R.drawable.ic_play, PINK, com.jo0sef.flow.S.l("Autoplay", "تشغيل تلقائي"), "autoplay", true, null);
        sw(card, com.jo0sef.flow.R.drawable.ic_repeat, PURPLE, com.jo0sef.flow.S.l("Loop", "تكرار"), "loop", false, null);
        float f = com.jo0sef.flow.S.sp.getFloat("playspeed", 1.0f);
        seg(linearLayout, com.jo0sef.flow.S.l("Default speed", "السرعة الافتراضية"), new java.lang.String[]{"0.5x", "1x", "1.5x", "2x"}, f <= 0.5f ? 0 : f <= 1.0f ? 1 : f <= 1.5f ? 2 : 3, new com.jo0sef.flow.Ui.Pick() { // from class: com.jo0sef.flow.SettingsScreen$$ExternalSyntheticLambda4
            @Override // com.jo0sef.flow.Ui.Pick
            public final void on(int i) {
                com.jo0sef.flow.SettingsScreen.this.m101lambda$player$51$comjo0sefflowSettingsScreen(i);
            }
        });
    }

    /* JADX INFO: Access modifiers changed from: package-private */
    /* renamed from: lambda$player$51$com-jo0sef-flow-SettingsScreen  reason: not valid java name */
    public /* synthetic */ void m101lambda$player$51$comjo0sefflowSettingsScreen(int i) {
        com.jo0sef.flow.S.sp.edit().putFloat("playspeed", new float[]{0.5f, 1.0f, 1.5f, 2.0f}[i]).apply();
        refresh();
    }

    /* JADX INFO: Access modifiers changed from: package-private */
    public void legal(android.widget.LinearLayout linearLayout) {
        text(linearLayout, com.jo0sef.flow.S.l("Personal use only. Download only content you own or have permission to download. You are responsible for following the terms of the sites you use and the laws where you live. Flow is not affiliated with YouTube, Facebook, Instagram, TikTok, X or any other site, and does not bypass logins, paywalls or DRM.", "للاستخدام الشخصي فقط. حمّل بس المحتوى اللي تملكه أو مسموح لك تحمله. إنت المسؤول عن الالتزام بشروط المواقع اللي بتستخدمها وقوانين بلدك. فلو مالوش علاقة بيوتيوب أو فيسبوك أو إنستجرام أو تيك توك أو X أو أي موقع تاني، ومبيتخطاش تسجيل الدخول أو الاشتراكات أو الحماية DRM."));
    }

    /* JADX INFO: Access modifiers changed from: package-private */
    public void storage(android.widget.LinearLayout linearLayout) {
        android.widget.LinearLayout card = card(linearLayout, null);
        java.io.File docs = com.jo0sef.flow.S.docs();
        java.io.File trashDir = com.jo0sef.flow.S.trashDir();
        long dirSize = com.jo0sef.flow.S.dirSize(docs);
        long dirSize2 = com.jo0sef.flow.S.dirSize(trashDir);
        if (dirSize >= dirSize2) {
            dirSize -= dirSize2;
        }
        plain(card, com.jo0sef.flow.R.drawable.ic_storage, BLUE, com.jo0sef.flow.S.l("All Flow files", "كل ملفات فلو"), com.jo0sef.flow.S.size(dirSize));
        plain(card, com.jo0sef.flow.R.drawable.ic_trash, RED, com.jo0sef.flow.S.t("Trash"), com.jo0sef.flow.S.size(dirSize2));
        plain(card, com.jo0sef.flow.R.drawable.ic_info, GRAY, com.jo0sef.flow.S.l("Free on device", "المتاح على الجهاز"), com.jo0sef.flow.S.size(docs.getUsableSpace()));
    }
}
