package com.jo0sef.flow;
/* JADX INFO: Access modifiers changed from: package-private */
/* compiled from: More.java */
/* loaded from: classes.dex */
public class ToolsView extends android.widget.FrameLayout {
    final com.jo0sef.flow.MainActivity a;

    /* JADX INFO: Access modifiers changed from: package-private */
    public ToolsView(final com.jo0sef.flow.MainActivity mainActivity) {
        super(mainActivity);
        this.a = mainActivity;
        setBackgroundColor(com.jo0sef.flow.S.bg());
        setClickable(true);
        android.widget.LinearLayout linearLayout = new android.widget.LinearLayout(mainActivity);
        linearLayout.setOrientation(1);
        linearLayout.setPaddingRelative(com.jo0sef.flow.Ui.dp(20.0f), mainActivity.topInset + com.jo0sef.flow.Ui.dp(10.0f), com.jo0sef.flow.Ui.dp(20.0f), mainActivity.bottomInset + com.jo0sef.flow.Ui.dp(20.0f));
        android.widget.LinearLayout linearLayout2 = new android.widget.LinearLayout(mainActivity);
        linearLayout2.setGravity(16);
        linearLayout2.addView(com.jo0sef.flow.Ui.iconBtn(mainActivity, com.jo0sef.flow.R.drawable.ic_back, 44.0f, 24.0f, com.jo0sef.flow.S.accent(), new android.view.View.OnClickListener() { // from class: com.jo0sef.flow.ToolsView$$ExternalSyntheticLambda2
            @Override // android.view.View.OnClickListener
            public final void onClick(android.view.View view) {
                com.jo0sef.flow.ToolsView.this.m129lambda$new$0$comjo0sefflowToolsView(mainActivity, view);
            }
        }));
        linearLayout2.addView(com.jo0sef.flow.Ui.tv(mainActivity, com.jo0sef.flow.S.t("Tools"), 26.0f, true), com.jo0sef.flow.Ui.lpw(1.0f));
        linearLayout.addView(linearLayout2, com.jo0sef.flow.Ui.margins(com.jo0sef.flow.Ui.lp(-1, -2), -8.0f, 0.0f, 0.0f, 14.0f));
        linearLayout.addView(tool(com.jo0sef.flow.R.drawable.ic_download, com.jo0sef.flow.S.l("Convert", "تحويل"), com.jo0sef.flow.S.l("Video to MP4 or audio (M4A)", "فيديو لـ MP4 أو صوت (M4A)"), -16087809, new java.lang.Runnable() { // from class: com.jo0sef.flow.ToolsView$$ExternalSyntheticLambda3
            @Override // java.lang.Runnable
            public final void run() {
                com.jo0sef.flow.ToolsView.this.m130lambda$new$1$comjo0sefflowToolsView();
            }
        }));
        linearLayout.addView(tool(com.jo0sef.flow.R.drawable.ic_music, com.jo0sef.flow.S.l("Ringtone", "نغمة رنين"), com.jo0sef.flow.S.l("Cut 30 seconds and make a ringtone file", "قص 30 ثانية واعمل ملف نغمة"), -51361, new java.lang.Runnable() { // from class: com.jo0sef.flow.ToolsView$$ExternalSyntheticLambda4
            @Override // java.lang.Runnable
            public final void run() {
                com.jo0sef.flow.ToolsView.this.m131lambda$new$2$comjo0sefflowToolsView();
            }
        }));
        linearLayout.addView(tool(com.jo0sef.flow.R.drawable.ic_image, com.jo0sef.flow.S.l("Remove background (people)", "إزالة الخلفية (أشخاص)"), com.jo0sef.flow.S.l("Keeps people only. Objects and animals are not supported.", "بيسيب الأشخاص بس. الأشياء والحيوانات مش مدعومة."), -4236558, new java.lang.Runnable() { // from class: com.jo0sef.flow.ToolsView$$ExternalSyntheticLambda5
            @Override // java.lang.Runnable
            public final void run() {
                com.jo0sef.flow.ToolsView.this.m132lambda$new$3$comjo0sefflowToolsView();
            }
        }));
        addView(linearLayout, new android.widget.FrameLayout.LayoutParams(-1, -1));
    }

