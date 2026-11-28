package com.jo0sef.flow;
/* JADX INFO: Access modifiers changed from: package-private */
/* compiled from: Screens.java */
/* loaded from: classes.dex */
public class AddScreen extends com.jo0sef.flow.Screen {
    android.widget.EditText et;

    /* JADX INFO: Access modifiers changed from: package-private */
    public AddScreen(com.jo0sef.flow.MainActivity mainActivity) {
        super(mainActivity);
    }

    @Override // com.jo0sef.flow.Screen
    android.view.View build() {
        android.widget.ScrollView scrollView = new android.widget.ScrollView(this.a);
        scrollView.setFillViewport(true);
        scrollView.setOverScrollMode(2);
        android.widget.LinearLayout linearLayout = new android.widget.LinearLayout(this.a);
        linearLayout.setOrientation(1);
        linearLayout.setPaddingRelative(com.jo0sef.flow.Ui.dp(16.0f), com.jo0sef.flow.Ui.dp(10.0f), com.jo0sef.flow.Ui.dp(16.0f), com.jo0sef.flow.Ui.dp(24.0f));
        scrollView.addView(linearLayout);
        android.widget.TextView tv = com.jo0sef.flow.Ui.tv(this.a, "Flow", 34.0f, true);
        tv.setPaddingRelative(com.jo0sef.flow.Ui.dp(4.0f), 0, 0, com.jo0sef.flow.Ui.dp(10.0f));
        linearLayout.addView(tv);
        android.widget.LinearLayout linearLayout2 = new android.widget.LinearLayout(this.a);
        linearLayout2.setGravity(16);
        linearLayout2.setPaddingRelative(com.jo0sef.flow.Ui.dp(16.0f), com.jo0sef.flow.Ui.dp(8.0f), com.jo0sef.flow.Ui.dp(8.0f), com.jo0sef.flow.Ui.dp(8.0f));
        com.jo0sef.flow.Ui.glass(linearLayout2, 28.0f);
        linearLayout2.addView(com.jo0sef.flow.Ui.icon(this.a, com.jo0sef.flow.R.drawable.ic_link, 20.0f, com.jo0sef.flow.S.sub()));
        android.widget.EditText editText = new android.widget.EditText(this.a);
        this.et = editText;
        editText.setHint(com.jo0sef.flow.S.t("Paste a link"));
        this.et.setHintTextColor(com.jo0sef.flow.S.sub());
        this.et.setTextColor(com.jo0sef.flow.S.text());
        this.et.setTextSize(17.0f);
        this.et.setBackground(null);
        this.et.setSingleLine(true);
        this.et.setPaddingRelative(com.jo0sef.flow.Ui.dp(10.0f), 0, com.jo0sef.flow.Ui.dp(6.0f), 0);
        this.et.setInputType(17);
        this.et.setImeOptions(2);
        this.et.setOnEditorActionListener(new android.widget.TextView.OnEditorActionListener() { // from class: com.jo0sef.flow.AddScreen$$ExternalSyntheticLambda1
            @Override // android.widget.TextView.OnEditorActionListener
            public final boolean onEditorAction(android.widget.TextView textView, int i, android.view.KeyEvent keyEvent) {
                return com.jo0sef.flow.AddScreen.this.m0lambda$build$0$comjo0sefflowAddScreen(textView, i, keyEvent);
            }
        });
        linearLayout2.addView(this.et, com.jo0sef.flow.Ui.lpw(1.0f));
        ((android.widget.LinearLayout.LayoutParams) this.et.getLayoutParams()).height = com.jo0sef.flow.Ui.dp(48.0f);
        linearLayout2.addView(com.jo0sef.flow.Ui.iconBtn(this.a, com.jo0sef.flow.R.drawable.ic_paste, 44.0f, 22.0f, com.jo0sef.flow.S.accent(), new android.view.View.OnClickListener() { // from class: com.jo0sef.flow.AddScreen$$ExternalSyntheticLambda2
            @Override // android.view.View.OnClickListener
            public final void onClick(android.view.View view) {
                com.jo0sef.flow.AddScreen.this.m1lambda$build$1$comjo0sefflowAddScreen(view);
            }
        }));
        android.widget.ImageView imageView = new android.widget.ImageView(this.a);
        imageView.setImageResource(com.jo0sef.flow.R.drawable.ic_download);
        imageView.setColorFilter(-1);
        imageView.setPaddingRelative(com.jo0sef.flow.Ui.dp(14.0f), com.jo0sef.flow.Ui.dp(14.0f), com.jo0sef.flow.Ui.dp(14.0f), com.jo0sef.flow.Ui.dp(14.0f));
        android.graphics.drawable.GradientDrawable gradientDrawable = new android.graphics.drawable.GradientDrawable(android.graphics.drawable.GradientDrawable.Orientation.TL_BR, new int[]{com.jo0sef.flow.S.accent(), com.jo0sef.flow.S.accent2()});
        gradientDrawable.setShape(1);
        imageView.setBackground(gradientDrawable);
        imageView.setOnClickListener(new android.view.View.OnClickListener() { // from class: com.jo0sef.flow.AddScreen$$ExternalSyntheticLambda3
            @Override // android.view.View.OnClickListener
            public final void onClick(android.view.View view) {
                com.jo0sef.flow.AddScreen.this.m2lambda$build$2$comjo0sefflowAddScreen(view);
            }
        });
        linearLayout2.addView(imageView, com.jo0sef.flow.Ui.lp(com.jo0sef.flow.Ui.dp(52.0f), com.jo0sef.flow.Ui.dp(52.0f)));
        linearLayout.addView(linearLayout2, com.jo0sef.flow.Ui.lp(-1, -2));
        linearLayout.addView(com.jo0sef.flow.Ui.button(this.a, com.jo0sef.flow.S.t("Browser"), new android.view.View.OnClickListener() { // from class: com.jo0sef.flow.AddScreen$$ExternalSyntheticLambda4
            @Override // android.view.View.OnClickListener
            public final void onClick(android.view.View view) {
                com.jo0sef.flow.AddScreen.this.m3lambda$build$3$comjo0sefflowAddScreen(view);
            }
        }), com.jo0sef.flow.Ui.margins(com.jo0sef.flow.Ui.lp(-1, com.jo0sef.flow.Ui.dp(50.0f)), 0.0f, 12.0f, 0.0f, 0.0f));
        android.widget.FrameLayout frameLayout = new android.widget.FrameLayout(this.a);
        android.graphics.drawable.GradientDrawable gradientDrawable2 = new android.graphics.drawable.GradientDrawable(android.graphics.drawable.GradientDrawable.Orientation.TL_BR, new int[]{com.jo0sef.flow.S.accent(), com.jo0sef.flow.S.accent2()});
        gradientDrawable2.setShape(1);
        frameLayout.setBackground(gradientDrawable2);
        frameLayout.addView(com.jo0sef.flow.Ui.icon(this.a, com.jo0sef.flow.R.drawable.ic_download, 44.0f, -1), new android.widget.FrameLayout.LayoutParams(com.jo0sef.flow.Ui.dp(44.0f), com.jo0sef.flow.Ui.dp(44.0f), 17));
        frameLayout.setClickable(true);
        frameLayout.setOnClickListener(new android.view.View.OnClickListener() { // from class: com.jo0sef.flow.AddScreen$$ExternalSyntheticLambda5
            @Override // android.view.View.OnClickListener
            public final void onClick(android.view.View view) {
                com.jo0sef.flow.AddScreen.this.m4lambda$build$5$comjo0sefflowAddScreen(view);
            }
        });
        android.widget.LinearLayout.LayoutParams lp = com.jo0sef.flow.Ui.lp(com.jo0sef.flow.Ui.dp(112.0f), com.jo0sef.flow.Ui.dp(112.0f));
        lp.gravity = 1;
        lp.topMargin = com.jo0sef.flow.Ui.dp(34.0f);
        linearLayout.addView(frameLayout, lp);
        linearLayout.addView(com.jo0sef.flow.Ui.ctr(com.jo0sef.flow.Ui.tv(this.a, com.jo0sef.flow.S.l("Paste a link, get your file.", "الصق رابط، وخد ملفك."), 16.0f, true, com.jo0sef.flow.S.sub())), com.jo0sef.flow.Ui.margins(com.jo0sef.flow.Ui.lp(-1, -2), 0.0f, 14.0f, 0.0f, 22.0f));
        android.widget.LinearLayout linearLayout3 = new android.widget.LinearLayout(this.a);
        linearLayout3.setPaddingRelative(0, com.jo0sef.flow.Ui.dp(16.0f), 0, com.jo0sef.flow.Ui.dp(14.0f));
        com.jo0sef.flow.Ui.glass(linearLayout3, 22.0f);
        int[] iArr = {com.jo0sef.flow.R.drawable.ic_speed, com.jo0sef.flow.R.drawable.ic_folder, com.jo0sef.flow.R.drawable.ic_check};
        java.lang.String[] strArr = {com.jo0sef.flow.S.l("Fast", "سريع"), com.jo0sef.flow.S.l("Organized", "منظم"), com.jo0sef.flow.S.l("Free", "مجاني")};
        for (int i = 0; i < 3; i++) {
            android.widget.LinearLayout linearLayout4 = new android.widget.LinearLayout(this.a);
            linearLayout4.setOrientation(1);
            android.widget.ImageView icon = com.jo0sef.flow.Ui.icon(this.a, iArr[i], 24.0f, com.jo0sef.flow.S.accent());
            android.widget.LinearLayout.LayoutParams lp2 = com.jo0sef.flow.Ui.lp(com.jo0sef.flow.Ui.dp(24.0f), com.jo0sef.flow.Ui.dp(24.0f));
            lp2.gravity = 1;
            linearLayout4.addView(icon, lp2);
            android.widget.TextView ctr = com.jo0sef.flow.Ui.ctr(com.jo0sef.flow.Ui.tv(this.a, strArr[i], 13.0f, true));
            ctr.setPaddingRelative(0, com.jo0sef.flow.Ui.dp(6.0f), 0, 0);
            linearLayout4.addView(ctr, com.jo0sef.flow.Ui.lp(-1, -2));
            linearLayout3.addView(linearLayout4, new android.widget.LinearLayout.LayoutParams(0, -2, 1.0f));
        }
        linearLayout.addView(linearLayout3, com.jo0sef.flow.Ui.lp(-1, -2));
        info(linearLayout, com.jo0sef.flow.R.drawable.ic_link, com.jo0sef.flow.S.accent(), com.jo0sef.flow.S.l("Direct links", "روابط مباشرة"), com.jo0sef.flow.S.l("Paste a direct link to a file (video, audio, image, PDF, zip...) and Flow downloads it with several fast connections at once. Files go to My Files.", "الصق رابط مباشر لملف (فيديو، صوت، صورة، PDF، zip...) وفلو بينزله بعدة اتصالات سريعة مع بعض. الملفات بتروح لملفاتي."));
        info(linearLayout, com.jo0sef.flow.R.drawable.ic_check, -24822, com.jo0sef.flow.S.l("Supported sites", "المواقع المدعومة"), com.jo0sef.flow.S.l("Paste a YouTube, Facebook, Instagram, TikTok or X link and pick a quality. Only public videos work. The extractors can be updated from Settings > Downloads when a site changes.", "الصق رابط يوتيوب أو فيسبوك أو إنستجرام أو تيك توك أو X واختار الجودة. الفيديوهات العامة بس هي اللي بتشتغل. أدوات الاستخراج بتتحدث من الإعدادات > التنزيلات لما الموقع يتغير."));
        return scrollView;
    }

