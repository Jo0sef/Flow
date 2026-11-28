package com.jo0sef.flow;
/* JADX INFO: Access modifiers changed from: package-private */
/* compiled from: Screens.java */
/* loaded from: classes.dex */
public class DownloadsScreen extends com.jo0sef.flow.Screen {
    com.jo0sef.flow.Adp<com.jo0sef.flow.Job> ad;
    android.widget.LinearLayout empty;
    java.lang.Runnable listener;
    android.widget.ListView lv;
    boolean shown;
    java.lang.Runnable ticker;

    /* JADX INFO: Access modifiers changed from: package-private */
    public DownloadsScreen(com.jo0sef.flow.MainActivity mainActivity) {
        super(mainActivity);
    }

    @Override // com.jo0sef.flow.Screen
    android.view.View build() {
        android.widget.FrameLayout frameLayout = new android.widget.FrameLayout(this.a);
        android.widget.LinearLayout linearLayout = new android.widget.LinearLayout(this.a);
        linearLayout.setOrientation(1);
        android.widget.LinearLayout linearLayout2 = new android.widget.LinearLayout(this.a);
        linearLayout2.setGravity(16);
        linearLayout2.setPaddingRelative(com.jo0sef.flow.Ui.dp(20.0f), com.jo0sef.flow.Ui.dp(14.0f), com.jo0sef.flow.Ui.dp(12.0f), com.jo0sef.flow.Ui.dp(8.0f));
        linearLayout2.addView(header(com.jo0sef.flow.S.t("Downloads")), com.jo0sef.flow.Ui.lpw(1.0f));
        linearLayout2.addView(com.jo0sef.flow.Ui.iconBtn(this.a, com.jo0sef.flow.R.drawable.ic_broom, 44.0f, 24.0f, com.jo0sef.flow.S.accent(), new android.view.View.OnClickListener() { // from class: com.jo0sef.flow.DownloadsScreen$$ExternalSyntheticLambda8
            @Override // android.view.View.OnClickListener
            public final void onClick(android.view.View view) {
                com.jo0sef.flow.DownloadsScreen.this.m14lambda$build$1$comjo0sefflowDownloadsScreen(view);
            }
        }));
        linearLayout.addView(linearLayout2);
        android.widget.ListView listView = new android.widget.ListView(this.a);
        this.lv = listView;
        listView.setDivider(null);
        this.lv.setSelector(17170445);
        this.lv.setClipToPadding(false);
        this.lv.setPaddingRelative(com.jo0sef.flow.Ui.dp(16.0f), 0, com.jo0sef.flow.Ui.dp(16.0f), com.jo0sef.flow.Ui.dp(8.0f));
        this.lv.setOverScrollMode(2);
        com.jo0sef.flow.Adp<com.jo0sef.flow.Job> adp = new com.jo0sef.flow.Adp<>(new com.jo0sef.flow.Adp.Fn() { // from class: com.jo0sef.flow.DownloadsScreen$$ExternalSyntheticLambda9
            @Override // com.jo0sef.flow.Adp.Fn
            public final android.view.View get(java.lang.Object obj, int i, android.view.View view, android.view.ViewGroup viewGroup) {
                return com.jo0sef.flow.DownloadsScreen.this.row((com.jo0sef.flow.Job) obj, i, view, viewGroup);
            }
        });
        this.ad = adp;
        this.lv.setAdapter((android.widget.ListAdapter) adp);
        com.jo0sef.flow.Pull pull = new com.jo0sef.flow.Pull(this.lv, new java.lang.Runnable() { // from class: com.jo0sef.flow.DownloadsScreen$$ExternalSyntheticLambda10
            @Override // java.lang.Runnable
            public final void run() {
                com.jo0sef.flow.DownloadsScreen.this.refresh();
            }
        });
        linearLayout.addView(pull, new android.widget.LinearLayout.LayoutParams(-1, -1));
        frameLayout.addView(linearLayout, new android.widget.FrameLayout.LayoutParams(-1, -1));
        android.widget.LinearLayout linearLayout3 = new android.widget.LinearLayout(this.a);
        this.empty = linearLayout3;
        linearLayout3.setOrientation(1);
        this.empty.setGravity(17);
        this.empty.addView(com.jo0sef.flow.Ui.icon(this.a, com.jo0sef.flow.R.drawable.ic_download, 64.0f, com.jo0sef.flow.S.alpha(com.jo0sef.flow.S.text(), 0.35f)));
        android.widget.TextView tv = com.jo0sef.flow.Ui.tv(this.a, com.jo0sef.flow.S.t("No downloads yet"), 18.0f, true);
        tv.setPaddingRelative(0, com.jo0sef.flow.Ui.dp(12.0f), 0, 0);
        this.empty.addView(com.jo0sef.flow.Ui.ctr(tv), com.jo0sef.flow.Ui.lp(-1, -2));
        android.widget.TextView tv2 = com.jo0sef.flow.Ui.tv(this.a, com.jo0sef.flow.S.l("Add a link in the Add tab.", "ضيف رابط من تبويب إضافة."), 14.0f, false, com.jo0sef.flow.S.sub());
        tv2.setPaddingRelative(com.jo0sef.flow.Ui.dp(30.0f), com.jo0sef.flow.Ui.dp(4.0f), com.jo0sef.flow.Ui.dp(30.0f), 0);
        this.empty.addView(com.jo0sef.flow.Ui.ctr(tv2), com.jo0sef.flow.Ui.lp(-1, -2));
        frameLayout.addView(this.empty, new android.widget.FrameLayout.LayoutParams(-1, -1));
        pull.follow(this.empty);
        this.listener = new java.lang.Runnable() { // from class: com.jo0sef.flow.DownloadsScreen$$ExternalSyntheticLambda10
            @Override // java.lang.Runnable
            public final void run() {
                com.jo0sef.flow.DownloadsScreen.this.refresh();
            }
        };
        com.jo0sef.flow.Mgr.listeners.add(this.listener);
        refresh();
        return frameLayout;
    }