    /* JADX INFO: Access modifiers changed from: package-private */
    /* renamed from: lambda$new$0$com-jo0sef-flow-ToolsView  reason: not valid java name */
    public /* synthetic */ void m129lambda$new$0$comjo0sefflowToolsView(com.jo0sef.flow.MainActivity mainActivity, android.view.View view) {
        mainActivity.closeOverlay(this);
    }

    /* JADX INFO: Access modifiers changed from: package-private */
    /* renamed from: lambda$new$2$com-jo0sef-flow-ToolsView  reason: not valid java name */
    public /* synthetic */ void m131lambda$new$2$comjo0sefflowToolsView() {
        pick(3, 1);
    }

    android.view.View tool(int i, java.lang.String str, java.lang.String str2, int i2, final java.lang.Runnable runnable) {
        android.widget.LinearLayout linearLayout = new android.widget.LinearLayout(this.a);
        linearLayout.setGravity(16);
        linearLayout.setPaddingRelative(com.jo0sef.flow.Ui.dp(16.0f), com.jo0sef.flow.Ui.dp(16.0f), com.jo0sef.flow.Ui.dp(16.0f), com.jo0sef.flow.Ui.dp(16.0f));
        com.jo0sef.flow.Ui.glass(linearLayout, 22.0f);
        android.widget.FrameLayout frameLayout = new android.widget.FrameLayout(this.a);
        com.jo0sef.flow.Ui.pill(frameLayout, com.jo0sef.flow.S.alpha(i2, 0.22f), 14.0f);
        frameLayout.addView(com.jo0sef.flow.Ui.icon(this.a, i, 26.0f, i2), new android.widget.FrameLayout.LayoutParams(com.jo0sef.flow.Ui.dp(26.0f), com.jo0sef.flow.Ui.dp(26.0f), 17));
        linearLayout.addView(frameLayout, com.jo0sef.flow.Ui.lp(com.jo0sef.flow.Ui.dp(52.0f), com.jo0sef.flow.Ui.dp(52.0f)));
        android.widget.LinearLayout linearLayout2 = new android.widget.LinearLayout(this.a);
        linearLayout2.setOrientation(1);
        linearLayout2.setPaddingRelative(com.jo0sef.flow.Ui.dp(14.0f), 0, 0, 0);
        linearLayout2.addView(com.jo0sef.flow.Ui.tv(this.a, str, 17.0f, true));
        linearLayout2.addView(com.jo0sef.flow.Ui.tv(this.a, str2, 12.0f, false, com.jo0sef.flow.S.sub()), com.jo0sef.flow.Ui.margins(com.jo0sef.flow.Ui.lp(-2, -2), 0.0f, 4.0f, 0.0f, 0.0f));
        linearLayout.addView(linearLayout2, com.jo0sef.flow.Ui.lpw(1.0f));
        linearLayout.setOnClickListener(new android.view.View.OnClickListener() { // from class: com.jo0sef.flow.ToolsView$$ExternalSyntheticLambda16
            @Override // android.view.View.OnClickListener
            public final void onClick(android.view.View view) {
                runnable.run();
            }
        });
        android.widget.LinearLayout.LayoutParams lp = com.jo0sef.flow.Ui.lp(-1, -2);
        lp.bottomMargin = com.jo0sef.flow.Ui.dp(12.0f);
        linearLayout.setLayoutParams(lp);
        return linearLayout;
    }

    java.util.List<java.io.File> media(int i, int i2) {
        java.util.ArrayList arrayList = new java.util.ArrayList();
        walk(com.jo0sef.flow.S.docs(), arrayList, i, i2, 0);
        java.util.Collections.sort(arrayList, new java.util.Comparator() { // from class: com.jo0sef.flow.ToolsView$$ExternalSyntheticLambda13
            @Override // java.util.Comparator
            public final int compare(java.lang.Object obj, java.lang.Object obj2) {
                int compare;
                compare = java.lang.Long.compare(((java.io.File) obj2).lastModified(), ((java.io.File) obj).lastModified());
                return compare;
            }
        });
        return arrayList.size() > 150 ? arrayList.subList(0, 150) : arrayList;
    }

