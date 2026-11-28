package com.jo0sef.netscope;
/* loaded from: classes.dex */
public class MainActivity extends android.app.Activity {
    com.jo0sef.netscope.Net.Bonjour bonjour;
    android.widget.FrameLayout content;
    android.widget.TextView devCount;
    android.widget.LinearLayout devList;
    android.widget.TextView devNet;
    com.jo0sef.netscope.UI.Seg filter;
    com.jo0sef.netscope.UI.Gauge gauge;
    android.widget.TextView hist;
    long lastRebuild;
    android.content.SharedPreferences prefs;
    android.widget.ProgressBar prog;
    android.widget.FrameLayout root;
    android.widget.TextView sDl;
    android.widget.TextView sJit;
    android.widget.TextView sPing;
    android.widget.TextView sUl;
    android.widget.TextView scanBtn;
    boolean scanning;
    com.jo0sef.netscope.Speed speed;
    android.widget.TextView speedBtn;
    android.widget.LinearLayout tabBar;
    final android.os.Handler main = new android.os.Handler(android.os.Looper.getMainLooper());
    android.view.View[] pages = new android.view.View[4];
    android.widget.TextView[] tabViews = new android.widget.TextView[4];
    android.widget.ImageView[] tabIcons = new android.widget.ImageView[4];
    int curTab = 0;
    final java.util.ArrayList<android.view.View> stack = new java.util.ArrayList<>();
    final java.util.ArrayList<com.jo0sef.netscope.Net.Dev> devices = new java.util.ArrayList<>();

    @Override // android.app.Activity
    protected void onCreate(android.os.Bundle bundle) {
        super.onCreate(bundle);
        this.prefs = getSharedPreferences("p", 0);
        com.jo0sef.netscope.UI.dens = getResources().getDisplayMetrics().density;
        com.jo0sef.netscope.I18n.ar = this.prefs.getBoolean("arabic", false);
        boolean z = true;
        com.jo0sef.netscope.UI.accent = com.jo0sef.netscope.UI.ACCENTS[java.lang.Math.max(0, java.lang.Math.min(com.jo0sef.netscope.UI.ACCENTS.length - 1, this.prefs.getInt("accent", 0)))];
        int i = this.prefs.getInt("appearance", 2);
        if (i != 2 && (i != 0 || (getResources().getConfiguration().uiMode & 48) != 32)) {
            z = false;
        }
        com.jo0sef.netscope.UI.dark = z;
        build(this.prefs.getInt("tab", 0));
    }

    void build(int i) {
        android.view.Window window = getWindow();
        window.setStatusBarColor(com.jo0sef.netscope.UI.bg());
        window.setNavigationBarColor(com.jo0sef.netscope.UI.bg());
        window.getDecorView().setSystemUiVisibility(com.jo0sef.netscope.UI.dark ? 0 : (android.os.Build.VERSION.SDK_INT >= 26 ? 16 : 0) | 8192);
        android.widget.FrameLayout frameLayout = new android.widget.FrameLayout(this);
        this.root = frameLayout;
        frameLayout.setBackgroundColor(com.jo0sef.netscope.UI.bg());
        this.root.setLayoutDirection(com.jo0sef.netscope.I18n.ar ? 1 : 0);
        android.widget.LinearLayout linearLayout = new android.widget.LinearLayout(this);
        linearLayout.setOrientation(1);
        android.widget.FrameLayout frameLayout2 = new android.widget.FrameLayout(this);
        this.content = frameLayout2;
        linearLayout.addView(frameLayout2, new android.widget.LinearLayout.LayoutParams(-1, 0, 1.0f));
        android.widget.LinearLayout linearLayout2 = new android.widget.LinearLayout(this);
        this.tabBar = linearLayout2;
        linearLayout2.setOrientation(0);
        this.tabBar.setBackgroundColor(com.jo0sef.netscope.UI.dark ? -16053492 : -723722);
        java.lang.String[] strArr = {"Devices", "Speed", "Tools", "Settings"};
        int[] iArr = {R_ic_wifi(), R_ic_speed(), R_ic_tools(), R_ic_gear()};
        for (final int i2 = 0; i2 < 4; i2++) {
            android.widget.LinearLayout linearLayout3 = new android.widget.LinearLayout(this);
            linearLayout3.setOrientation(1);
            linearLayout3.setGravity(17);
            linearLayout3.setPadding(0, com.jo0sef.netscope.UI.dp(8.0f), 0, com.jo0sef.netscope.UI.dp(6.0f));
            android.widget.ImageView imageView = new android.widget.ImageView(this);
            imageView.setImageResource(iArr[i2]);
            linearLayout3.addView(imageView, new android.widget.LinearLayout.LayoutParams(com.jo0sef.netscope.UI.dp(26.0f), com.jo0sef.netscope.UI.dp(26.0f)));
            android.widget.TextView textView = new android.widget.TextView(this);
            textView.setGravity(17);
            textView.setText(com.jo0sef.netscope.I18n.t(strArr[i2]));
            textView.setTextSize(11.0f);
            textView.setSingleLine(true);
            linearLayout3.addView(textView, com.jo0sef.netscope.UI.lp(-2, -2, 0, 2, 0, 0));
            linearLayout3.setOnClickListener(new android.view.View.OnClickListener() { // from class: com.jo0sef.netscope.MainActivity$$ExternalSyntheticLambda14
                @Override // android.view.View.OnClickListener
                public final void onClick(android.view.View view) {
                    com.jo0sef.netscope.MainActivity.this.m155lambda$build$0$comjo0sefnetscopeMainActivity(i2, view);
                }
            });
            this.tabBar.addView(linearLayout3, new android.widget.LinearLayout.LayoutParams(0, -2, 1.0f));
            this.tabViews[i2] = textView;
            this.tabIcons[i2] = imageView;
        }
        linearLayout.addView(this.tabBar, new android.widget.LinearLayout.LayoutParams(-1, -2));
        this.root.addView(linearLayout, new android.widget.FrameLayout.LayoutParams(-1, -1));
        setContentView(this.root);
        this.pages[0] = devicesPage();
        this.pages[1] = speedPage();
        this.pages[2] = toolsPage();
        this.pages[3] = settingsPage();
        for (android.view.View view : this.pages) {
            this.content.addView(view, new android.widget.FrameLayout.LayoutParams(-1, -1));
        }
        this.stack.clear();
        selectTab(i);
        requestLocationOnce();
    }

    /* JADX INFO: Access modifiers changed from: package-private */
    /* renamed from: lambda$build$0$com-jo0sef-netscope-MainActivity  reason: not valid java name */
    public /* synthetic */ void m155lambda$build$0$comjo0sefnetscopeMainActivity(int i, android.view.View view) {
        selectTab(i);
    }

    int R_ic_wifi() {
        return getResources().getIdentifier("ic_wifi", "drawable", getPackageName());
    }

    int R_ic_speed() {
        return getResources().getIdentifier("ic_speed", "drawable", getPackageName());
    }

    int R_ic_tools() {
        return getResources().getIdentifier("ic_tools", "drawable", getPackageName());
    }

    int R_ic_gear() {
        return getResources().getIdentifier("ic_gear", "drawable", getPackageName());
    }

    void selectTab(int i) {
        this.curTab = i;
        this.prefs.edit().putInt("tab", i).apply();
        while (!this.stack.isEmpty()) {
            popPage();
        }
        int i2 = 0;
        while (i2 < 4) {
            this.pages[i2].setVisibility(i2 == i ? 0 : 8);
            this.tabViews[i2].setTextColor(i2 == i ? com.jo0sef.netscope.UI.accent : com.jo0sef.netscope.UI.fg2());
            this.tabIcons[i2].setColorFilter(i2 == i ? com.jo0sef.netscope.UI.accent : com.jo0sef.netscope.UI.fg2(), android.graphics.PorterDuff.Mode.SRC_IN);
            i2++;
        }
        if (i == 0 && this.devices.isEmpty() && !this.scanning) {
            startScan();
        }
    }

    void pushPage(android.view.View view) {
        this.stack.add(view);
        this.content.addView(view, new android.widget.FrameLayout.LayoutParams(-1, -1));
        view.setBackgroundColor(com.jo0sef.netscope.UI.bg());
    }

    void popPage() {
        if (this.stack.isEmpty()) {
            return;
        }
        java.util.ArrayList<android.view.View> arrayList = this.stack;
        this.content.removeView(arrayList.remove(arrayList.size() - 1));
    }

    @Override // android.app.Activity
    public void onBackPressed() {
        if (this.stack.isEmpty()) {
            super.onBackPressed();
        } else {
            popPage();
        }
    }

    android.widget.ScrollView scroll(android.widget.LinearLayout linearLayout) {
        android.widget.ScrollView scrollView = new android.widget.ScrollView(this);
        scrollView.setFillViewport(false);
        linearLayout.setPadding(com.jo0sef.netscope.UI.dp(16.0f), com.jo0sef.netscope.UI.dp(12.0f), com.jo0sef.netscope.UI.dp(16.0f), com.jo0sef.netscope.UI.dp(24.0f));
        scrollView.addView(linearLayout, new android.widget.FrameLayout.LayoutParams(-1, -2));
        return scrollView;
    }

    android.widget.LinearLayout col() {
        android.widget.LinearLayout linearLayout = new android.widget.LinearLayout(this);
        linearLayout.setOrientation(1);
        return linearLayout;
    }

    android.widget.TextView title(java.lang.String str) {
        android.widget.TextView text = com.jo0sef.netscope.UI.text(this, str, 32.0f, true, com.jo0sef.netscope.UI.fg());
        text.setPadding(com.jo0sef.netscope.UI.dp(4.0f), com.jo0sef.netscope.UI.dp(10.0f), 0, com.jo0sef.netscope.UI.dp(10.0f));
        return text;
    }

    void toast(java.lang.String str) {
        android.widget.Toast.makeText(this, com.jo0sef.netscope.I18n.t(str), 0).show();
    }

    void share(java.lang.String str) {
        android.content.Intent intent = new android.content.Intent("android.intent.action.SEND");
        intent.setType("text/plain");
        intent.putExtra("android.intent.extra.TEXT", str);
        startActivity(android.content.Intent.createChooser(intent, com.jo0sef.netscope.I18n.t("Share")));
    }

    void copy(java.lang.String str) {
        ((android.content.ClipboardManager) getSystemService("clipboard")).setPrimaryClip(android.content.ClipData.newPlainText("netscope", str));
    }