    /* JADX INFO: Access modifiers changed from: package-private */
    /* renamed from: lambda$build$0$com-jo0sef-flow-DownloadsScreen  reason: not valid java name */
    public /* synthetic */ void m13lambda$build$0$comjo0sefflowDownloadsScreen() {
        synchronized (com.jo0sef.flow.Mgr.jobs) {
            for (int size = com.jo0sef.flow.Mgr.jobs.size() - 1; size >= 0; size--) {
                com.jo0sef.flow.Job job = com.jo0sef.flow.Mgr.jobs.get(size);
                if (job.state == 2 || job.state == 4 || job.state == 3) {
                    com.jo0sef.flow.Mgr.jobs.remove(size);
                }
            }
        }
        com.jo0sef.flow.Mgr.persist();
        refresh();
    }

    /* JADX INFO: Access modifiers changed from: package-private */
    /* renamed from: lambda$build$1$com-jo0sef-flow-DownloadsScreen  reason: not valid java name */
    public /* synthetic */ void m14lambda$build$1$comjo0sefflowDownloadsScreen(android.view.View view) {
        com.jo0sef.flow.Ui.confirm(this.a, com.jo0sef.flow.S.l("Clear finished downloads?", "تمسح التنزيلات المنتهية؟"), com.jo0sef.flow.S.l("This removes finished, failed and cancelled items from this list. Your files stay in My Files.", "ده بيشيل المنتهي والفاشل والملغي من القايمة. ملفاتك فاضلة في ملفاتي."), com.jo0sef.flow.S.l("Clear", "امسح"), new java.lang.Runnable() { // from class: com.jo0sef.flow.DownloadsScreen$$ExternalSyntheticLambda1
            @Override // java.lang.Runnable
            public final void run() {
                com.jo0sef.flow.DownloadsScreen.this.m13lambda$build$0$comjo0sefflowDownloadsScreen();
            }
        });
    }