    void walk(java.io.File file, java.util.List<java.io.File> list, int i, int i2, int i3) {
        java.io.File[] listFiles = file.listFiles();
        if (listFiles == null || i3 > 5) {
            return;
        }
        for (java.io.File file2 : listFiles) {
            if (!file2.getName().startsWith(".")) {
                if (file2.isDirectory()) {
                    walk(file2, list, i, i2, i3 + 1);
                } else {
                    int kind = com.jo0sef.flow.S.kind(file2);
                    if (kind == i || kind == i2) {
                        list.add(file2);
                    }
                }
            }
        }
    }

    void pick(int i, final int i2) {
        final java.util.List<java.io.File> media = media(2, i2 == 1 ? 3 : -1);
        if (media.isEmpty()) {
            com.jo0sef.flow.Ui.alert(this.a, com.jo0sef.flow.S.t("Tools"), com.jo0sef.flow.S.l("No matching files in My Files.", "مفيش ملفات مناسبة في ملفاتي."));
            return;
        }
        int size = media.size();
        java.lang.String[] strArr = new java.lang.String[size];
        for (int i3 = 0; i3 < size; i3++) {
            strArr[i3] = com.jo0sef.flow.S.cleanTitle(media.get(i3).getName());
        }
        com.jo0sef.flow.Ui.choose(this.a, com.jo0sef.flow.S.l("Choose a file", "اختار ملف"), strArr, new com.jo0sef.flow.Ui.Pick() { // from class: com.jo0sef.flow.ToolsView$$ExternalSyntheticLambda0
            @Override // com.jo0sef.flow.Ui.Pick
            public final void on(int i4) {
                com.jo0sef.flow.ToolsView.this.m133lambda$pick$6$comjo0sefflowToolsView(i2, media, i4);
            }
        });
    }

    /* JADX INFO: Access modifiers changed from: package-private */
    /* renamed from: lambda$pick$6$com-jo0sef-flow-ToolsView  reason: not valid java name */
    public /* synthetic */ void m133lambda$pick$6$comjo0sefflowToolsView(int i, java.util.List list, int i2) {
        if (i == 0) {
            extract((java.io.File) list.get(i2));
        } else {
            ringtone((java.io.File) list.get(i2));
        }
    }

    /* JADX INFO: Access modifiers changed from: package-private */
    /* renamed from: pickConvert */
    public void m130lambda$new$1$comjo0sefflowToolsView() {
        final java.util.List<java.io.File> media = media(2, 3);
        if (media.isEmpty()) {
            com.jo0sef.flow.Ui.alert(this.a, com.jo0sef.flow.S.t("Tools"), com.jo0sef.flow.S.l("No matching files in My Files.", "مفيش ملفات مناسبة في ملفاتي."));
            return;
        }
        int size = media.size();
        java.lang.String[] strArr = new java.lang.String[size];
        for (int i = 0; i < size; i++) {
            strArr[i] = com.jo0sef.flow.S.cleanTitle(media.get(i).getName());
        }
        com.jo0sef.flow.Ui.choose(this.a, com.jo0sef.flow.S.l("Choose a file", "اختار ملف"), strArr, new com.jo0sef.flow.Ui.Pick() { // from class: com.jo0sef.flow.ToolsView$$ExternalSyntheticLambda1
            @Override // com.jo0sef.flow.Ui.Pick
            public final void on(int i2) {
                com.jo0sef.flow.ToolsView.this.m136lambda$pickConvert$8$comjo0sefflowToolsView(media, i2);
            }
        });
    }

    /* JADX INFO: Access modifiers changed from: package-private */
    /* renamed from: lambda$pickConvert$8$com-jo0sef-flow-ToolsView  reason: not valid java name */
    public /* synthetic */ void m136lambda$pickConvert$8$comjo0sefflowToolsView(java.util.List list, int i) {
        final java.io.File file = (java.io.File) list.get(i);
        com.jo0sef.flow.Ui.choose(this.a, com.jo0sef.flow.S.l("Convert to", "حوّل إلى"), new java.lang.String[]{"MP4 (" + com.jo0sef.flow.S.l("video", "فيديو") + ")", "M4A (" + com.jo0sef.flow.S.l("audio", "صوت") + ")"}, new com.jo0sef.flow.Ui.Pick() { // from class: com.jo0sef.flow.ToolsView$$ExternalSyntheticLambda14
            @Override // com.jo0sef.flow.Ui.Pick
            public final void on(int i2) {
                com.jo0sef.flow.ToolsView.this.m135lambda$pickConvert$7$comjo0sefflowToolsView(file, i2);
            }
        });
    }