    void requestLocationOnce() {
        if (checkSelfPermission("android.permission.ACCESS_FINE_LOCATION") == 0 || this.prefs.getBoolean("askedLoc", false)) {
            return;
        }
        this.prefs.edit().putBoolean("askedLoc", true).apply();
        requestPermissions(new java.lang.String[]{"android.permission.ACCESS_FINE_LOCATION"}, 1);
    }

    @Override // android.app.Activity
    public void onRequestPermissionsResult(int i, java.lang.String[] strArr, int[] iArr) {
        updateNet();
    }

    java.lang.String ssid() {
        try {
            if (checkSelfPermission("android.permission.ACCESS_FINE_LOCATION") != 0) {
                return null;
            }
            android.net.wifi.WifiInfo connectionInfo = ((android.net.wifi.WifiManager) getApplicationContext().getSystemService("wifi")).getConnectionInfo();
            java.lang.String ssid = connectionInfo == null ? null : connectionInfo.getSSID();
            if (ssid != null && !ssid.equals("<unknown ssid>")) {
                return ssid.replace("\"", "");
            }
            return null;
        } catch (java.lang.Exception unused) {
            return null;
        }
    }

    android.view.View devicesPage() {
        android.widget.FrameLayout frameLayout = new android.widget.FrameLayout(this);
        android.widget.LinearLayout col = col();
        col.addView(title("Devices"));
        android.widget.LinearLayout card = com.jo0sef.netscope.UI.card(this);
        this.devCount = com.jo0sef.netscope.UI.text(this, "0", 44.0f, true, com.jo0sef.netscope.UI.accent);
        android.widget.TextView text = com.jo0sef.netscope.UI.text(this, "devices online", 13.0f, false, com.jo0sef.netscope.UI.fg2());
        this.devNet = com.jo0sef.netscope.UI.text(this, "", 14.0f, false, com.jo0sef.netscope.UI.fg());
        this.scanBtn = com.jo0sef.netscope.UI.button(this, "Scan network", new android.view.View.OnClickListener() { // from class: com.jo0sef.netscope.MainActivity$$ExternalSyntheticLambda5
            @Override // android.view.View.OnClickListener
            public final void onClick(android.view.View view) {
                com.jo0sef.netscope.MainActivity.this.m157lambda$devicesPage$1$comjo0sefnetscopeMainActivity(view);
            }
        });
        android.widget.ProgressBar progressBar = new android.widget.ProgressBar(this, null, 16842872);
        this.prog = progressBar;
        progressBar.setMax(100);
        this.prog.setVisibility(4);
        this.prog.getProgressDrawable().setColorFilter(com.jo0sef.netscope.UI.accent, android.graphics.PorterDuff.Mode.SRC_IN);
        android.widget.LinearLayout linearLayout = new android.widget.LinearLayout(this);
        linearLayout.setOrientation(0);
        linearLayout.setGravity(80);
        linearLayout.addView(this.devCount);
        linearLayout.addView(text, com.jo0sef.netscope.UI.lp(-2, -2, 8, 0, 8, 8));
        card.addView(linearLayout);
        card.addView(this.devNet, com.jo0sef.netscope.UI.lp(-1, -2, 0, 2, 0, 0));
        card.addView(this.scanBtn, com.jo0sef.netscope.UI.lp(-1, com.jo0sef.netscope.UI.dp(48.0f) / ((int) com.jo0sef.netscope.UI.dens) > 0 ? com.jo0sef.netscope.UI.dp(48.0f) : 140, 0, 12, 0, 0));
        card.addView(this.prog, com.jo0sef.netscope.UI.lp(-1, com.jo0sef.netscope.UI.dp(6.0f), 0, 8, 0, 0));
        col.addView(card);
        com.jo0sef.netscope.UI.Seg seg = new com.jo0sef.netscope.UI.Seg(this, new java.lang.String[]{"All", "New", "Slow"}, 0, true, new com.jo0sef.netscope.UI.Seg.OnSel() { // from class: com.jo0sef.netscope.MainActivity$$ExternalSyntheticLambda6
            @Override // com.jo0sef.netscope.UI.Seg.OnSel
            public final void sel(int i) {
                com.jo0sef.netscope.MainActivity.this.m158lambda$devicesPage$2$comjo0sefnetscopeMainActivity(i);
            }
        });
        this.filter = seg;
        col.addView(seg, com.jo0sef.netscope.UI.lp(-1, -2, 0, 12, 0, 6));
        android.widget.LinearLayout col2 = col();
        this.devList = col2;
        col.addView(col2);
        frameLayout.addView(scroll(col));
        android.widget.TextView text2 = com.jo0sef.netscope.UI.text(this, "⇪", 22.0f, true, com.jo0sef.netscope.UI.accent);
        text2.setPadding(com.jo0sef.netscope.UI.dp(14.0f), com.jo0sef.netscope.UI.dp(10.0f), com.jo0sef.netscope.UI.dp(14.0f), com.jo0sef.netscope.UI.dp(10.0f));
        text2.setOnClickListener(new android.view.View.OnClickListener() { // from class: com.jo0sef.netscope.MainActivity$$ExternalSyntheticLambda7
            @Override // android.view.View.OnClickListener
            public final void onClick(android.view.View view) {
                com.jo0sef.netscope.MainActivity.this.m159lambda$devicesPage$3$comjo0sefnetscopeMainActivity(view);
            }
        });
        android.widget.FrameLayout.LayoutParams layoutParams = new android.widget.FrameLayout.LayoutParams(-2, -2, 8388661);
        layoutParams.topMargin = com.jo0sef.netscope.UI.dp(10.0f);
        layoutParams.setMarginEnd(com.jo0sef.netscope.UI.dp(8.0f));
        frameLayout.addView(text2, layoutParams);
        updateNet();
        return frameLayout;
    }

    /* JADX INFO: Access modifiers changed from: package-private */
    /* renamed from: lambda$devicesPage$1$com-jo0sef-netscope-MainActivity  reason: not valid java name */
    public /* synthetic */ void m157lambda$devicesPage$1$comjo0sefnetscopeMainActivity(android.view.View view) {
        startScan();
    }

    /* JADX INFO: Access modifiers changed from: package-private */
    /* renamed from: lambda$devicesPage$2$com-jo0sef-netscope-MainActivity  reason: not valid java name */
    public /* synthetic */ void m158lambda$devicesPage$2$comjo0sefnetscopeMainActivity(int i) {
        rebuildList();
    }

    /* JADX INFO: Access modifiers changed from: package-private */
    /* renamed from: lambda$devicesPage$3$com-jo0sef-netscope-MainActivity  reason: not valid java name */
    public /* synthetic */ void m159lambda$devicesPage$3$comjo0sefnetscopeMainActivity(android.view.View view) {
        shareDevices();
    }

    void updateNet() {
        java.lang.String str;
        if (this.devNet == null) {
            return;
        }
        long[] localNet = com.jo0sef.netscope.Net.localNet();
        java.lang.String ssid = ssid();
        if (localNet == null) {
            this.devNet.setText(com.jo0sef.netscope.I18n.t("Not connected to Wi-Fi"));
            return;
        }
        android.widget.TextView textView = this.devNet;
        java.lang.StringBuilder sb = new java.lang.StringBuilder();
        sb.append(com.jo0sef.netscope.I18n.t("Wi-Fi"));
        if (ssid != null) {
            str = " " + ssid;
        } else {
            str = "";
        }
        sb.append(str);
        sb.append("  ·  ");
        sb.append(com.jo0sef.netscope.I18n.t("My IP "));
        sb.append(com.jo0sef.netscope.Net.ipString(localNet[0]));
        sb.append("/");
        sb.append(localNet[1]);
        textView.setText(sb.toString());
    }

    void shareDevices() {
        java.lang.String str;
        java.lang.StringBuilder sb = new java.lang.StringBuilder("NetScope scan: " + this.devices.size() + " devices\n\n");
        java.util.Iterator<com.jo0sef.netscope.Net.Dev> it = this.devices.iterator();
        while (it.hasNext()) {
            com.jo0sef.netscope.Net.Dev next = it.next();
            sb.append(next.ipStr());
            sb.append("  |  ");
            sb.append(next.title(this));
            sb.append("  |  ");
            sb.append(com.jo0sef.netscope.I18n.t(next.kind()));
            java.lang.String str2 = "";
            if (next.mac != null) {
                str = "  |  " + next.mac;
            } else {
                str = "";
            }
            sb.append(str);
            if (next.ping >= 0.0d) {
                str2 = "  |  " + java.lang.Math.round(next.ping) + " ms";
            }
            sb.append(str2);
            sb.append("\n");
        }
        share(sb.toString());
    }

    void startScan() {
        if (this.scanning) {
            return;
        }
        updateNet();
        this.scanning = true;
        this.devices.clear();
        rebuildList();
        this.devCount.setText("0");
        this.scanBtn.setText(com.jo0sef.netscope.I18n.t("Scanning…"));
        this.scanBtn.setAlpha(0.6f);
        this.prog.setProgress(0);
        this.prog.setVisibility(0);
        com.jo0sef.netscope.Net.Bonjour bonjour = this.bonjour;
        if (bonjour != null) {
            bonjour.stop();
        }
        com.jo0sef.netscope.Net.Bonjour bonjour2 = new com.jo0sef.netscope.Net.Bonjour();
        this.bonjour = bonjour2;
        bonjour2.start(this);
        com.jo0sef.netscope.Net.scan(this, this.bonjour, new com.jo0sef.netscope.MainActivity.AnonymousClass1(new java.util.HashSet(this.prefs.getStringSet("knownIPs", new java.util.HashSet()))));
    }

    /* JADX INFO: Access modifiers changed from: package-private */
    /* renamed from: com.jo0sef.netscope.MainActivity$1  reason: invalid class name */
    /* loaded from: classes.dex */
    public class AnonymousClass1 implements com.jo0sef.netscope.Net.Listener {
        final /* synthetic */ java.util.Set val$known;

        AnonymousClass1(java.util.Set set) {
            this.val$known = set;
        }

        /* JADX INFO: Access modifiers changed from: package-private */
        /* renamed from: lambda$progress$0$com-jo0sef-netscope-MainActivity$1  reason: not valid java name */
        public /* synthetic */ void m181lambda$progress$0$comjo0sefnetscopeMainActivity$1(float f) {
            com.jo0sef.netscope.MainActivity.this.prog.setProgress((int) (f * 100.0f));
        }