    @Override // com.jo0sef.flow.Screen
    void onShow() {
        this.shown = true;
        refresh();
        tick();
    }

    @Override // com.jo0sef.flow.Screen
    void onHide() {
        this.shown = false;
    }

    /* JADX INFO: Access modifiers changed from: package-private */
    public void tick() {
        if (this.shown) {
            com.jo0sef.flow.Mgr.tickSpeed();
            com.jo0sef.flow.Adp<com.jo0sef.flow.Job> adp = this.ad;
            if (adp != null) {
                adp.notifyDataSetChanged();
            }
            this.lv.postDelayed(new java.lang.Runnable() { // from class: com.jo0sef.flow.DownloadsScreen$$ExternalSyntheticLambda7
                @Override // java.lang.Runnable
                public final void run() {
                    com.jo0sef.flow.DownloadsScreen.this.tick();
                }
            }, 500L);
        }
    }

    /* JADX INFO: Access modifiers changed from: package-private */
    public void refresh() {
        java.util.ArrayList arrayList;
        synchronized (com.jo0sef.flow.Mgr.jobs) {
            arrayList = new java.util.ArrayList();
            for (com.jo0sef.flow.Job job : com.jo0sef.flow.Mgr.jobs) {
                if (!job.hidden) {
                    arrayList.add(job);
                }
            }
        }
        this.ad.set(arrayList);
        this.empty.setVisibility(arrayList.isEmpty() ? 0 : 8);
    }