    /* JADX INFO: Access modifiers changed from: package-private */
    /* renamed from: lambda$pickConvert$7$com-jo0sef-flow-ToolsView  reason: not valid java name */
    public /* synthetic */ void m135lambda$pickConvert$7$comjo0sefflowToolsView(java.io.File file, int i) {
        if (i == 0) {
            toMp4(file);
        } else {
            extract(file);
        }
    }

    void toMp4(final java.io.File file) {
        final android.app.AlertDialog busy = com.jo0sef.flow.Ui.busy(this.a, com.jo0sef.flow.S.l("Converting... this can take a while for long videos.", "بحوّل... ممكن ياخد وقت مع الفيديوهات الطويلة."));
        new java.lang.Thread(new java.lang.Runnable() { // from class: com.jo0sef.flow.ToolsView$$ExternalSyntheticLambda20
            @Override // java.lang.Runnable
            public final void run() {
                com.jo0sef.flow.ToolsView.this.m143lambda$toMp4$10$comjo0sefflowToolsView(file, busy);
            }
        }).start();
    }

    /* JADX INFO: Access modifiers changed from: package-private */
    /* renamed from: lambda$toMp4$10$com-jo0sef-flow-ToolsView  reason: not valid java name */
    public /* synthetic */ void m143lambda$toMp4$10$comjo0sefflowToolsView(java.io.File file, final android.app.AlertDialog alertDialog) {
        java.io.File outDir = outDir();
        final java.io.File unique = com.jo0sef.flow.S.unique(outDir, com.jo0sef.flow.S.baseName(file.getName()) + ".mp4");
        final boolean remuxAll = com.jo0sef.flow.Media.remuxAll(file.getAbsolutePath(), unique.getAbsolutePath());
        if (!remuxAll) {
            unique.delete();
            remuxAll = com.jo0sef.flow.Transcoder.toMp4(file.getAbsolutePath(), unique.getAbsolutePath(), com.jo0sef.flow.S.tempDir());
        }
        this.a.runOnUiThread(new java.lang.Runnable() { // from class: com.jo0sef.flow.ToolsView$$ExternalSyntheticLambda19
            @Override // java.lang.Runnable
            public final void run() {
                com.jo0sef.flow.ToolsView.this.m144lambda$toMp4$9$comjo0sefflowToolsView(alertDialog, remuxAll, unique);
            }
        });
    }

    /* JADX INFO: Access modifiers changed from: package-private */
    /* renamed from: lambda$toMp4$9$com-jo0sef-flow-ToolsView  reason: not valid java name */
    public /* synthetic */ void m144lambda$toMp4$9$comjo0sefflowToolsView(android.app.AlertDialog alertDialog, boolean z, java.io.File file) {
        alertDialog.dismiss();
        if (!z) {
            file.delete();
            com.jo0sef.flow.Ui.alert(this.a, com.jo0sef.flow.S.t("Tools"), com.jo0sef.flow.S.l("This phone could not convert the file (its codec is not supported here).", "الموبايل ده معرفش يحوّل الملف (الكودك مش مدعوم عنده)."));
            return;
        }
        com.jo0sef.flow.MainActivity mainActivity = this.a;
        java.lang.String t = com.jo0sef.flow.S.t("Tools");
        com.jo0sef.flow.Ui.alert(mainActivity, t, com.jo0sef.flow.S.l("Saved in the Tools folder in My Files:\n", "اتحفظ في فولدر Tools في ملفاتي:\n") + file.getName());
        this.a.refreshFiles();
    }