        @Override // com.jo0sef.netscope.Net.Listener
        public void progress(final float f) {
            com.jo0sef.netscope.MainActivity.this.main.post(new java.lang.Runnable() { // from class: com.jo0sef.netscope.MainActivity$1$$ExternalSyntheticLambda0
                @Override // java.lang.Runnable
                public final void run() {
                    com.jo0sef.netscope.MainActivity.AnonymousClass1.this.m181lambda$progress$0$comjo0sefnetscopeMainActivity$1(f);
                }
            });
        }

        @Override // com.jo0sef.netscope.Net.Listener
        public void device(final com.jo0sef.netscope.Net.Dev dev) {
            android.os.Handler handler = com.jo0sef.netscope.MainActivity.this.main;
            final java.util.Set set = this.val$known;
            handler.post(new java.lang.Runnable() { // from class: com.jo0sef.netscope.MainActivity$1$$ExternalSyntheticLambda1
                @Override // java.lang.Runnable
                public final void run() {
                    com.jo0sef.netscope.MainActivity.AnonymousClass1.this.m179lambda$device$2$comjo0sefnetscopeMainActivity$1(dev, set);
                }
            });
        }

        /* JADX INFO: Access modifiers changed from: package-private */
        /* renamed from: lambda$device$2$com-jo0sef-netscope-MainActivity$1  reason: not valid java name */
        public /* synthetic */ void m179lambda$device$2$comjo0sefnetscopeMainActivity$1(com.jo0sef.netscope.Net.Dev dev, java.util.Set set) {
            dev.isNew = (set.isEmpty() || set.contains(dev.ipStr()) || dev.me) ? false : true;
            com.jo0sef.netscope.MainActivity.this.devices.add(dev);
            java.util.Collections.sort(com.jo0sef.netscope.MainActivity.this.devices, new java.util.Comparator() { // from class: com.jo0sef.netscope.MainActivity$1$$ExternalSyntheticLambda2
                @Override // java.util.Comparator
                public final int compare(java.lang.Object obj, java.lang.Object obj2) {
                    int compare;
                    compare = java.lang.Long.compare(((com.jo0sef.netscope.Net.Dev) obj).ip, ((com.jo0sef.netscope.Net.Dev) obj2).ip);
                    return compare;
                }
            });
            com.jo0sef.netscope.MainActivity.this.devCount.setText(java.lang.String.valueOf(com.jo0sef.netscope.MainActivity.this.devices.size()));
            long uptimeMillis = android.os.SystemClock.uptimeMillis();
            if (uptimeMillis - com.jo0sef.netscope.MainActivity.this.lastRebuild > 400) {
                com.jo0sef.netscope.MainActivity.this.lastRebuild = uptimeMillis;
                com.jo0sef.netscope.MainActivity.this.rebuildList();
            }
        }

        @Override // com.jo0sef.netscope.Net.Listener
        public void done(final java.util.List<com.jo0sef.netscope.Net.Dev> list) {
            com.jo0sef.netscope.MainActivity.this.main.post(new java.lang.Runnable() { // from class: com.jo0sef.netscope.MainActivity$1$$ExternalSyntheticLambda3
                @Override // java.lang.Runnable
                public final void run() {
                    com.jo0sef.netscope.MainActivity.AnonymousClass1.this.m180lambda$done$3$comjo0sefnetscopeMainActivity$1(list);
                }
            });
        }

        /* JADX INFO: Access modifiers changed from: package-private */
        /* renamed from: lambda$done$3$com-jo0sef-netscope-MainActivity$1  reason: not valid java name */
        public /* synthetic */ void m180lambda$done$3$comjo0sefnetscopeMainActivity$1(java.util.List list) {
            java.util.HashMap hashMap = new java.util.HashMap();
            java.util.Iterator<com.jo0sef.netscope.Net.Dev> it = com.jo0sef.netscope.MainActivity.this.devices.iterator();
            while (it.hasNext()) {
                com.jo0sef.netscope.Net.Dev next = it.next();
                hashMap.put(java.lang.Long.valueOf(next.ip), java.lang.Boolean.valueOf(next.isNew));
            }
            com.jo0sef.netscope.MainActivity.this.devices.clear();
            com.jo0sef.netscope.MainActivity.this.devices.addAll(list);
            java.util.HashSet hashSet = new java.util.HashSet();
            java.util.Iterator<com.jo0sef.netscope.Net.Dev> it2 = com.jo0sef.netscope.MainActivity.this.devices.iterator();
            while (true) {
                boolean z = false;
                if (!it2.hasNext()) {
                    break;
                }
                com.jo0sef.netscope.Net.Dev next2 = it2.next();
                java.lang.Boolean bool = (java.lang.Boolean) hashMap.get(java.lang.Long.valueOf(next2.ip));
                if (bool != null && bool.booleanValue()) {
                    z = true;
                }
                next2.isNew = z;
                hashSet.add(next2.ipStr());
            }
            com.jo0sef.netscope.MainActivity.this.prefs.edit().putStringSet("knownIPs", hashSet).apply();
            com.jo0sef.netscope.MainActivity.this.devCount.setText(java.lang.String.valueOf(com.jo0sef.netscope.MainActivity.this.devices.size()));
            if (com.jo0sef.netscope.MainActivity.this.bonjour != null) {
                com.jo0sef.netscope.MainActivity.this.bonjour.stop();
                com.jo0sef.netscope.MainActivity.this.bonjour = null;
            }
            com.jo0sef.netscope.MainActivity.this.scanning = false;
            com.jo0sef.netscope.MainActivity.this.scanBtn.setText(com.jo0sef.netscope.I18n.t("Scan again"));
            com.jo0sef.netscope.MainActivity.this.scanBtn.setAlpha(1.0f);
            com.jo0sef.netscope.MainActivity.this.prog.setVisibility(4);
            com.jo0sef.netscope.MainActivity.this.rebuildList();
            try {
                com.jo0sef.netscope.MainActivity.this.devList.performHapticFeedback(16);
            } catch (java.lang.Throwable unused) {
            }
        }
    }

    void rebuildList() {
        android.widget.LinearLayout linearLayout = this.devList;
        if (linearLayout == null) {
            return;
        }
        linearLayout.removeAllViews();
        java.util.Iterator<com.jo0sef.netscope.Net.Dev> it = this.devices.iterator();
        while (it.hasNext()) {
            com.jo0sef.netscope.Net.Dev next = it.next();
            if (this.filter.sel != 1 || next.isNew) {
                if (this.filter.sel != 2 || next.ping > 100.0d) {
                    this.devList.addView(deviceRow(next), com.jo0sef.netscope.UI.lp(-1, -2, 0, 5, 0, 5));
                }
            }
        }
    }

    android.view.View deviceRow(final com.jo0sef.netscope.Net.Dev dev) {
        java.lang.String str;
        java.lang.String str2;
        android.widget.LinearLayout card = com.jo0sef.netscope.UI.card(this);
        card.setOrientation(0);
        card.setGravity(16);
        card.addView(com.jo0sef.netscope.UI.text(this, dev.icon().length() == 0 ? "📱" : dev.icon(), 26.0f, false, com.jo0sef.netscope.UI.accent), com.jo0sef.netscope.UI.lp(com.jo0sef.netscope.UI.dp(36.0f) / 1, -2, 0, 0, 12, 0));
        android.widget.LinearLayout col = col();
        col.addView(com.jo0sef.netscope.UI.text(this, dev.title(this), 17.0f, true, com.jo0sef.netscope.UI.fg()));
        java.lang.String str3 = dev.ipStr() + "  ·  " + com.jo0sef.netscope.I18n.t(dev.kind());
        if (dev.vendor != null && !dev.randomMac() && !dev.title(this).equals(dev.vendor)) {
            str3 = str3 + "  ·  " + dev.vendor;
        }
        col.addView(com.jo0sef.netscope.UI.text(this, str3, 13.0f, false, com.jo0sef.netscope.UI.fg2()));
        card.addView(col, new android.widget.LinearLayout.LayoutParams(0, -2, 1.0f));
        android.widget.LinearLayout col2 = col();
        col2.setGravity(8388613);
        if (dev.ping >= 0.0d) {
            str = java.lang.Math.round(dev.ping) + " ms";
        } else {
            str = "";
        }
        col2.addView(com.jo0sef.netscope.UI.text(this, str, 13.0f, false, com.jo0sef.netscope.UI.fg2()));
        int i = com.jo0sef.netscope.UI.accent;
        if (dev.me) {
            str2 = "YOU";
        } else if (dev.kind().equals("Router")) {
            str2 = "ROUTER";
            i = -24822;
        } else if (dev.isNew) {
            str2 = "NEW";
            i = -13577896;
        } else {
            str2 = null;
        }
        if (str2 != null) {
            android.widget.TextView text = com.jo0sef.netscope.UI.text(this, str2, 10.0f, true, -1);
            text.setBackground(com.jo0sef.netscope.UI.round(i, 0, 8.0f));
            text.setPadding(com.jo0sef.netscope.UI.dp(8.0f), com.jo0sef.netscope.UI.dp(2.0f), com.jo0sef.netscope.UI.dp(8.0f), com.jo0sef.netscope.UI.dp(2.0f));
            col2.addView(text, com.jo0sef.netscope.UI.lp(-2, -2, 0, 4, 0, 0));
        }
        card.addView(col2);
        card.setOnClickListener(new android.view.View.OnClickListener() { // from class: com.jo0sef.netscope.MainActivity$$ExternalSyntheticLambda11
            @Override // android.view.View.OnClickListener
            public final void onClick(android.view.View view) {
                com.jo0sef.netscope.MainActivity.this.m156lambda$deviceRow$4$comjo0sefnetscopeMainActivity(dev, view);
            }
        });
        return card;
    }

    /* JADX INFO: Access modifiers changed from: package-private */
    /* renamed from: lambda$deviceRow$4$com-jo0sef-netscope-MainActivity  reason: not valid java name */
    public /* synthetic */ void m156lambda$deviceRow$4$comjo0sefnetscopeMainActivity(com.jo0sef.netscope.Net.Dev dev, android.view.View view) {
        openDevice(dev);
    }

