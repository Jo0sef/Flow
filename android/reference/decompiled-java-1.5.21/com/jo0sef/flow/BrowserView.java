package com.jo0sef.flow;
/* JADX INFO: Access modifiers changed from: package-private */
/* loaded from: classes.dex */
public class BrowserView extends android.widget.FrameLayout {
    static final java.lang.String[] ENGINES = {"https://www.google.com/search?q=", "https://www.bing.com/search?q=", "https://duckduckgo.com/?q="};
    final com.jo0sef.flow.MainActivity a;
    android.widget.ImageView back;
    android.widget.EditText field;
    android.widget.ImageView fwd;
    android.widget.TextView toast;
    android.webkit.WebView web;

    /* JADX INFO: Access modifiers changed from: package-private */
    public BrowserView(com.jo0sef.flow.MainActivity mainActivity) {
        super(mainActivity);
        this.a = mainActivity;
        setBackgroundColor(com.jo0sef.flow.S.bg());
        setClickable(true);
        android.webkit.WebView webView = new android.webkit.WebView(mainActivity);
        this.web = webView;
        android.webkit.WebSettings settings = webView.getSettings();
        settings.setJavaScriptEnabled(true);
        settings.setDomStorageEnabled(true);
        settings.setSupportZoom(true);
        settings.setBuiltInZoomControls(true);
        settings.setDisplayZoomControls(false);
        this.web.setWebViewClient(new android.webkit.WebViewClient() { // from class: com.jo0sef.flow.BrowserView.1
            @Override // android.webkit.WebViewClient
            public boolean shouldOverrideUrlLoading(android.webkit.WebView webView2, android.webkit.WebResourceRequest webResourceRequest) {
                return !webResourceRequest.getUrl().toString().startsWith("http");
            }

            @Override // android.webkit.WebViewClient
            public void onPageStarted(android.webkit.WebView webView2, java.lang.String str, android.graphics.Bitmap bitmap) {
                com.jo0sef.flow.BrowserView.this.upd();
            }

            @Override // android.webkit.WebViewClient
            public void onPageFinished(android.webkit.WebView webView2, java.lang.String str) {
                com.jo0sef.flow.BrowserView.this.upd();
            }
        });
        this.web.setWebChromeClient(new android.webkit.WebChromeClient());
        this.web.setDownloadListener(new android.webkit.DownloadListener() { // from class: com.jo0sef.flow.BrowserView$$ExternalSyntheticLambda0
            @Override // android.webkit.DownloadListener
            public final void onDownloadStart(java.lang.String str, java.lang.String str2, java.lang.String str3, java.lang.String str4, long j) {
                com.jo0sef.flow.BrowserView.this.m6lambda$new$0$comjo0sefflowBrowserView(str, str2, str3, str4, j);
            }
        });
        addView(this.web, new android.widget.FrameLayout.LayoutParams(-1, -1));
        android.widget.LinearLayout linearLayout = new android.widget.LinearLayout(mainActivity);
        linearLayout.setGravity(16);
        linearLayout.setPaddingRelative(com.jo0sef.flow.Ui.dp(6.0f), 0, com.jo0sef.flow.Ui.dp(6.0f), 0);
        com.jo0sef.flow.Ui.glass(linearLayout, 22.0f);
        linearLayout.addView(com.jo0sef.flow.Ui.iconBtn(mainActivity, com.jo0sef.flow.R.drawable.ic_close, 40.0f, 18.0f, com.jo0sef.flow.S.text(), new android.view.View.OnClickListener() { // from class: com.jo0sef.flow.BrowserView$$ExternalSyntheticLambda1
            @Override // android.view.View.OnClickListener
            public final void onClick(android.view.View view) {
                com.jo0sef.flow.BrowserView.this.m7lambda$new$1$comjo0sefflowBrowserView(view);
            }
        }));
        android.widget.EditText editText = new android.widget.EditText(mainActivity);
        this.field = editText;
        editText.setHint(com.jo0sef.flow.S.l("Search or enter a web address", "ابحث أو اكتب عنوان موقع"));
        this.field.setHintTextColor(com.jo0sef.flow.S.sub());
        this.field.setTextColor(com.jo0sef.flow.S.text());
        this.field.setTextSize(15.0f);
        this.field.setSingleLine(true);
        this.field.setBackground(null);
        this.field.setInputType(17);
        this.field.setImeOptions(2);
        this.field.setOnEditorActionListener(new android.widget.TextView.OnEditorActionListener() { // from class: com.jo0sef.flow.BrowserView$$ExternalSyntheticLambda2
            @Override // android.widget.TextView.OnEditorActionListener
            public final boolean onEditorAction(android.widget.TextView textView, int i, android.view.KeyEvent keyEvent) {
                return com.jo0sef.flow.BrowserView.this.m8lambda$new$2$comjo0sefflowBrowserView(textView, i, keyEvent);
            }
        });
        linearLayout.addView(this.field, com.jo0sef.flow.Ui.lpw(1.0f));
        linearLayout.addView(com.jo0sef.flow.Ui.iconBtn(mainActivity, com.jo0sef.flow.R.drawable.ic_rotate, 40.0f, 18.0f, com.jo0sef.flow.S.text(), new android.view.View.OnClickListener() { // from class: com.jo0sef.flow.BrowserView$$ExternalSyntheticLambda3
            @Override // android.view.View.OnClickListener
            public final void onClick(android.view.View view) {
                com.jo0sef.flow.BrowserView.this.m9lambda$new$3$comjo0sefflowBrowserView(view);
            }
        }));
        android.widget.FrameLayout.LayoutParams layoutParams = new android.widget.FrameLayout.LayoutParams(-1, com.jo0sef.flow.Ui.dp(48.0f), 48);
        layoutParams.setMargins(com.jo0sef.flow.Ui.dp(12.0f), mainActivity.topInset + com.jo0sef.flow.Ui.dp(6.0f), com.jo0sef.flow.Ui.dp(12.0f), 0);
        addView(linearLayout, layoutParams);
        ((android.widget.FrameLayout.LayoutParams) this.web.getLayoutParams()).topMargin = mainActivity.topInset + com.jo0sef.flow.Ui.dp(60.0f);
        ((android.widget.FrameLayout.LayoutParams) this.web.getLayoutParams()).bottomMargin = mainActivity.bottomInset + com.jo0sef.flow.Ui.dp(76.0f);
        android.widget.LinearLayout linearLayout2 = new android.widget.LinearLayout(mainActivity);
        linearLayout2.setGravity(17);
        com.jo0sef.flow.Ui.glass(linearLayout2, 28.0f);
        this.back = com.jo0sef.flow.Ui.iconBtn(mainActivity, com.jo0sef.flow.R.drawable.ic_back, 60.0f, 24.0f, com.jo0sef.flow.S.text(), new android.view.View.OnClickListener() { // from class: com.jo0sef.flow.BrowserView$$ExternalSyntheticLambda4
            @Override // android.view.View.OnClickListener
            public final void onClick(android.view.View view) {
                com.jo0sef.flow.BrowserView.this.m10lambda$new$4$comjo0sefflowBrowserView(view);
            }
        });
        android.widget.ImageView iconBtn = com.jo0sef.flow.Ui.iconBtn(mainActivity, com.jo0sef.flow.R.drawable.ic_back, 60.0f, 24.0f, com.jo0sef.flow.S.text(), new android.view.View.OnClickListener() { // from class: com.jo0sef.flow.BrowserView$$ExternalSyntheticLambda5
            @Override // android.view.View.OnClickListener
            public final void onClick(android.view.View view) {
                com.jo0sef.flow.BrowserView.this.m11lambda$new$5$comjo0sefflowBrowserView(view);
            }
        });
        this.fwd = iconBtn;
        iconBtn.setScaleX(-1.0f);
        android.widget.ImageView imageView = new android.widget.ImageView(mainActivity);
        imageView.setImageResource(com.jo0sef.flow.R.drawable.ic_download);
        imageView.setColorFilter(-1);
        imageView.setPaddingRelative(com.jo0sef.flow.Ui.dp(13.0f), com.jo0sef.flow.Ui.dp(13.0f), com.jo0sef.flow.Ui.dp(13.0f), com.jo0sef.flow.Ui.dp(13.0f));
        android.graphics.drawable.GradientDrawable gradientDrawable = new android.graphics.drawable.GradientDrawable(android.graphics.drawable.GradientDrawable.Orientation.TL_BR, new int[]{com.jo0sef.flow.S.accent(), com.jo0sef.flow.S.accent2()});
        gradientDrawable.setShape(1);
        imageView.setBackground(gradientDrawable);
        imageView.setOnClickListener(new android.view.View.OnClickListener() { // from class: com.jo0sef.flow.BrowserView$$ExternalSyntheticLambda6
            @Override // android.view.View.OnClickListener
            public final void onClick(android.view.View view) {
                com.jo0sef.flow.BrowserView.this.m12lambda$new$6$comjo0sefflowBrowserView(view);
            }
        });
        linearLayout2.addView(this.back);
        android.widget.LinearLayout.LayoutParams lp = com.jo0sef.flow.Ui.lp(com.jo0sef.flow.Ui.dp(50.0f), com.jo0sef.flow.Ui.dp(50.0f));
        lp.setMargins(com.jo0sef.flow.Ui.dp(26.0f), 0, com.jo0sef.flow.Ui.dp(26.0f), 0);
        linearLayout2.addView(imageView, lp);
        linearLayout2.addView(this.fwd);
        android.widget.FrameLayout.LayoutParams layoutParams2 = new android.widget.FrameLayout.LayoutParams(-2, com.jo0sef.flow.Ui.dp(60.0f), 81);
        layoutParams2.bottomMargin = mainActivity.bottomInset + com.jo0sef.flow.Ui.dp(8.0f);
        addView(linearLayout2, layoutParams2);
        android.widget.TextView tv = com.jo0sef.flow.Ui.tv(mainActivity, com.jo0sef.flow.S.l("Added to Downloads", "اتضاف للتنزيلات"), 14.0f, true, -1);
        this.toast = tv;
        tv.setGravity(17);
        this.toast.setBackground(com.jo0sef.flow.Ui.rect(com.jo0sef.flow.S.accent(), 17.0f));
        this.toast.setPaddingRelative(com.jo0sef.flow.Ui.dp(18.0f), 0, com.jo0sef.flow.Ui.dp(18.0f), 0);
        this.toast.setAlpha(0.0f);
        android.widget.FrameLayout.LayoutParams layoutParams3 = new android.widget.FrameLayout.LayoutParams(-2, com.jo0sef.flow.Ui.dp(34.0f), 81);
        layoutParams3.bottomMargin = mainActivity.bottomInset + com.jo0sef.flow.Ui.dp(84.0f);
        addView(this.toast, layoutParams3);
        this.web.loadUrl(com.jo0sef.flow.S.sp.getString("browserhome", "https://www.google.com"));
        upd();
    }