    /* JADX INFO: Access modifiers changed from: package-private */
    /* renamed from: pickBg */
    public void m132lambda$new$3$comjo0sefflowToolsView() {
        final java.util.List<java.io.File> arrayList = new java.util.ArrayList<>();
        walk(com.jo0sef.flow.S.docs(), arrayList, 1, 1, 0);
        java.util.Collections.sort(arrayList, new java.util.Comparator() { // from class: com.jo0sef.flow.ToolsView$$ExternalSyntheticLambda17
            @Override // java.util.Comparator
            public final int compare(java.lang.Object obj, java.lang.Object obj2) {
                int compare;
                compare = java.lang.Long.compare(((java.io.File) obj2).lastModified(), ((java.io.File) obj).lastModified());
                return compare;
            }
        });
        if (arrayList.size() > 150) {
            arrayList = arrayList.subList(0, 150);
        }
        if (arrayList.isEmpty()) {
            com.jo0sef.flow.Ui.alert(this.a, com.jo0sef.flow.S.t("Tools"), com.jo0sef.flow.S.l("No images in My Files.", "مفيش صور في ملفاتي."));
            return;
        }
        int size = arrayList.size();
        java.lang.String[] strArr = new java.lang.String[size];
        for (int i = 0; i < size; i++) {
            strArr[i] = com.jo0sef.flow.S.cleanTitle(arrayList.get(i).getName());
        }
        com.jo0sef.flow.Ui.choose(this.a, com.jo0sef.flow.S.l("Choose an image", "اختار صورة"), strArr, new com.jo0sef.flow.Ui.Pick() { // from class: com.jo0sef.flow.ToolsView$$ExternalSyntheticLambda18
            @Override // com.jo0sef.flow.Ui.Pick
            public final void on(int i2) {
                com.jo0sef.flow.ToolsView.this.m134lambda$pickBg$12$comjo0sefflowToolsView(arrayList, i2);
            }
        });
    }

    /* JADX INFO: Access modifiers changed from: package-private */
    /* renamed from: lambda$pickBg$12$com-jo0sef-flow-ToolsView  reason: not valid java name */
    public /* synthetic */ void m134lambda$pickBg$12$comjo0sefflowToolsView(java.util.List list, int i) {
        removeBg((java.io.File) list.get(i));
    }

    void removeBg(final java.io.File file) {
        final android.app.AlertDialog busy = com.jo0sef.flow.Ui.busy(this.a, com.jo0sef.flow.S.l("Removing background...", "بشيل الخلفية..."));
        new java.lang.Thread(new java.lang.Runnable() { // from class: com.jo0sef.flow.ToolsView$$ExternalSyntheticLambda21
            @Override // java.lang.Runnable
            public final void run() {
                com.jo0sef.flow.ToolsView.this.m138lambda$removeBg$14$comjo0sefflowToolsView(file, busy);
            }
        }).start();
    }

    /* JADX INFO: Access modifiers changed from: package-private */
    /* renamed from: lambda$removeBg$14$com-jo0sef-flow-ToolsView  reason: not valid java name */
    public /* synthetic */ void m138lambda$removeBg$14$comjo0sefflowToolsView(java.io.File file, final android.app.AlertDialog alertDialog) {
        java.io.File outDir = outDir();
        final java.io.File unique = com.jo0sef.flow.S.unique(outDir, com.jo0sef.flow.S.baseName(file.getName()) + " cutout.png");
        final int cutPerson = com.jo0sef.flow.Segmenter.cutPerson(this.a, file, unique);
        this.a.runOnUiThread(new java.lang.Runnable() { // from class: com.jo0sef.flow.ToolsView$$ExternalSyntheticLambda8
            @Override // java.lang.Runnable
            public final void run() {
                com.jo0sef.flow.ToolsView.this.m137lambda$removeBg$13$comjo0sefflowToolsView(alertDialog, cutPerson, unique);
            }
        });
    }