    void openDevice(final com.jo0sef.netscope.Net.Dev dev) {
        android.widget.LinearLayout col = col();
        android.widget.TextView text = com.jo0sef.netscope.UI.text(this, "‹ " + com.jo0sef.netscope.I18n.t("Back"), 17.0f, true, com.jo0sef.netscope.UI.accent);
        text.setPadding(com.jo0sef.netscope.UI.dp(4.0f), com.jo0sef.netscope.UI.dp(8.0f), com.jo0sef.netscope.UI.dp(8.0f), com.jo0sef.netscope.UI.dp(8.0f));
        text.setOnClickListener(new android.view.View.OnClickListener() { // from class: com.jo0sef.netscope.MainActivity$$ExternalSyntheticLambda15
            @Override // android.view.View.OnClickListener
            public final void onClick(android.view.View view) {
                com.jo0sef.netscope.MainActivity.this.m162lambda$openDevice$5$comjo0sefnetscopeMainActivity(view);
            }
        });
        col.addView(text);
        col.addView(title(dev.title(this)));
        android.widget.LinearLayout card = com.jo0sef.netscope.UI.card(this);
        card.addView(com.jo0sef.netscope.UI.text(this, dev.icon() + "  " + com.jo0sef.netscope.I18n.t(dev.kind()), 20.0f, true, com.jo0sef.netscope.UI.fg()));
        card.addView(com.jo0sef.netscope.UI.text(this, dev.ipStr(), 15.0f, false, com.jo0sef.netscope.UI.fg2()));
        if (dev.mac != null) {
            card.addView(com.jo0sef.netscope.UI.text(this, com.jo0sef.netscope.I18n.t("MAC: ") + dev.mac, 14.0f, false, com.jo0sef.netscope.UI.fg()), com.jo0sef.netscope.UI.lp(-2, -2, 0, 8, 0, 0));
            if (dev.randomMac()) {
                card.addView(com.jo0sef.netscope.UI.text(this, "Private (random) MAC", 13.0f, false, com.jo0sef.netscope.UI.fg2()));
            } else if (dev.vendor != null) {
                card.addView(com.jo0sef.netscope.UI.text(this, com.jo0sef.netscope.I18n.t("Vendor: ") + dev.vendor, 14.0f, false, com.jo0sef.netscope.UI.fg()));
            }
        } else if (!dev.me) {
            card.addView(com.jo0sef.netscope.UI.text(this, "MAC not available on this Android version", 12.0f, false, com.jo0sef.netscope.UI.fg3()), com.jo0sef.netscope.UI.lp(-2, -2, 0, 8, 0, 0));
        }
        java.lang.StringBuilder sb = new java.lang.StringBuilder();
        for (java.lang.Integer num : dev.ports) {
            int intValue = num.intValue();
            if (sb.length() > 0) {
                sb.append(", ");
            }
            sb.append(intValue);
            sb.append(" (");
            sb.append(com.jo0sef.netscope.Net.PORT_NAMES.containsKey(java.lang.Integer.valueOf(intValue)) ? com.jo0sef.netscope.Net.PORT_NAMES.get(java.lang.Integer.valueOf(intValue)) : "?");
            sb.append(")");
        }
        card.addView(com.jo0sef.netscope.UI.text(this, sb.length() > 0 ? com.jo0sef.netscope.I18n.t("Open ports: ") + ((java.lang.Object) sb) : com.jo0sef.netscope.I18n.t("No open ports found in quick scan"), 13.0f, false, com.jo0sef.netscope.UI.fg2()), com.jo0sef.netscope.UI.lp(-2, -2, 0, 8, 0, 0));
        col.addView(card);
        final android.widget.TextView text2 = com.jo0sef.netscope.UI.text(this, com.jo0sef.netscope.I18n.t("Tap Ping or Port scan."), 13.0f, false, com.jo0sef.netscope.UI.fg());
        text2.setTypeface(android.graphics.Typeface.MONOSPACE);
        text2.setLayoutDirection(0);
        text2.setTextAlignment(5);
        android.widget.LinearLayout linearLayout = new android.widget.LinearLayout(this);
        android.widget.LinearLayout linearLayout2 = new android.widget.LinearLayout(this);
        android.widget.TextView button = com.jo0sef.netscope.UI.button(this, "Ping", new android.view.View.OnClickListener() { // from class: com.jo0sef.netscope.MainActivity$$ExternalSyntheticLambda16
            @Override // android.view.View.OnClickListener
            public final void onClick(android.view.View view) {
                com.jo0sef.netscope.MainActivity.this.m163lambda$openDevice$6$comjo0sefnetscopeMainActivity(text2, dev, view);
            }
        });
        android.widget.TextView button2 = com.jo0sef.netscope.UI.button(this, "Port scan", new android.view.View.OnClickListener() { // from class: com.jo0sef.netscope.MainActivity$$ExternalSyntheticLambda17
            @Override // android.view.View.OnClickListener
            public final void onClick(android.view.View view) {
                com.jo0sef.netscope.MainActivity.this.m165lambda$openDevice$9$comjo0sefnetscopeMainActivity(text2, dev, view);
            }
        });
        android.widget.TextView button3 = com.jo0sef.netscope.UI.button(this, "Rename", new android.view.View.OnClickListener() { // from class: com.jo0sef.netscope.MainActivity$$ExternalSyntheticLambda18
            @Override // android.view.View.OnClickListener
            public final void onClick(android.view.View view) {
                com.jo0sef.netscope.MainActivity.this.m160lambda$openDevice$10$comjo0sefnetscopeMainActivity(dev, view);
            }
        });
        android.widget.TextView button4 = com.jo0sef.netscope.UI.button(this, "Copy IP", new android.view.View.OnClickListener() { // from class: com.jo0sef.netscope.MainActivity$$ExternalSyntheticLambda19
            @Override // android.view.View.OnClickListener
            public final void onClick(android.view.View view) {
                com.jo0sef.netscope.MainActivity.this.m161lambda$openDevice$11$comjo0sefnetscopeMainActivity(dev, view);
            }
        });
        linearLayout.addView(button, com.jo0sef.netscope.UI.lp(0, com.jo0sef.netscope.UI.dp(46.0f), 0, 0, 5, 0));
        ((android.widget.LinearLayout.LayoutParams) button.getLayoutParams()).weight = 1.0f;
        linearLayout.addView(button2, com.jo0sef.netscope.UI.lp(0, com.jo0sef.netscope.UI.dp(46.0f), 5, 0, 0, 0));
        ((android.widget.LinearLayout.LayoutParams) button2.getLayoutParams()).weight = 1.0f;
        linearLayout2.addView(button3, com.jo0sef.netscope.UI.lp(0, com.jo0sef.netscope.UI.dp(46.0f), 0, 0, 5, 0));
        ((android.widget.LinearLayout.LayoutParams) button3.getLayoutParams()).weight = 1.0f;
        linearLayout2.addView(button4, com.jo0sef.netscope.UI.lp(0, com.jo0sef.netscope.UI.dp(46.0f), 5, 0, 0, 0));
        ((android.widget.LinearLayout.LayoutParams) button4.getLayoutParams()).weight = 1.0f;
        col.addView(linearLayout, com.jo0sef.netscope.UI.lp(-1, -2, 0, 12, 0, 0));
        col.addView(linearLayout2, com.jo0sef.netscope.UI.lp(-1, -2, 0, 10, 0, 0));
        android.widget.LinearLayout card2 = com.jo0sef.netscope.UI.card(this);
        card2.addView(text2);
        col.addView(card2, com.jo0sef.netscope.UI.lp(-1, -2, 0, 12, 0, 0));
        pushPage(scroll(col));
    }

    /* JADX INFO: Access modifiers changed from: package-private */
    /* renamed from: lambda$openDevice$5$com-jo0sef-netscope-MainActivity  reason: not valid java name */
    public /* synthetic */ void m162lambda$openDevice$5$comjo0sefnetscopeMainActivity(android.view.View view) {
        popPage();
    }

    /* JADX INFO: Access modifiers changed from: package-private */
    /* renamed from: lambda$openDevice$6$com-jo0sef-netscope-MainActivity  reason: not valid java name */
    public /* synthetic */ void m163lambda$openDevice$6$comjo0sefnetscopeMainActivity(android.widget.TextView textView, com.jo0sef.netscope.Net.Dev dev, android.view.View view) {
        textView.setText("PING " + dev.ipStr() + "\n");
        streamPing(dev.ipStr(), 8, textView);
    }

    /* JADX INFO: Access modifiers changed from: package-private */
    /* renamed from: lambda$openDevice$9$com-jo0sef-netscope-MainActivity  reason: not valid java name */
    public /* synthetic */ void m165lambda$openDevice$9$comjo0sefnetscopeMainActivity(final android.widget.TextView textView, final com.jo0sef.netscope.Net.Dev dev, android.view.View view) {
        textView.setText(com.jo0sef.netscope.I18n.t("Scanning common ports…") + "\n");
        new java.lang.Thread(new java.lang.Runnable() { // from class: com.jo0sef.netscope.MainActivity$$ExternalSyntheticLambda0
            @Override // java.lang.Runnable
            public final void run() {
                com.jo0sef.netscope.MainActivity.this.m164lambda$openDevice$8$comjo0sefnetscopeMainActivity(dev, textView);
            }
        }).start();
    }

    /* JADX INFO: Access modifiers changed from: package-private */
    /* renamed from: lambda$openDevice$8$com-jo0sef-netscope-MainActivity  reason: not valid java name */
    public /* synthetic */ void m164lambda$openDevice$8$comjo0sefnetscopeMainActivity(final com.jo0sef.netscope.Net.Dev dev, final android.widget.TextView textView) {
        final java.util.List<java.lang.Integer> portScan = com.jo0sef.netscope.Net.portScan(dev.ip, com.jo0sef.netscope.Net.PORT_NAMES.keySet(), 1500);
        this.main.post(new java.lang.Runnable() { // from class: com.jo0sef.netscope.MainActivity$$ExternalSyntheticLambda27
            @Override // java.lang.Runnable
            public final void run() {
                com.jo0sef.netscope.MainActivity.lambda$openDevice$7(portScan, textView, dev);
            }
        });
    }

    /* JADX INFO: Access modifiers changed from: package-private */
    public static /* synthetic */ void lambda$openDevice$7(java.util.List list, android.widget.TextView textView, com.jo0sef.netscope.Net.Dev dev) {
        java.lang.StringBuilder sb = new java.lang.StringBuilder();
        java.util.Iterator it = list.iterator();
        while (it.hasNext()) {
            int intValue = ((java.lang.Integer) it.next()).intValue();
            sb.append(java.lang.String.format(java.util.Locale.US, "%-6d open   %s\n", java.lang.Integer.valueOf(intValue), com.jo0sef.netscope.Net.PORT_NAMES.get(java.lang.Integer.valueOf(intValue))));
        }
        textView.setText(list.isEmpty() ? com.jo0sef.netscope.I18n.t("No open ports found.") : sb.toString());
        dev.ports = list;
    }