    /* JADX INFO: Access modifiers changed from: package-private */
    /* renamed from: lambda$new$0$com-jo0sef-flow-BrowserView  reason: not valid java name */
    public /* synthetic */ void m6lambda$new$0$comjo0sefflowBrowserView(java.lang.String str, java.lang.String str2, java.lang.String str3, java.lang.String str4, long j) {
        com.jo0sef.flow.Mgr.add(str);
        flash();
    }

    /* JADX INFO: Access modifiers changed from: package-private */
    /* renamed from: lambda$new$1$com-jo0sef-flow-BrowserView  reason: not valid java name */
    public /* synthetic */ void m7lambda$new$1$comjo0sefflowBrowserView(android.view.View view) {
        close();
    }

    /* JADX INFO: Access modifiers changed from: package-private */
    /* renamed from: lambda$new$2$com-jo0sef-flow-BrowserView  reason: not valid java name */
    public /* synthetic */ boolean m8lambda$new$2$comjo0sefflowBrowserView(android.widget.TextView textView, int i, android.view.KeyEvent keyEvent) {
        go(this.field.getText().toString().trim());
        return true;
    }

    /* JADX INFO: Access modifiers changed from: package-private */
    /* renamed from: lambda$new$3$com-jo0sef-flow-BrowserView  reason: not valid java name */
    public /* synthetic */ void m9lambda$new$3$comjo0sefflowBrowserView(android.view.View view) {
        this.web.reload();
    }