    /* JADX INFO: Access modifiers changed from: package-private */
    /* renamed from: lambda$build$0$com-jo0sef-flow-AddScreen  reason: not valid java name */
    public /* synthetic */ boolean m0lambda$build$0$comjo0sefflowAddScreen(android.widget.TextView textView, int i, android.view.KeyEvent keyEvent) {
        go();
        return true;
    }

    /* JADX INFO: Access modifiers changed from: package-private */
    /* renamed from: lambda$build$1$com-jo0sef-flow-AddScreen  reason: not valid java name */
    public /* synthetic */ void m1lambda$build$1$comjo0sefflowAddScreen(android.view.View view) {
        paste();
    }

    /* JADX INFO: Access modifiers changed from: package-private */
    /* renamed from: lambda$build$2$com-jo0sef-flow-AddScreen  reason: not valid java name */
    public /* synthetic */ void m2lambda$build$2$comjo0sefflowAddScreen(android.view.View view) {
        go();
    }

    /* JADX INFO: Access modifiers changed from: package-private */
    /* renamed from: lambda$build$3$com-jo0sef-flow-AddScreen  reason: not valid java name */
    public /* synthetic */ void m3lambda$build$3$comjo0sefflowAddScreen(android.view.View view) {
        this.a.openBrowser();
    }