    /* JADX INFO: Access modifiers changed from: package-private */
    /* renamed from: lambda$openDevice$10$com-jo0sef-netscope-MainActivity  reason: not valid java name */
    public /* synthetic */ void m160lambda$openDevice$10$comjo0sefnetscopeMainActivity(com.jo0sef.netscope.Net.Dev dev, android.view.View view) {
        rename(dev);
    }

    /* JADX INFO: Access modifiers changed from: package-private */
    /* renamed from: lambda$openDevice$11$com-jo0sef-netscope-MainActivity  reason: not valid java name */
    public /* synthetic */ void m161lambda$openDevice$11$comjo0sefnetscopeMainActivity(com.jo0sef.netscope.Net.Dev dev, android.view.View view) {
        copy(dev.ipStr());
        toast("IP copied.");
    }

    void rename(final com.jo0sef.netscope.Net.Dev dev) {
        final android.widget.EditText editText = new android.widget.EditText(this);
        android.content.SharedPreferences sharedPreferences = this.prefs;
        editText.setText(sharedPreferences.getString("nick_" + dev.ipStr(), ""));
        editText.setHint(dev.title(this));
        new android.app.AlertDialog.Builder(this).setTitle(com.jo0sef.netscope.I18n.t("Rename device")).setView(editText).setNegativeButton(com.jo0sef.netscope.I18n.t("Cancel"), (android.content.DialogInterface.OnClickListener) null).setPositiveButton(com.jo0sef.netscope.I18n.t("Save"), new android.content.DialogInterface.OnClickListener() { // from class: com.jo0sef.netscope.MainActivity$$ExternalSyntheticLambda21
            @Override // android.content.DialogInterface.OnClickListener
            public final void onClick(android.content.DialogInterface dialogInterface, int i) {
                com.jo0sef.netscope.MainActivity.this.m167lambda$rename$12$comjo0sefnetscopeMainActivity(editText, dev, dialogInterface, i);
            }
        }).show();
    }

    /* JADX INFO: Access modifiers changed from: package-private */
    /* renamed from: lambda$rename$12$com-jo0sef-netscope-MainActivity  reason: not valid java name */
    public /* synthetic */ void m167lambda$rename$12$comjo0sefnetscopeMainActivity(android.widget.EditText editText, com.jo0sef.netscope.Net.Dev dev, android.content.DialogInterface dialogInterface, int i) {
        java.lang.String trim = editText.getText().toString().trim();
        android.content.SharedPreferences.Editor edit = this.prefs.edit();
        if (trim.length() > 0) {
            edit.putString("nick_" + dev.ipStr(), trim);
        } else {
            edit.remove("nick_" + dev.ipStr());
        }
        edit.apply();
        rebuildList();
    }

    void streamPing(final java.lang.String str, final int i, final android.widget.TextView textView) {
        new java.lang.Thread(new java.lang.Runnable() { // from class: com.jo0sef.netscope.MainActivity$$ExternalSyntheticLambda1
            @Override // java.lang.Runnable
            public final void run() {
                com.jo0sef.netscope.MainActivity.this.m175lambda$streamPing$15$comjo0sefnetscopeMainActivity(i, str, textView);
            }
        }).start();
    }

    /* JADX INFO: Access modifiers changed from: package-private */
    /* renamed from: lambda$streamPing$15$com-jo0sef-netscope-MainActivity  reason: not valid java name */
    public /* synthetic */ void m175lambda$streamPing$15$comjo0sefnetscopeMainActivity(int i, java.lang.String str, final android.widget.TextView textView) {
        try {
            java.lang.Process start = new java.lang.ProcessBuilder("ping", "-c", java.lang.String.valueOf(i), "-W", "2", str).redirectErrorStream(true).start();
            java.io.BufferedReader bufferedReader = new java.io.BufferedReader(new java.io.InputStreamReader(start.getInputStream()));
            while (true) {
                final java.lang.String readLine = bufferedReader.readLine();
                if (readLine == null) {
                    start.waitFor();
                    return;
                }
                this.main.post(new java.lang.Runnable() { // from class: com.jo0sef.netscope.MainActivity$$ExternalSyntheticLambda2
                    @Override // java.lang.Runnable
                    public final void run() {
                        textView.append(readLine + "\n");
                    }
                });
            }
        } catch (java.lang.Exception e) {
            this.main.post(new java.lang.Runnable() { // from class: com.jo0sef.netscope.MainActivity$$ExternalSyntheticLambda3
                @Override // java.lang.Runnable
                public final void run() {
                    android.widget.TextView textView2 = textView;
                    java.lang.Exception exc = e;
                    textView2.append(java.lang.String.valueOf(exc.getMessage()) + "\n");
                }
            });
        }
    }

    android.view.View speedPage() {
        android.widget.FrameLayout frameLayout = new android.widget.FrameLayout(this);
        android.widget.LinearLayout col = col();
        col.addView(title("Speed Test"));
        android.widget.LinearLayout card = com.jo0sef.netscope.UI.card(this);
        com.jo0sef.netscope.UI.Gauge gauge = new com.jo0sef.netscope.UI.Gauge(this);
        this.gauge = gauge;
        gauge.set(0.0d, "Ready");
        card.addView(this.gauge, new android.widget.LinearLayout.LayoutParams(-1, com.jo0sef.netscope.UI.dp(250.0f)));
        col.addView(card);
        android.widget.TextView button = com.jo0sef.netscope.UI.button(this, "Start test", new android.view.View.OnClickListener() { // from class: com.jo0sef.netscope.MainActivity$$ExternalSyntheticLambda28
            @Override // android.view.View.OnClickListener
            public final void onClick(android.view.View view) {
                com.jo0sef.netscope.MainActivity.this.m173lambda$speedPage$16$comjo0sefnetscopeMainActivity(view);
            }
        });
        this.speedBtn = button;
        col.addView(button, com.jo0sef.netscope.UI.lp(-1, com.jo0sef.netscope.UI.dp(50.0f), 0, 14, 0, 0));
        this.sPing = stat();
        this.sJit = stat();
        this.sDl = stat();
        this.sUl = stat();
        col.addView(statRow("PING (ms)", this.sPing, "JITTER (ms)", this.sJit), com.jo0sef.netscope.UI.lp(-1, -2, 0, 14, 0, 0));
        col.addView(statRow("DOWNLOAD (Mbps)", this.sDl, "UPLOAD (Mbps)", this.sUl), com.jo0sef.netscope.UI.lp(-1, -2, 0, 12, 0, 0));
        android.widget.LinearLayout card2 = com.jo0sef.netscope.UI.card(this);
        card2.addView(com.jo0sef.netscope.UI.text(this, "History", 16.0f, true, com.jo0sef.netscope.UI.fg()));
        android.widget.TextView text = com.jo0sef.netscope.UI.text(this, "", 13.0f, false, com.jo0sef.netscope.UI.fg2());
        this.hist = text;
        card2.addView(text, com.jo0sef.netscope.UI.lp(-1, -2, 0, 8, 0, 0));
        col.addView(card2, com.jo0sef.netscope.UI.lp(-1, -2, 0, 12, 0, 0));
        showHistory();
        frameLayout.addView(scroll(col));
        android.widget.TextView text2 = com.jo0sef.netscope.UI.text(this, "⇪", 22.0f, true, com.jo0sef.netscope.UI.accent);
        text2.setPadding(com.jo0sef.netscope.UI.dp(14.0f), com.jo0sef.netscope.UI.dp(10.0f), com.jo0sef.netscope.UI.dp(14.0f), com.jo0sef.netscope.UI.dp(10.0f));
        text2.setOnClickListener(new android.view.View.OnClickListener() { // from class: com.jo0sef.netscope.MainActivity$$ExternalSyntheticLambda29
            @Override // android.view.View.OnClickListener
            public final void onClick(android.view.View view) {
                com.jo0sef.netscope.MainActivity.this.m174lambda$speedPage$17$comjo0sefnetscopeMainActivity(view);
            }
        });
        android.widget.FrameLayout.LayoutParams layoutParams = new android.widget.FrameLayout.LayoutParams(-2, -2, 8388661);
        layoutParams.topMargin = com.jo0sef.netscope.UI.dp(10.0f);
        layoutParams.setMarginEnd(com.jo0sef.netscope.UI.dp(8.0f));
        frameLayout.addView(text2, layoutParams);
        return frameLayout;
    }

    /* JADX INFO: Access modifiers changed from: package-private */
    /* renamed from: lambda$speedPage$16$com-jo0sef-netscope-MainActivity  reason: not valid java name */
    public /* synthetic */ void m173lambda$speedPage$16$comjo0sefnetscopeMainActivity(android.view.View view) {
        startSpeed();
    }

    /* JADX INFO: Access modifiers changed from: package-private */
    /* renamed from: lambda$speedPage$17$com-jo0sef-netscope-MainActivity  reason: not valid java name */
    public /* synthetic */ void m174lambda$speedPage$17$comjo0sefnetscopeMainActivity(android.view.View view) {
        shareResult();
    }

    android.widget.TextView stat() {
        return com.jo0sef.netscope.UI.text(this, "—", 22.0f, true, com.jo0sef.netscope.UI.fg());
    }

    android.view.View statRow(java.lang.String str, android.widget.TextView textView, java.lang.String str2, android.widget.TextView textView2) {
        android.widget.LinearLayout linearLayout = new android.widget.LinearLayout(this);
        int i = 0;
        while (i < 2) {
            android.widget.LinearLayout card = com.jo0sef.netscope.UI.card(this);
            card.addView(com.jo0sef.netscope.UI.text(this, i == 0 ? str : str2, 12.0f, true, com.jo0sef.netscope.UI.fg2()));
            card.addView(i == 0 ? textView : textView2);
            linearLayout.addView(card, com.jo0sef.netscope.UI.lp(0, -2, i == 0 ? 0 : 6, 0, i == 0 ? 6 : 0, 0));
            ((android.widget.LinearLayout.LayoutParams) card.getLayoutParams()).weight = 1.0f;
            i++;
        }
        return linearLayout;
    }