    /* JADX INFO: Access modifiers changed from: package-private */
    public android.view.View row(final com.jo0sef.flow.Job job, int i, android.view.View view, android.view.ViewGroup viewGroup) {
        long j;
        java.lang.String sb;
        java.lang.String size;
        android.widget.LinearLayout linearLayout = new android.widget.LinearLayout(this.a);
        linearLayout.setGravity(16);
        linearLayout.setPaddingRelative(com.jo0sef.flow.Ui.dp(14.0f), com.jo0sef.flow.Ui.dp(12.0f), com.jo0sef.flow.Ui.dp(8.0f), com.jo0sef.flow.Ui.dp(12.0f));
        com.jo0sef.flow.Ui.glass(linearLayout, 22.0f);
        com.jo0sef.flow.Ui.lp(-1, -2).bottomMargin = com.jo0sef.flow.Ui.dp(10.0f);
        linearLayout.setLayoutParams(new android.widget.AbsListView.LayoutParams(-1, -2));
        android.widget.FrameLayout frameLayout = new android.widget.FrameLayout(this.a);
        com.jo0sef.flow.Ui.lp(-1, -2).bottomMargin = com.jo0sef.flow.Ui.dp(10.0f);
        java.io.File file = job.path != null ? new java.io.File(job.path) : new java.io.File(job.name);
        int kind = com.jo0sef.flow.S.kind(new java.io.File(job.name));
        if (kind == 0) {
            kind = 6;
        }
        android.widget.FrameLayout frameLayout2 = new android.widget.FrameLayout(this.a);
        com.jo0sef.flow.Ui.pill(frameLayout2, com.jo0sef.flow.S.alpha(com.jo0sef.flow.Screen.kindColor(kind), 0.22f), 14.0f);
        frameLayout2.addView(com.jo0sef.flow.Ui.icon(this.a, new int[]{0, com.jo0sef.flow.R.drawable.ic_image, com.jo0sef.flow.R.drawable.ic_movie, com.jo0sef.flow.R.drawable.ic_music, com.jo0sef.flow.R.drawable.ic_doc, com.jo0sef.flow.R.drawable.ic_doc, com.jo0sef.flow.R.drawable.ic_doc}[kind], 26.0f, com.jo0sef.flow.Screen.kindColor(kind)), new android.widget.FrameLayout.LayoutParams(com.jo0sef.flow.Ui.dp(26.0f), com.jo0sef.flow.Ui.dp(26.0f), 17));
        if (job.state == 2 && job.path != null && (kind == 1 || kind == 2 || kind == 3)) {
            android.widget.ImageView imageView = new android.widget.ImageView(this.a);
            imageView.setScaleType(android.widget.ImageView.ScaleType.CENTER_CROP);
            frameLayout2.addView(imageView, new android.widget.FrameLayout.LayoutParams(-1, -1));
            imageView.setClipToOutline(true);
            imageView.setOutlineProvider(new android.view.ViewOutlineProvider() { // from class: com.jo0sef.flow.DownloadsScreen.1
                @Override // android.view.ViewOutlineProvider
                public void getOutline(android.view.View view2, android.graphics.Outline outline) {
                    outline.setRoundRect(0, 0, view2.getWidth(), view2.getHeight(), com.jo0sef.flow.Ui.dp(14.0f));
                }
            });
            com.jo0sef.flow.Thumbs.into(imageView, file, kind);
        }
        linearLayout.addView(frameLayout2, com.jo0sef.flow.Ui.lp(com.jo0sef.flow.Ui.dp(52.0f), com.jo0sef.flow.Ui.dp(52.0f)));
        android.widget.LinearLayout linearLayout2 = new android.widget.LinearLayout(this.a);
        linearLayout2.setOrientation(1);
        linearLayout2.setPaddingRelative(com.jo0sef.flow.Ui.dp(12.0f), 0, com.jo0sef.flow.Ui.dp(6.0f), 0);
        android.widget.TextView tv = com.jo0sef.flow.Ui.tv(this.a, com.jo0sef.flow.S.cleanTitle(job.name), 15.0f, true);
        tv.setMaxLines(1);
        tv.setEllipsize(android.text.TextUtils.TruncateAt.MIDDLE);
        linearLayout2.addView(tv);
        long progress = job.progress();
        long size2 = job.size();
        int i2 = job.state;
        java.lang.String str = "";
        if (i2 == 2) {
            j = size2;
            java.lang.StringBuilder sb2 = new java.lang.StringBuilder();
            sb2.append(com.jo0sef.flow.S.size(job.total));
            if (job.note != null && !job.note.isEmpty()) {
                str = "  ·  " + job.note;
            }
            sb2.append(str);
            sb = sb2.toString();
        } else if (i2 == 3) {
            j = size2;
            java.lang.StringBuilder sb3 = new java.lang.StringBuilder();
            sb3.append(com.jo0sef.flow.S.l("Failed: ", "فشل: "));
            sb3.append(job.err == null ? "" : job.err);
            sb = sb3.toString();
        } else if (i2 == 4) {
            j = size2;
            sb = com.jo0sef.flow.S.l("Canceled", "اتلغى");
        } else if (i2 == 5) {
            j = size2;
            sb = com.jo0sef.flow.S.l("Processing...", "بيتعالج...");
        } else {
            java.lang.StringBuilder sb4 = new java.lang.StringBuilder();
            if (size2 > 0) {
                size = com.jo0sef.flow.S.size(progress) + " / " + com.jo0sef.flow.S.size(size2);
            } else {
                size = com.jo0sef.flow.S.size(progress);
            }
            sb4.append(size);
            if (job.speed > 0.0d) {
                java.lang.StringBuilder sb5 = new java.lang.StringBuilder("  ·  ");
                j = size2;
                sb5.append(com.jo0sef.flow.S.size((long) job.speed));
                sb5.append("/s");
                str = sb5.toString();
            } else {
                j = size2;
            }
            sb4.append(str);
            sb = sb4.toString();
        }
        android.widget.TextView tv2 = com.jo0sef.flow.Ui.tv(this.a, sb, 12.0f, false, job.state == 3 ? -38037 : com.jo0sef.flow.S.sub());
        tv2.setMaxLines(2);
        linearLayout2.addView(tv2, com.jo0sef.flow.Ui.margins(com.jo0sef.flow.Ui.lp(-2, -2), 0.0f, 3.0f, 0.0f, 0.0f));
        if (job.state == 1 || job.state == 0) {
            android.view.View view2 = new android.view.View(this.a);
            com.jo0sef.flow.Ui.pill(view2, com.jo0sef.flow.S.alpha(com.jo0sef.flow.S.text(), 0.15f), 3.0f);
            final android.widget.FrameLayout frameLayout3 = new android.widget.FrameLayout(this.a);
            frameLayout3.addView(view2, new android.widget.FrameLayout.LayoutParams(-1, com.jo0sef.flow.Ui.dp(5.0f)));
            final android.view.View view3 = new android.view.View(this.a);
            android.graphics.drawable.GradientDrawable gradientDrawable = new android.graphics.drawable.GradientDrawable(android.graphics.drawable.GradientDrawable.Orientation.LEFT_RIGHT, new int[]{com.jo0sef.flow.S.accent(), com.jo0sef.flow.S.accent2()});
            gradientDrawable.setCornerRadius(com.jo0sef.flow.Ui.dp(3.0f));
            view3.setBackground(gradientDrawable);
            final float min = j > 0 ? java.lang.Math.min(1.0f, ((float) progress) / ((float) j)) : 0.05f;
            frameLayout3.addView(view3, new android.widget.FrameLayout.LayoutParams(1, com.jo0sef.flow.Ui.dp(5.0f)));
            frameLayout3.post(new java.lang.Runnable() { // from class: com.jo0sef.flow.DownloadsScreen$$ExternalSyntheticLambda2
                @Override // java.lang.Runnable
                public final void run() {
                    com.jo0sef.flow.DownloadsScreen.lambda$row$2(view3, frameLayout3, min);
                }
            });
            linearLayout2.addView(frameLayout3, com.jo0sef.flow.Ui.margins(com.jo0sef.flow.Ui.lp(-1, -2), 0.0f, 8.0f, 0.0f, 0.0f));
        }
        linearLayout.addView(linearLayout2, com.jo0sef.flow.Ui.lpw(1.0f));
        if (job.state == 1 || job.state == 0 || job.state == 5) {
            linearLayout.addView(com.jo0sef.flow.Ui.iconBtn(this.a, com.jo0sef.flow.R.drawable.ic_close, 44.0f, 20.0f, com.jo0sef.flow.S.sub(), new android.view.View.OnClickListener() { // from class: com.jo0sef.flow.DownloadsScreen$$ExternalSyntheticLambda3
                @Override // android.view.View.OnClickListener
                public final void onClick(android.view.View view4) {
                    com.jo0sef.flow.Mgr.cancel(com.jo0sef.flow.Job.this);
                }
            }));
        } else if (job.state == 3 || job.state == 4) {
            linearLayout.addView(com.jo0sef.flow.Ui.iconBtn(this.a, com.jo0sef.flow.R.drawable.ic_rotate, 44.0f, 22.0f, com.jo0sef.flow.S.accent(), new android.view.View.OnClickListener() { // from class: com.jo0sef.flow.DownloadsScreen$$ExternalSyntheticLambda4
                @Override // android.view.View.OnClickListener
                public final void onClick(android.view.View view4) {
                    com.jo0sef.flow.Mgr.retry(com.jo0sef.flow.Job.this);
                }
            }));
        } else {
            linearLayout.addView(com.jo0sef.flow.Ui.iconBtn(this.a, com.jo0sef.flow.R.drawable.ic_more, 44.0f, 22.0f, com.jo0sef.flow.S.sub(), new android.view.View.OnClickListener() { // from class: com.jo0sef.flow.DownloadsScreen$$ExternalSyntheticLambda5
                @Override // android.view.View.OnClickListener
                public final void onClick(android.view.View view4) {
                    com.jo0sef.flow.DownloadsScreen.this.m16lambda$row$5$comjo0sefflowDownloadsScreen(job, view4);
                }
            }));
        }
        linearLayout.setOnClickListener(new android.view.View.OnClickListener() { // from class: com.jo0sef.flow.DownloadsScreen$$ExternalSyntheticLambda6
            @Override // android.view.View.OnClickListener
            public final void onClick(android.view.View view4) {
                com.jo0sef.flow.DownloadsScreen.this.m17lambda$row$6$comjo0sefflowDownloadsScreen(job, view4);
            }
        });
        frameLayout.addView(linearLayout);
        frameLayout.setLayoutParams(new android.widget.AbsListView.LayoutParams(-1, -2));
        frameLayout.setPaddingRelative(0, 0, 0, com.jo0sef.flow.Ui.dp(10.0f));
        return frameLayout;
    }