    /* JADX INFO: Access modifiers changed from: package-private */
    /* renamed from: lambda$new$4$com-jo0sef-flow-BrowserView  reason: not valid java name */
    public /* synthetic */ void m10lambda$new$4$comjo0sefflowBrowserView(android.view.View view) {
        if (this.web.canGoBack()) {
            this.web.goBack();
        }
    }

    /* JADX INFO: Access modifiers changed from: package-private */
    /* renamed from: lambda$new$5$com-jo0sef-flow-BrowserView  reason: not valid java name */
    public /* synthetic */ void m11lambda$new$5$comjo0sefflowBrowserView(android.view.View view) {
        if (this.web.canGoForward()) {
            this.web.goForward();
        }
    }

    /* JADX INFO: Access modifiers changed from: package-private */
    /* renamed from: lambda$new$6$com-jo0sef-flow-BrowserView  reason: not valid java name */
    public /* synthetic */ void m12lambda$new$6$comjo0sefflowBrowserView(android.view.View view) {
        downloadCurrent();
    }

    void upd() {
        java.lang.String url = this.web.getUrl();
        if (url != null && !this.field.hasFocus()) {
            this.field.setText(url);
        }
        this.back.setAlpha(this.web.canGoBack() ? 1.0f : 0.35f);
        this.fwd.setAlpha(this.web.canGoForward() ? 1.0f : 0.35f);
    }