    void startSpeed() {
        com.jo0sef.netscope.Speed speed = this.speed;
        if (speed == null || !speed.running) {
            this.sPing.setText("—");
            this.sJit.setText("—");
            this.sDl.setText("—");
            this.sUl.setText("—");
            this.gauge.set(0.0d, "Ready");
            this.speedBtn.setText(com.jo0sef.netscope.I18n.t("Testing…"));
            this.speedBtn.setAlpha(0.5f);
            getWindow().addFlags(128);
            final java.lang.String[] strArr = {"Ping"};
            com.jo0sef.netscope.Speed speed2 = new com.jo0sef.netscope.Speed(new com.jo0sef.netscope.Speed.CB() { // from class: com.jo0sef.netscope.MainActivity.2
                @Override // com.jo0sef.netscope.Speed.CB
                public void phase(java.lang.String str) {
                    strArr[0] = str;
                    com.jo0sef.netscope.MainActivity.this.gauge.set(0.0d, str.equals("Ping") ? "Measuring latency…" : str.equals("Download") ? "Download  Mbps" : "Upload  Mbps");
                    if (str.equals("Download") && com.jo0sef.netscope.MainActivity.this.speed.res.ping >= 0.0d) {
                        com.jo0sef.netscope.MainActivity.this.sPing.setText(java.lang.String.valueOf(java.lang.Math.round(com.jo0sef.netscope.MainActivity.this.speed.res.ping)));
                        com.jo0sef.netscope.MainActivity.this.sJit.setText(java.lang.String.format(java.util.Locale.US, "%.1f", java.lang.Double.valueOf(com.jo0sef.netscope.MainActivity.this.speed.res.jitter)));
                    }
                    if (!str.equals("Upload") || com.jo0sef.netscope.MainActivity.this.speed.res.down <= 0.0d) {
                        return;
                    }
                    com.jo0sef.netscope.MainActivity.this.sDl.setText(java.lang.String.format(java.util.Locale.US, "%.1f", java.lang.Double.valueOf(com.jo0sef.netscope.MainActivity.this.speed.res.down)));
                }

                @Override // com.jo0sef.netscope.Speed.CB
                public void live(double d) {
                    if (strArr[0].equals("Ping")) {
                        return;
                    }
                    com.jo0sef.netscope.MainActivity.this.gauge.set(d, strArr[0].equals("Download") ? "Download  Mbps" : "Upload  Mbps");
                }

                @Override // com.jo0sef.netscope.Speed.CB
                public void done(com.jo0sef.netscope.Speed.Result result) {
                    java.lang.String str;
                    com.jo0sef.netscope.MainActivity.this.getWindow().clearFlags(128);
                    if (result.ping >= 0.0d) {
                        com.jo0sef.netscope.MainActivity.this.sPing.setText(java.lang.String.valueOf(java.lang.Math.round(result.ping)));
                        com.jo0sef.netscope.MainActivity.this.sJit.setText(java.lang.String.format(java.util.Locale.US, "%.1f", java.lang.Double.valueOf(result.jitter)));
                    }
                    com.jo0sef.netscope.MainActivity.this.sDl.setText(result.down > 0.0d ? java.lang.String.format(java.util.Locale.US, "%.1f", java.lang.Double.valueOf(result.down)) : "—");
                    com.jo0sef.netscope.MainActivity.this.sUl.setText(result.up > 0.0d ? java.lang.String.format(java.util.Locale.US, "%.1f", java.lang.Double.valueOf(result.up)) : "—");
                    com.jo0sef.netscope.UI.Gauge gauge = com.jo0sef.netscope.MainActivity.this.gauge;
                    double d = result.down;
                    if (result.err != null) {
                        str = com.jo0sef.netscope.MainActivity.this.tr(result.err);
                    } else if (result.server != null) {
                        str = com.jo0sef.netscope.I18n.t("Done") + " · " + result.server;
                    } else {
                        str = "Done";
                    }
                    gauge.set(d, str);
                    com.jo0sef.netscope.MainActivity.this.speedBtn.setText(com.jo0sef.netscope.I18n.t("Test again"));
                    com.jo0sef.netscope.MainActivity.this.speedBtn.setAlpha(1.0f);
                    try {
                        org.json.JSONArray jSONArray = new org.json.JSONArray(com.jo0sef.netscope.MainActivity.this.prefs.getString("speedHistory", "[]"));
                        org.json.JSONObject jSONObject = new org.json.JSONObject();
                        jSONObject.put("ts", result.ts);
                        jSONObject.put("down", result.down);
                        jSONObject.put("up", result.up);
                        jSONObject.put("ping", result.ping);
                        jSONObject.put("jitter", result.jitter);
                        org.json.JSONArray jSONArray2 = new org.json.JSONArray();
                        jSONArray2.put(jSONObject);
                        for (int i = 0; i < java.lang.Math.min(7, jSONArray.length()); i++) {
                            jSONArray2.put(jSONArray.get(i));
                        }
                        com.jo0sef.netscope.MainActivity.this.prefs.edit().putString("speedHistory", jSONArray2.toString()).apply();
                    } catch (java.lang.Exception unused) {
                    }
                    com.jo0sef.netscope.MainActivity.this.showHistory();
                }
            });
            this.speed = speed2;
            speed2.start();
        }
    }

    java.lang.String tr(java.lang.String str) {
        if (com.jo0sef.netscope.I18n.ar) {
            java.lang.String[] strArr = {"Download failed: ", "Upload failed: ", "no server reachable"};
            for (int i = 0; i < 3; i++) {
                java.lang.String str2 = strArr[i];
                str = str.replace(str2, com.jo0sef.netscope.I18n.t(str2));
            }
            return str;
        }
        return str;
    }

    void showHistory() {
        try {
            org.json.JSONArray jSONArray = new org.json.JSONArray(this.prefs.getString("speedHistory", "[]"));
            if (jSONArray.length() == 0) {
                this.hist.setText(com.jo0sef.netscope.I18n.t("No tests yet."));
                return;
            }
            java.text.SimpleDateFormat simpleDateFormat = new java.text.SimpleDateFormat("d MMM HH:mm", java.util.Locale.US);
            java.lang.StringBuilder sb = new java.lang.StringBuilder();
            for (int i = 0; i < jSONArray.length(); i++) {
                org.json.JSONObject jSONObject = jSONArray.getJSONObject(i);
                sb.append(java.lang.String.format(java.util.Locale.US, "%s   ↓ %.1f   ↑ %.1f   %.0f ms\n", simpleDateFormat.format(new java.util.Date(jSONObject.getLong("ts"))), java.lang.Double.valueOf(jSONObject.getDouble("down")), java.lang.Double.valueOf(jSONObject.getDouble("up")), java.lang.Double.valueOf(jSONObject.getDouble("ping"))));
            }
            this.hist.setText(sb.toString().trim());
            this.hist.setLayoutDirection(0);
        } catch (java.lang.Exception unused) {
            this.hist.setText(com.jo0sef.netscope.I18n.t("No tests yet."));
        }
    }

    void shareResult() {
        try {
            org.json.JSONArray jSONArray = new org.json.JSONArray(this.prefs.getString("speedHistory", "[]"));
            if (jSONArray.length() == 0) {
                return;
            }
            org.json.JSONObject jSONObject = jSONArray.getJSONObject(0);
            share(java.lang.String.format(java.util.Locale.US, "NetScope speed test\nDownload: %.1f Mbps\nUpload: %.1f Mbps\nPing: %.0f ms  Jitter: %.1f ms", java.lang.Double.valueOf(jSONObject.getDouble("down")), java.lang.Double.valueOf(jSONObject.getDouble("up")), java.lang.Double.valueOf(jSONObject.getDouble("ping")), java.lang.Double.valueOf(jSONObject.getDouble("jitter"))));
        } catch (java.lang.Exception unused) {
        }
    }

    android.view.View toolsPage() {
        android.widget.LinearLayout col = col();
        col.addView(title("Tools"));
        android.widget.LinearLayout card = com.jo0sef.netscope.UI.card(this);
        final android.widget.EditText editText = new android.widget.EditText(this);
        editText.setHint(com.jo0sef.netscope.I18n.t("Host or IP  (e.g. google.com)"));
        editText.setHintTextColor(com.jo0sef.netscope.UI.fg3());
        editText.setTextColor(com.jo0sef.netscope.UI.fg());
        editText.setSingleLine(true);
        editText.setInputType(17);
        editText.setLayoutDirection(0);
        editText.setBackground(null);
        card.addView(editText);
        col.addView(card);
        final android.widget.TextView text = com.jo0sef.netscope.UI.text(this, "Network tools. Enter a host, then pick a tool.", 13.0f, false, com.jo0sef.netscope.UI.fg());
        text.setTypeface(android.graphics.Typeface.MONOSPACE);
        text.setLayoutDirection(0);
        text.setTextAlignment(5);
        android.widget.LinearLayout linearLayout = new android.widget.LinearLayout(this);
        java.lang.String[] strArr = {"Ping", "DNS", "Ports", "Trace"};
        final int i = 0;
        while (i < 4) {
            android.widget.TextView button = com.jo0sef.netscope.UI.button(this, strArr[i], new android.view.View.OnClickListener() { // from class: com.jo0sef.netscope.MainActivity$$ExternalSyntheticLambda8
                @Override // android.view.View.OnClickListener
                public final void onClick(android.view.View view) {
                    com.jo0sef.netscope.MainActivity.this.m177lambda$toolsPage$18$comjo0sefnetscopeMainActivity(i, editText, text, view);
                }
            });
            linearLayout.addView(button, com.jo0sef.netscope.UI.lp(0, com.jo0sef.netscope.UI.dp(46.0f), i == 0 ? 0 : 4, 0, i == 3 ? 0 : 4, 0));
            ((android.widget.LinearLayout.LayoutParams) button.getLayoutParams()).weight = 1.0f;
            button.setTextSize(14.0f);
            i++;
        }
        col.addView(linearLayout, com.jo0sef.netscope.UI.lp(-1, -2, 0, 12, 0, 0));
        col.addView(com.jo0sef.netscope.UI.button(this, "My public IP", new android.view.View.OnClickListener() { // from class: com.jo0sef.netscope.MainActivity$$ExternalSyntheticLambda9
            @Override // android.view.View.OnClickListener
            public final void onClick(android.view.View view) {
                com.jo0sef.netscope.MainActivity.this.m178lambda$toolsPage$19$comjo0sefnetscopeMainActivity(text, view);
            }
        }), com.jo0sef.netscope.UI.lp(-1, com.jo0sef.netscope.UI.dp(46.0f), 0, 10, 0, 0));
        android.widget.LinearLayout card2 = com.jo0sef.netscope.UI.card(this);
        card2.addView(text);
        col.addView(card2, com.jo0sef.netscope.UI.lp(-1, -2, 0, 12, 0, 0));
        return scroll(col);
    }