    /* JADX INFO: Access modifiers changed from: package-private */
    public static /* synthetic */ void lambda$row$2(android.view.View view, android.widget.FrameLayout frameLayout, float f) {
        android.view.ViewGroup.LayoutParams layoutParams = view.getLayoutParams();
        layoutParams.width = java.lang.Math.max(com.jo0sef.flow.Ui.dp(5.0f), (int) (frameLayout.getWidth() * f));
        view.setLayoutParams(layoutParams);
    }

    /* JADX INFO: Access modifiers changed from: package-private */
    /* renamed from: lambda$row$5$com-jo0sef-flow-DownloadsScreen  reason: not valid java name */
    public /* synthetic */ void m16lambda$row$5$comjo0sefflowDownloadsScreen(com.jo0sef.flow.Job job, android.view.View view) {
        menu(job);
    }

    /* JADX INFO: Access modifiers changed from: package-private */
    /* renamed from: lambda$row$6$com-jo0sef-flow-DownloadsScreen  reason: not valid java name */
    public /* synthetic */ void m17lambda$row$6$comjo0sefflowDownloadsScreen(com.jo0sef.flow.Job job, android.view.View view) {
        if (job.state == 2 && job.path != null && new java.io.File(job.path).exists()) {
            com.jo0sef.flow.Actions.open(this.a, new java.io.File(job.path));
        }
    }