    /* JADX INFO: Access modifiers changed from: package-private */
    public void go(java.lang.String str) {
        if (str.isEmpty()) {
            return;
        }
        java.lang.String lowerCase = str.toLowerCase();
        if (!lowerCase.startsWith("http://") && !lowerCase.startsWith("https://")) {
            if (!str.contains(".") || str.contains(" ")) {
                str = ENGINES[java.lang.Math.max(0, java.lang.Math.min(2, com.jo0sef.flow.S.sp.getInt("engine", 0)))] + android.net.Uri.encode(str);
            } else {
                str = "https://" + str;
            }
        }
        this.field.clearFocus();
        ((android.view.inputmethod.InputMethodManager) this.a.getSystemService("input_method")).hideSoftInputFromWindow(this.field.getWindowToken(), 0);
        this.web.loadUrl(str);
    }

    void flash() {
        this.toast.animate().alpha(1.0f).setDuration(200L).withEndAction(new java.lang.Runnable() { // from class: com.jo0sef.flow.BrowserView$$ExternalSyntheticLambda7
            @Override // java.lang.Runnable
            public final void run() {
                com.jo0sef.flow.BrowserView.this.m5lambda$flash$7$comjo0sefflowBrowserView();
            }
        }).start();
    }

    /* JADX INFO: Access modifiers changed from: package-private */
    /* renamed from: lambda$flash$7$com-jo0sef-flow-BrowserView  reason: not valid java name */
    public /* synthetic */ void m5lambda$flash$7$comjo0sefflowBrowserView() {
        this.toast.animate().alpha(0.0f).setStartDelay(1600L).setDuration(300L).start();
    }

    void downloadCurrent() {
        java.lang.String str;
        java.lang.String url = this.web.getUrl();
        if (url == null) {
            return;
        }
        try {
            str = new java.net.URI(url).getHost();
        } catch (java.lang.Exception unused) {
            str = null;
        }
        if (com.jo0sef.flow.S.platformHost(str)) {
            close();
            this.a.startLink(url);
            return;
        }
        com.jo0sef.flow.Mgr.add(url);
        flash();
    }

    void close() {
        this.web.stopLoading();
        this.web.destroy();
        this.a.closeOverlay(this);
    }
}