    /* JADX INFO: Access modifiers changed from: package-private */
    /* renamed from: lambda$removeBg$13$com-jo0sef-flow-ToolsView  reason: not valid java name */
    public /* synthetic */ void m137lambda$removeBg$13$comjo0sefflowToolsView(android.app.AlertDialog alertDialog, int i, java.io.File file) {
        java.lang.String str;
        java.lang.String str2;
        alertDialog.dismiss();
        if (i == 1) {
            com.jo0sef.flow.MainActivity mainActivity = this.a;
            java.lang.String t = com.jo0sef.flow.S.t("Tools");
            com.jo0sef.flow.Ui.alert(mainActivity, t, com.jo0sef.flow.S.l("Saved in the Tools folder in My Files:\n", "اتحفظ في فولدر Tools في ملفاتي:\n") + file.getName());
            this.a.refreshFiles();
            return;
        }
        file.delete();
        com.jo0sef.flow.MainActivity mainActivity2 = this.a;
        java.lang.String t2 = com.jo0sef.flow.S.t("Tools");
        if (i == 0) {
            str = "No person found in this image. Only people are supported.";
            str2 = "مفيش شخص في الصورة دي. الأشخاص بس هما المدعومين.";
        } else {
            str = "Could not process this image.";
            str2 = "معرفتش أعالج الصورة دي.";
        }
        com.jo0sef.flow.Ui.alert(mainActivity2, t2, com.jo0sef.flow.S.l(str, str2));
    }

    java.io.File outDir() {
        java.io.File file = new java.io.File(com.jo0sef.flow.S.docs(), "Tools");
        file.mkdirs();
        return file;
    }

    void extract(final java.io.File file) {
        final android.app.AlertDialog busy = com.jo0sef.flow.Ui.busy(this.a, com.jo0sef.flow.S.l("Extracting audio...", "بطلّع الصوت..."));
        new java.lang.Thread(new java.lang.Runnable() { // from class: com.jo0sef.flow.ToolsView$$ExternalSyntheticLambda11
            @Override // java.lang.Runnable
            public final void run() {
                com.jo0sef.flow.ToolsView.this.m128lambda$extract$16$comjo0sefflowToolsView(file, busy);
            }
        }).start();
    }

    /* JADX INFO: Access modifiers changed from: package-private */
    /* renamed from: lambda$extract$16$com-jo0sef-flow-ToolsView  reason: not valid java name */
    public /* synthetic */ void m128lambda$extract$16$comjo0sefflowToolsView(java.io.File file, final android.app.AlertDialog alertDialog) {
        java.io.File outDir = outDir();
        final java.io.File unique = com.jo0sef.flow.S.unique(outDir, com.jo0sef.flow.S.baseName(file.getName()) + ".m4a");
        final boolean extractAudio = com.jo0sef.flow.Media.extractAudio(file.getAbsolutePath(), unique.getAbsolutePath());
        this.a.runOnUiThread(new java.lang.Runnable() { // from class: com.jo0sef.flow.ToolsView$$ExternalSyntheticLambda12
            @Override // java.lang.Runnable
            public final void run() {
                com.jo0sef.flow.ToolsView.this.m127lambda$extract$15$comjo0sefflowToolsView(alertDialog, extractAudio, unique);
            }
        });
    }

    /* JADX INFO: Access modifiers changed from: package-private */
    /* renamed from: lambda$extract$15$com-jo0sef-flow-ToolsView  reason: not valid java name */
    public /* synthetic */ void m127lambda$extract$15$comjo0sefflowToolsView(android.app.AlertDialog alertDialog, boolean z, java.io.File file) {
        alertDialog.dismiss();
        if (!z) {
            com.jo0sef.flow.Ui.alert(this.a, com.jo0sef.flow.S.t("Tools"), com.jo0sef.flow.S.l("This file's audio is not AAC, so it can't be extracted without re-encoding.", "صوت الملف ده مش AAC، فمينفعش يتطلّع من غير إعادة ترميز."));
            return;
        }
        com.jo0sef.flow.MainActivity mainActivity = this.a;
        java.lang.String t = com.jo0sef.flow.S.t("Tools");
        com.jo0sef.flow.Ui.alert(mainActivity, t, com.jo0sef.flow.S.l("Saved in the Tools folder in My Files:\n", "اتحفظ في فولدر Tools في ملفاتي:\n") + file.getName());
        this.a.refreshFiles();
    }