    void menu(final com.jo0sef.flow.Job job) {
        final java.io.File file = new java.io.File(job.path == null ? "" : job.path);
        com.jo0sef.flow.Ui.choose(this.a, com.jo0sef.flow.S.cleanTitle(job.name), new java.lang.String[]{com.jo0sef.flow.S.t("Open"), com.jo0sef.flow.S.t("Share"), com.jo0sef.flow.S.t("Save to device"), com.jo0sef.flow.S.t("Show in Files"), com.jo0sef.flow.S.t("Remove from list")}, new com.jo0sef.flow.Ui.Pick() { // from class: com.jo0sef.flow.DownloadsScreen$$ExternalSyntheticLambda0
            @Override // com.jo0sef.flow.Ui.Pick
            public final void on(int i) {
                com.jo0sef.flow.DownloadsScreen.this.m15lambda$menu$7$comjo0sefflowDownloadsScreen(file, job, i);
            }
        });
    }

    /* JADX INFO: Access modifiers changed from: package-private */
    /* renamed from: lambda$menu$7$com-jo0sef-flow-DownloadsScreen  reason: not valid java name */
    public /* synthetic */ void m15lambda$menu$7$comjo0sefflowDownloadsScreen(java.io.File file, com.jo0sef.flow.Job job, int i) {
        if (i == 0) {
            com.jo0sef.flow.Actions.open(this.a, file);
        } else if (i == 1) {
            com.jo0sef.flow.Actions.share(this.a, file);
        } else if (i == 2) {
            com.jo0sef.flow.Actions.saveToDevice(this.a, file);
        } else if (i == 3) {
            this.a.showInFiles(file.getParentFile());
        } else {
            synchronized (com.jo0sef.flow.Mgr.jobs) {
                com.jo0sef.flow.Mgr.jobs.remove(job);
            }
            com.jo0sef.flow.Mgr.persist();
            refresh();
        }
    }
}