    /* JADX INFO: Access modifiers changed from: package-private */
    /* renamed from: lambda$toolsPage$18$com-jo0sef-netscope-MainActivity  reason: not valid java name */
    public /* synthetic */ void m177lambda$toolsPage$18$comjo0sefnetscopeMainActivity(int i, android.widget.EditText editText, android.widget.TextView textView, android.view.View view) {
        tool(i, editText.getText().toString().trim(), textView);
    }

    /* JADX INFO: Access modifiers changed from: package-private */
    /* renamed from: lambda$toolsPage$19$com-jo0sef-netscope-MainActivity  reason: not valid java name */
    public /* synthetic */ void m178lambda$toolsPage$19$comjo0sefnetscopeMainActivity(android.widget.TextView textView, android.view.View view) {
        publicIp(textView);
    }

    void tool(final int i, final java.lang.String str, final android.widget.TextView textView) {
        if (str.isEmpty()) {
            textView.setText(com.jo0sef.netscope.I18n.t("Enter a host first."));
            return;
        }
        textView.setText("");
        new java.lang.Thread(new java.lang.Runnable() { // from class: com.jo0sef.netscope.MainActivity$$ExternalSyntheticLambda10
            @Override // java.lang.Runnable
            public final void run() {
                com.jo0sef.netscope.MainActivity.this.m176lambda$tool$20$comjo0sefnetscopeMainActivity(i, str, textView);
            }
        }).start();
    }

    /* JADX INFO: Access modifiers changed from: package-private */
    /* renamed from: lambda$tool$20$com-jo0sef-netscope-MainActivity  reason: not valid java name */
    public /* synthetic */ void m176lambda$tool$20$comjo0sefnetscopeMainActivity(int i, java.lang.String str, android.widget.TextView textView) {
        java.net.InetAddress inetAddress;
        char c;
        java.lang.String format;
        try {
            if (i == 0) {
                java.net.InetAddress byName = java.net.InetAddress.getByName(str);
                post(textView, "PING " + str + " (" + byName.getHostAddress() + ")\n");
                streamPingSync(byName.getHostAddress(), 6, textView);
                return;
            }
            char c2 = 2;
            if (i == 1) {
                long nanoTime = java.lang.System.nanoTime();
                java.net.InetAddress[] allByName = java.net.InetAddress.getAllByName(str);
                post(textView, java.lang.String.format(java.util.Locale.US, "DNS lookup %s  (%.0f ms)\n", str, java.lang.Double.valueOf((java.lang.System.nanoTime() - nanoTime) / 1000000.0d)));
                for (java.net.InetAddress inetAddress2 : allByName) {
                    java.lang.StringBuilder sb = new java.lang.StringBuilder();
                    sb.append("  ");
                    sb.append(inetAddress2 instanceof java.net.Inet4Address ? "A     " : "AAAA  ");
                    sb.append(inetAddress2.getHostAddress());
                    sb.append("\n");
                    post(textView, sb.toString());
                }
                return;
            }
            java.net.InetAddress[] allByName2 = java.net.InetAddress.getAllByName(str);
            int length = allByName2.length;
            int i2 = 0;
            while (true) {
                if (i2 >= length) {
                    inetAddress = null;
                    break;
                }
                inetAddress = allByName2[i2];
                if (inetAddress instanceof java.net.Inet4Address) {
                    break;
                }
                i2++;
            }
            if (inetAddress == null) {
                post(textView, com.jo0sef.netscope.I18n.t("Could not resolve host.") + "\n");
                return;
            }
            long ipLong = com.jo0sef.netscope.Net.ipLong(inetAddress.getHostAddress());
            if (i == 2) {
                post(textView, com.jo0sef.netscope.I18n.t("Scanning common ports…") + "\n");
                java.util.List<java.lang.Integer> portScan = com.jo0sef.netscope.Net.portScan(ipLong, com.jo0sef.netscope.Net.PORT_NAMES.keySet(), 2000);
                post(textView, str + " (" + inetAddress.getHostAddress() + ")\n");
                for (java.lang.Integer num : portScan) {
                    int intValue = num.intValue();
                    post(textView, java.lang.String.format(java.util.Locale.US, "%-6d open   %s\n", java.lang.Integer.valueOf(intValue), com.jo0sef.netscope.Net.PORT_NAMES.get(java.lang.Integer.valueOf(intValue))));
                }
                if (portScan.isEmpty()) {
                    post(textView, com.jo0sef.netscope.I18n.t("No open ports found.") + "\n");
                    return;
                }
                return;
            }
            post(textView, "Traceroute to " + str + " (" + inetAddress.getHostAddress() + "), max 20 hops\n");
            int i3 = 1;
            while (i3 <= 20) {
                java.lang.String[] strArr = new java.lang.String[8];
                strArr[0] = "ping";
                strArr[1] = "-c";
                strArr[c2] = "1";
                strArr[3] = "-t";
                strArr[4] = java.lang.String.valueOf(i3);
                strArr[5] = "-W";
                strArr[6] = "2";
                strArr[7] = inetAddress.getHostAddress();
                java.lang.Process start = new java.lang.ProcessBuilder(strArr).redirectErrorStream(true).start();
                java.io.BufferedReader bufferedReader = new java.io.BufferedReader(new java.io.InputStreamReader(start.getInputStream()));
                double d = -1.0d;
                boolean z = false;
                java.lang.String str2 = null;
                while (true) {
                    java.lang.String readLine = bufferedReader.readLine();
                    if (readLine == null) {
                        break;
                    }
                    java.util.regex.Matcher matcher = java.util.regex.Pattern.compile("(?:[Ff]rom|bytes from)\\s+([0-9.]+)").matcher(readLine);
                    if (matcher.find()) {
                        str2 = matcher.group(1);
                    }
                    if (readLine.contains("bytes from")) {
                        z = true;
                    }
                    int indexOf = readLine.indexOf("time=");
                    if (indexOf >= 0) {
                        try {
                            d = java.lang.Double.parseDouble(readLine.substring(indexOf + 5).trim().split(" ")[0]);
                        } catch (java.lang.Exception unused) {
                        }
                    }
                }
                start.waitFor();
                if (str2 != null) {
                    java.util.Locale locale = java.util.Locale.US;
                    java.lang.Object[] objArr = new java.lang.Object[3];
                    objArr[0] = java.lang.Integer.valueOf(i3);
                    objArr[1] = str2;
                    c = 2;
                    objArr[2] = d >= 0.0d ? java.lang.Math.round(d) + " ms" : "";
                    format = java.lang.String.format(locale, "%2d  %-16s %s\n", objArr);
                } else {
                    c = 2;
                    format = java.lang.String.format(java.util.Locale.US, "%2d  *\n", java.lang.Integer.valueOf(i3));
                }
                post(textView, format);
                if (z) {
                    break;
                }
                i3++;
                c2 = c;
            }
            post(textView, "\nDone.\n");
        } catch (java.net.UnknownHostException unused2) {
            post(textView, com.jo0sef.netscope.I18n.t("Could not resolve host.") + "\n");
        } catch (java.lang.Exception e) {
            post(textView, java.lang.String.valueOf(e.getMessage()) + "\n");
        }
    }

    void post(final android.widget.TextView textView, final java.lang.String str) {
        this.main.post(new java.lang.Runnable() { // from class: com.jo0sef.netscope.MainActivity$$ExternalSyntheticLambda20
            @Override // java.lang.Runnable
            public final void run() {
                textView.append(str);
            }
        });
    }

    void streamPingSync(java.lang.String str, int i, android.widget.TextView textView) throws java.lang.Exception {
        java.lang.Process start = new java.lang.ProcessBuilder("ping", "-c", java.lang.String.valueOf(i), "-W", "2", str).redirectErrorStream(true).start();
        java.io.BufferedReader bufferedReader = new java.io.BufferedReader(new java.io.InputStreamReader(start.getInputStream()));
        while (true) {
            java.lang.String readLine = bufferedReader.readLine();
            if (readLine == null) {
                start.waitFor();
                return;
            }
            post(textView, readLine + "\n");
        }
    }

    void publicIp(final android.widget.TextView textView) {
        textView.setText(com.jo0sef.netscope.I18n.t("Checking…") + "\n");
        new java.lang.Thread(new java.lang.Runnable() { // from class: com.jo0sef.netscope.MainActivity$$ExternalSyntheticLambda4
            @Override // java.lang.Runnable
            public final void run() {
                com.jo0sef.netscope.MainActivity.this.m166lambda$publicIp$24$comjo0sefnetscopeMainActivity(textView);
            }
        }).start();
    }

    /* JADX INFO: Access modifiers changed from: package-private */
    /* renamed from: lambda$publicIp$24$com-jo0sef-netscope-MainActivity  reason: not valid java name */
    public /* synthetic */ void m166lambda$publicIp$24$comjo0sefnetscopeMainActivity(final android.widget.TextView textView) {
        try {
            java.net.HttpURLConnection httpURLConnection = (java.net.HttpURLConnection) new java.net.URL("https://www.cloudflare.com/cdn-cgi/trace").openConnection();
            httpURLConnection.setConnectTimeout(5000);
            httpURLConnection.setReadTimeout(5000);
            java.io.BufferedReader bufferedReader = new java.io.BufferedReader(new java.io.InputStreamReader(httpURLConnection.getInputStream()));
            java.lang.StringBuilder sb = new java.lang.StringBuilder();
            while (true) {
                java.lang.String readLine = bufferedReader.readLine();
                if (readLine != null) {
                    if (readLine.startsWith("ip=")) {
                        sb.append("Public IP : ");
                        sb.append(readLine.substring(3));
                        sb.append("\n");
                    }
                    if (readLine.startsWith("loc=")) {
                        sb.append("Country   : ");
                        sb.append(readLine.substring(4));
                        sb.append("\n");
                    }
                    if (readLine.startsWith("colo=")) {
                        sb.append("Edge      : ");
                        sb.append(readLine.substring(5));
                        sb.append("\n");
                    }
                } else {
                    final java.lang.String sb2 = sb.toString();
                    this.main.post(new java.lang.Runnable() { // from class: com.jo0sef.netscope.MainActivity$$ExternalSyntheticLambda12
                        @Override // java.lang.Runnable
                        public final void run() {
                            textView.setText(sb2);
                        }
                    });
                    return;
                }
            }
        } catch (java.lang.Exception unused) {
            this.main.post(new java.lang.Runnable() { // from class: com.jo0sef.netscope.MainActivity$$ExternalSyntheticLambda13
                @Override // java.lang.Runnable
                public final void run() {
                    textView.setText(com.jo0sef.netscope.I18n.t("No internet connection.") + "\n");
                }
            });
        }
    }