    /* JADX WARN: Removed duplicated region for block: B:13:0x0052  */
    /* JADX WARN: Removed duplicated region for block: B:14:0x0055  */
    /*
        Code decompiled incorrectly, please refer to instructions dump.
        To view partially-correct add '--show-bad-code' argument
    */
    void ringtone(final java.io.File r8) {
        /*
            r7 = this;
            android.media.MediaMetadataRetriever r0 = new android.media.MediaMetadataRetriever
            r0.<init>()
            r1 = 0
            java.lang.String r2 = r8.getAbsolutePath()     // Catch: java.lang.Throwable -> L1b java.lang.Exception -> L20
            r0.setDataSource(r2)     // Catch: java.lang.Throwable -> L1b java.lang.Exception -> L20
            r2 = 9
            java.lang.String r2 = r0.extractMetadata(r2)     // Catch: java.lang.Throwable -> L1b java.lang.Exception -> L20
            int r2 = java.lang.Integer.parseInt(r2)     // Catch: java.lang.Throwable -> L1b java.lang.Exception -> L20
            r0.release()     // Catch: java.lang.Exception -> L24
            goto L24
        L1b:
            r8 = move-exception
            r0.release()     // Catch: java.lang.Exception -> L1f
        L1f:
            throw r8
        L20:
            r0.release()     // Catch: java.lang.Exception -> L23
        L23:
            r2 = r1
        L24:
            int r2 = r2 / 1000
            int r2 = r2 + (-30)
            int r0 = java.lang.Math.max(r1, r2)
            android.widget.LinearLayout r2 = new android.widget.LinearLayout
            com.jo0sef.flow.MainActivity r3 = r7.a
            r2.<init>(r3)
            r3 = 1
            r2.setOrientation(r3)
            r4 = 1102053376(0x41b00000, float:22.0)
            int r5 = com.jo0sef.flow.Ui.dp(r4)
            r6 = 1092616192(0x41200000, float:10.0)
            int r6 = com.jo0sef.flow.Ui.dp(r6)
            int r4 = com.jo0sef.flow.Ui.dp(r4)
            r2.setPaddingRelative(r5, r6, r4, r1)
            com.jo0sef.flow.MainActivity r1 = r7.a
            boolean r4 = com.jo0sef.flow.S.light()
            if (r4 == 0) goto L55
            r4 = -16777216(0xffffffffff000000, float:-1.7014118E38)
            goto L56
        L55:
            r4 = -1
        L56:
            java.lang.String r5 = ""
            r6 = 1097859072(0x41700000, float:15.0)
            android.widget.TextView r1 = com.jo0sef.flow.Ui.tv(r1, r5, r6, r3, r4)
            r2.addView(r1)
            android.widget.SeekBar r4 = new android.widget.SeekBar
            com.jo0sef.flow.MainActivity r5 = r7.a
            r4.<init>(r5)
            int r0 = java.lang.Math.max(r3, r0)
            r4.setMax(r0)
            r2.addView(r4)
            com.jo0sef.flow.ToolsView$$ExternalSyntheticLambda9 r0 = new com.jo0sef.flow.ToolsView$$ExternalSyntheticLambda9
            r0.<init>()
            r0.run()
            com.jo0sef.flow.ToolsView$1 r1 = new com.jo0sef.flow.ToolsView$1
            r1.<init>()
            r4.setOnSeekBarChangeListener(r1)
            com.jo0sef.flow.MainActivity r0 = r7.a
            android.app.AlertDialog$Builder r0 = com.jo0sef.flow.Ui.builder(r0)
            java.lang.String r1 = "Ringtone"
            java.lang.String r3 = "نغمة"
            java.lang.String r1 = com.jo0sef.flow.S.l(r1, r3)
            android.app.AlertDialog$Builder r0 = r0.setTitle(r1)
            android.app.AlertDialog$Builder r0 = r0.setView(r2)
            java.lang.String r1 = "Create"
            java.lang.String r2 = "اعمل"
            java.lang.String r1 = com.jo0sef.flow.S.l(r1, r2)
            com.jo0sef.flow.ToolsView$$ExternalSyntheticLambda10 r2 = new com.jo0sef.flow.ToolsView$$ExternalSyntheticLambda10
            r2.<init>()
            android.app.AlertDialog$Builder r8 = r0.setPositiveButton(r1, r2)
            java.lang.String r0 = "Cancel"
            java.lang.String r0 = com.jo0sef.flow.S.t(r0)
            r1 = 0
            android.app.AlertDialog$Builder r8 = r8.setNegativeButton(r0, r1)
            android.app.AlertDialog r8 = r8.create()
            com.jo0sef.flow.Ui.show(r8)
            return
        */
        throw new UnsupportedOperationException("Method not decompiled: com.jo0sef.flow.ToolsView.ringtone(java.io.File):void");
    }