    /* JADX INFO: Access modifiers changed from: package-private */
    /* renamed from: lambda$build$5$com-jo0sef-flow-AddScreen  reason: not valid java name */
    public /* synthetic */ void m4lambda$build$5$comjo0sefflowAddScreen(final android.view.View view) {
        view.animate().scaleX(0.92f).scaleY(0.92f).setDuration(80L).withEndAction(new java.lang.Runnable() { // from class: com.jo0sef.flow.AddScreen$$ExternalSyntheticLambda0
            @Override // java.lang.Runnable
            public final void run() {
                view.animate().scaleX(1.0f).scaleY(1.0f).setDuration(120L).start();
            }
        }).start();
        if (this.et.getText().toString().trim().isEmpty()) {
            paste();
            if (this.et.getText().toString().trim().isEmpty()) {
                com.jo0sef.flow.Ui.toast(this.a, com.jo0sef.flow.S.l("Copy a link first, then tap.", "انسخ رابط الأول وبعدين اضغط."));
                return;
            }
        }
        go();
    }

    void info(android.widget.LinearLayout linearLayout, int i, int i2, java.lang.String str, java.lang.String str2) {
        android.widget.LinearLayout linearLayout2 = new android.widget.LinearLayout(this.a);
        linearLayout2.setPaddingRelative(com.jo0sef.flow.Ui.dp(16.0f), com.jo0sef.flow.Ui.dp(14.0f), com.jo0sef.flow.Ui.dp(16.0f), com.jo0sef.flow.Ui.dp(14.0f));
        com.jo0sef.flow.Ui.glass(linearLayout2, 22.0f);
        android.view.View icon = com.jo0sef.flow.Ui.icon(this.a, i, 26.0f, i2);
        android.widget.LinearLayout.LayoutParams lp = com.jo0sef.flow.Ui.lp(com.jo0sef.flow.Ui.dp(26.0f), com.jo0sef.flow.Ui.dp(26.0f));
        lp.setMarginEnd(com.jo0sef.flow.Ui.dp(14.0f));
        linearLayout2.addView(icon, lp);
        android.widget.LinearLayout linearLayout3 = new android.widget.LinearLayout(this.a);
        linearLayout3.setOrientation(1);
        linearLayout3.addView(com.jo0sef.flow.Ui.tv(this.a, str, 16.0f, true));
        android.widget.TextView tv = com.jo0sef.flow.Ui.tv(this.a, str2, 14.0f, false, com.jo0sef.flow.S.sub());
        tv.setPaddingRelative(0, com.jo0sef.flow.Ui.dp(4.0f), 0, 0);
        tv.setLineSpacing(0.0f, 1.1f);
        linearLayout3.addView(tv);
        linearLayout2.addView(linearLayout3, com.jo0sef.flow.Ui.lpw(1.0f));
        linearLayout.addView(linearLayout2, com.jo0sef.flow.Ui.margins(com.jo0sef.flow.Ui.lp(-1, -2), 0.0f, 12.0f, 0.0f, 0.0f));
    }

    void paste() {
        java.lang.CharSequence coerceToText;
        android.content.ClipboardManager clipboardManager = (android.content.ClipboardManager) this.a.getSystemService("clipboard");
        if (clipboardManager == null || !clipboardManager.hasPrimaryClip() || clipboardManager.getPrimaryClip().getItemCount() <= 0 || (coerceToText = clipboardManager.getPrimaryClip().getItemAt(0).coerceToText(this.a)) == null) {
            return;
        }
        this.et.setText(coerceToText.toString().trim());
    }

    void go() {
        java.lang.String trim = this.et.getText().toString().trim();
        if (trim.isEmpty()) {
            paste();
            trim = this.et.getText().toString().trim();
            if (trim.isEmpty()) {
                return;
            }
        }
        java.util.regex.Matcher matcher = java.util.regex.Pattern.compile("https?://\\S+").matcher(trim);
        if (matcher.find()) {
            trim = matcher.group();
        } else if (!trim.contains("://")) {
            trim = "https://" + trim;
        }
        this.a.startLink(trim);
        this.et.setText("");
    }
}