    android.view.View settingsPage() {
        android.widget.LinearLayout col = col();
        col.addView(title("Settings"));
        android.widget.LinearLayout card = com.jo0sef.netscope.UI.card(this);
        card.addView(com.jo0sef.netscope.UI.text(this, "Appearance", 16.0f, true, com.jo0sef.netscope.UI.fg()));
        card.addView(new com.jo0sef.netscope.UI.Seg(this, new java.lang.String[]{"Automatic", "Light", "Black"}, this.prefs.getInt("appearance", 2), true, new com.jo0sef.netscope.UI.Seg.OnSel() { // from class: com.jo0sef.netscope.MainActivity$$ExternalSyntheticLambda22
            @Override // com.jo0sef.netscope.UI.Seg.OnSel
            public final void sel(int i) {
                com.jo0sef.netscope.MainActivity.this.m168lambda$settingsPage$25$comjo0sefnetscopeMainActivity(i);
            }
        }), com.jo0sef.netscope.UI.lp(-1, -2, 0, 10, 0, 0));
        card.addView(com.jo0sef.netscope.UI.text(this, "Color theme", 16.0f, true, com.jo0sef.netscope.UI.fg()), com.jo0sef.netscope.UI.lp(-2, -2, 0, 20, 0, 0));
        android.widget.LinearLayout linearLayout = new android.widget.LinearLayout(this);
        linearLayout.setGravity(16);
        int i = this.prefs.getInt("accent", 0);
        final int i2 = 0;
        while (i2 < com.jo0sef.netscope.UI.ACCENTS.length) {
            android.view.View view = new android.view.View(this);
            android.graphics.drawable.GradientDrawable round = com.jo0sef.netscope.UI.round(com.jo0sef.netscope.UI.ACCENTS[i2], i2 == i ? com.jo0sef.netscope.UI.fg() : 0, 16.0f);
            round.setShape(1);
            round.setStroke(i2 == i ? com.jo0sef.netscope.UI.dp(3.0f) : 0, com.jo0sef.netscope.UI.fg());
            view.setBackground(round);
            view.setOnClickListener(new android.view.View.OnClickListener() { // from class: com.jo0sef.netscope.MainActivity$$ExternalSyntheticLambda23
                @Override // android.view.View.OnClickListener
                public final void onClick(android.view.View view2) {
                    com.jo0sef.netscope.MainActivity.this.m169lambda$settingsPage$26$comjo0sefnetscopeMainActivity(i2, view2);
                }
            });
            linearLayout.addView(view, com.jo0sef.netscope.UI.lp(0, com.jo0sef.netscope.UI.dp(30.0f), 0, 0, 0, 0));
            android.widget.LinearLayout.LayoutParams layoutParams = (android.widget.LinearLayout.LayoutParams) view.getLayoutParams();
            layoutParams.weight = 1.0f;
            layoutParams.setMargins(com.jo0sef.netscope.UI.dp(3.0f), 0, com.jo0sef.netscope.UI.dp(3.0f), 0);
            i2++;
        }
        card.addView(linearLayout, com.jo0sef.netscope.UI.lp(-1, com.jo0sef.netscope.UI.dp(34.0f), 0, 10, 0, 0));
        card.addView(com.jo0sef.netscope.UI.text(this, "Language", 16.0f, true, com.jo0sef.netscope.UI.fg()), com.jo0sef.netscope.UI.lp(-2, -2, 0, 20, 0, 0));
        card.addView(new com.jo0sef.netscope.UI.Seg(this, new java.lang.String[]{"English", "العربية"}, com.jo0sef.netscope.I18n.ar ? 1 : 0, false, new com.jo0sef.netscope.UI.Seg.OnSel() { // from class: com.jo0sef.netscope.MainActivity$$ExternalSyntheticLambda24
            @Override // com.jo0sef.netscope.UI.Seg.OnSel
            public final void sel(int i3) {
                com.jo0sef.netscope.MainActivity.this.m170lambda$settingsPage$27$comjo0sefnetscopeMainActivity(i3);
            }
        }), com.jo0sef.netscope.UI.lp(-1, -2, 0, 10, 0, 0));
        col.addView(card, com.jo0sef.netscope.UI.lp(-1, -2, 0, 0, 0, 12));
        android.widget.LinearLayout card2 = com.jo0sef.netscope.UI.card(this);
        card2.addView(com.jo0sef.netscope.UI.text(this, "NetScope Android 1.3", 15.0f, true, com.jo0sef.netscope.UI.fg()));
        card2.addView(com.jo0sef.netscope.UI.text(this, "NetScope finds devices on your Wi-Fi using ping, TCP probes, ARP and Bonjour, and measures speed against public servers. Everything runs on your phone, nothing is uploaded.", 13.0f, false, com.jo0sef.netscope.UI.fg2()), com.jo0sef.netscope.UI.lp(-1, -2, 0, 6, 0, 0));
        col.addView(card2, com.jo0sef.netscope.UI.lp(-1, -2, 0, 0, 0, 12));
        android.widget.LinearLayout card3 = com.jo0sef.netscope.UI.card(this);
        card3.addView(com.jo0sef.netscope.UI.text(this, "Developer", 12.0f, false, com.jo0sef.netscope.UI.fg2()));
        card3.addView(com.jo0sef.netscope.UI.text(this, "Youssef elbaheriy", 20.0f, true, com.jo0sef.netscope.UI.fg()));
        android.widget.LinearLayout linearLayout2 = new android.widget.LinearLayout(this);
        java.lang.String[] strArr = {"Facebook", "Instagram", "WhatsApp"};
        final int i3 = 0;
        while (i3 < 3) {
            android.widget.TextView button = com.jo0sef.netscope.UI.button(this, strArr[i3], new android.view.View.OnClickListener() { // from class: com.jo0sef.netscope.MainActivity$$ExternalSyntheticLambda25
                @Override // android.view.View.OnClickListener
                public final void onClick(android.view.View view2) {
                    com.jo0sef.netscope.MainActivity.this.m171lambda$settingsPage$28$comjo0sefnetscopeMainActivity(i3, view2);
                }
            });
            button.setTextSize(14.0f);
            linearLayout2.addView(button, com.jo0sef.netscope.UI.lp(0, com.jo0sef.netscope.UI.dp(44.0f), i3 == 0 ? 0 : 4, 0, i3 == 2 ? 0 : 4, 0));
            ((android.widget.LinearLayout.LayoutParams) button.getLayoutParams()).weight = 1.0f;
            i3++;
        }
        card3.addView(linearLayout2, com.jo0sef.netscope.UI.lp(-1, -2, 0, 12, 0, 0));
        col.addView(card3, com.jo0sef.netscope.UI.lp(-1, -2, 0, 0, 0, 12));
        android.widget.TextView button2 = com.jo0sef.netscope.UI.button(this, "Clear history and names", new android.view.View.OnClickListener() { // from class: com.jo0sef.netscope.MainActivity$$ExternalSyntheticLambda26
            @Override // android.view.View.OnClickListener
            public final void onClick(android.view.View view2) {
                com.jo0sef.netscope.MainActivity.this.m172lambda$settingsPage$29$comjo0sefnetscopeMainActivity(view2);
            }
        });
        button2.setBackground(com.jo0sef.netscope.UI.round(-47814, 0, 16.0f));
        col.addView(button2, com.jo0sef.netscope.UI.lp(-1, com.jo0sef.netscope.UI.dp(48.0f), 0, 0, 0, 0));
        return scroll(col);
    }

    /* JADX INFO: Access modifiers changed from: package-private */
    /* renamed from: lambda$settingsPage$25$com-jo0sef-netscope-MainActivity  reason: not valid java name */
    public /* synthetic */ void m168lambda$settingsPage$25$comjo0sefnetscopeMainActivity(int i) {
        this.prefs.edit().putInt("appearance", i).apply();
        recreate();
    }

    /* JADX INFO: Access modifiers changed from: package-private */
    /* renamed from: lambda$settingsPage$26$com-jo0sef-netscope-MainActivity  reason: not valid java name */
    public /* synthetic */ void m169lambda$settingsPage$26$comjo0sefnetscopeMainActivity(int i, android.view.View view) {
        this.prefs.edit().putInt("accent", i).apply();
        recreate();
    }

    /* JADX INFO: Access modifiers changed from: package-private */
    /* renamed from: lambda$settingsPage$27$com-jo0sef-netscope-MainActivity  reason: not valid java name */
    public /* synthetic */ void m170lambda$settingsPage$27$comjo0sefnetscopeMainActivity(int i) {
        this.prefs.edit().putBoolean("arabic", i == 1).putInt("tab", 3).apply();
        recreate();
    }

    /* JADX INFO: Access modifiers changed from: package-private */
    /* renamed from: lambda$settingsPage$28$com-jo0sef-netscope-MainActivity  reason: not valid java name */
    public /* synthetic */ void m171lambda$settingsPage$28$comjo0sefnetscopeMainActivity(int i, android.view.View view) {
        if (i == 2) {
            copy("jo0seff");
            android.app.AlertDialog.Builder title = new android.app.AlertDialog.Builder(this).setTitle(com.jo0sef.netscope.I18n.t("Copied"));
            title.setMessage(com.jo0sef.netscope.I18n.t("WhatsApp username: ") + "jo0seff").setPositiveButton(com.jo0sef.netscope.I18n.t("OK"), (android.content.DialogInterface.OnClickListener) null).show();
            return;
        }
        try {
            startActivity(new android.content.Intent("android.intent.action.VIEW", android.net.Uri.parse(i == 0 ? "https://www.facebook.com/share/1BSuPxYGiZ/?mibextid=wwXIfr" : "https://www.instagram.com/jo0seff?dmpr=enE5d2hzdndibGth&utm_source=qr")));
        } catch (java.lang.Exception unused) {
        }
    }

    /* JADX INFO: Access modifiers changed from: package-private */
    /* renamed from: lambda$settingsPage$29$com-jo0sef-netscope-MainActivity  reason: not valid java name */
    public /* synthetic */ void m172lambda$settingsPage$29$comjo0sefnetscopeMainActivity(android.view.View view) {
        android.content.SharedPreferences.Editor edit = this.prefs.edit();
        java.util.Iterator it = new java.util.ArrayList(this.prefs.getAll().keySet()).iterator();
        while (it.hasNext()) {
            java.lang.String str = (java.lang.String) it.next();
            if (str.startsWith("nick_") || str.equals("knownIPs") || str.equals("speedHistory")) {
                edit.remove(str);
            }
        }
        edit.apply();
        showHistory();
        toast("Cleared");
    }
}