    /* JADX INFO: Access modifiers changed from: package-private */
    /* renamed from: lambda$ringtone$21$com-jo0sef-flow-ToolsView  reason: not valid java name */
    public /* synthetic */ void m142lambda$ringtone$21$comjo0sefflowToolsView(android.widget.SeekBar seekBar, final java.io.File file, android.content.DialogInterface dialogInterface, int i) {
        final android.app.AlertDialog busy = com.jo0sef.flow.Ui.busy(this.a, com.jo0sef.flow.S.l("Creating...", "بعمل..."));
        final int progress = seekBar.getProgress();
        new java.lang.Thread(new java.lang.Runnable() { // from class: com.jo0sef.flow.ToolsView$$ExternalSyntheticLambda6
            @Override // java.lang.Runnable
            public final void run() {
                com.jo0sef.flow.ToolsView.this.m141lambda$ringtone$20$comjo0sefflowToolsView(file, progress, busy);
            }
        }).start();
    }

    /* JADX INFO: Access modifiers changed from: package-private */
    /* renamed from: lambda$ringtone$20$com-jo0sef-flow-ToolsView  reason: not valid java name */
    public /* synthetic */ void m141lambda$ringtone$20$comjo0sefflowToolsView(java.io.File file, int i, final android.app.AlertDialog alertDialog) {
        java.io.File outDir = outDir();
        final java.io.File unique = com.jo0sef.flow.S.unique(outDir, com.jo0sef.flow.S.baseName(file.getName()) + " ringtone.m4a");
        final boolean clipAudio = com.jo0sef.flow.Media.clipAudio(file.getAbsolutePath(), unique.getAbsolutePath(), (double) i, (double) (i + 30));
        this.a.runOnUiThread(new java.lang.Runnable() { // from class: com.jo0sef.flow.ToolsView$$ExternalSyntheticLambda7
            @Override // java.lang.Runnable
            public final void run() {
                com.jo0sef.flow.ToolsView.this.m140lambda$ringtone$19$comjo0sefflowToolsView(alertDialog, clipAudio, unique);
            }
        });
    }

    /* JADX INFO: Access modifiers changed from: package-private */
    /* renamed from: lambda$ringtone$18$com-jo0sef-flow-ToolsView  reason: not valid java name */
    public /* synthetic */ void m139lambda$ringtone$18$comjo0sefflowToolsView(java.io.File file, int i) {
        if (i == 0) {
            com.jo0sef.flow.Actions.share(this.a, file);
        } else {
            com.jo0sef.flow.Actions.saveToDevice(this.a, file);
        }
    }

    /* JADX INFO: Access modifiers changed from: package-private */
    /* renamed from: lambda$ringtone$19$com-jo0sef-flow-ToolsView  reason: not valid java name */
    public /* synthetic */ void m140lambda$ringtone$19$comjo0sefflowToolsView(android.app.AlertDialog alertDialog, boolean z, final java.io.File file) {
        alertDialog.dismiss();
        com.jo0sef.flow.MainActivity mainActivity = this.a;
        if (!z) {
            com.jo0sef.flow.Ui.alert(mainActivity, com.jo0sef.flow.S.t("Tools"), com.jo0sef.flow.S.l("This file's audio is not AAC, so it can't be cut without re-encoding.", "صوت الملف ده مش AAC، فمينفعش يتقطع من غير إعادة ترميز."));
            return;
        }
        mainActivity.refreshFiles();
        com.jo0sef.flow.Ui.choose(this.a, com.jo0sef.flow.S.l("Ringtone saved", "النغمة اتحفظت"), new java.lang.String[]{com.jo0sef.flow.S.t("Share"), com.jo0sef.flow.S.t("Save to device")}, new com.jo0sef.flow.Ui.Pick() { // from class: com.jo0sef.flow.ToolsView$$ExternalSyntheticLambda15
            @Override // com.jo0sef.flow.Ui.Pick
            public final void on(int i) {
                com.jo0sef.flow.ToolsView.this.m139lambda$ringtone$18$comjo0sefflowToolsView(file, i);
            }
        });
    }
}
