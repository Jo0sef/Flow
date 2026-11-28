package com.jo0sef.flow;
/* JADX INFO: Access modifiers changed from: package-private */
/* loaded from: classes.dex */
public class FilesScreen extends com.jo0sef.flow.Screen {
    com.jo0sef.flow.Adp<java.io.File> ad;
    boolean again;
    android.widget.ImageView backBtn;
    android.widget.LinearLayout chips;
    java.io.File dir;
    android.widget.LinearLayout empty;
    android.widget.TextView emptyS;
    android.widget.TextView emptyT;
    int filter;
    boolean loading;
    android.widget.ListView lv;
    java.lang.String query;
    final java.util.Set<java.lang.String> sel;
    android.widget.TextView selBtn;
    boolean selecting;
    java.util.List<java.io.File> shown;
    android.widget.ImageView sortBtn;
    android.widget.TextView title;
    android.widget.ImageView trashBtn;

    /* JADX INFO: Access modifiers changed from: package-private */
    public FilesScreen(com.jo0sef.flow.MainActivity mainActivity) {
        super(mainActivity);
        this.query = "";
        this.sel = new java.util.HashSet();
        this.shown = new java.util.ArrayList();
        this.dir = com.jo0sef.flow.S.docs();
    }

    /* loaded from: classes.dex */
    static class H {
        android.widget.TextView badge;
        android.widget.ImageView check;
        android.widget.ImageView ic;
        android.widget.TextView meta;
        android.widget.ImageView more;
        android.widget.TextView name;
        android.widget.LinearLayout root;
        android.widget.ImageView th;
        android.widget.FrameLayout tile;

        H() {
        }
    }

    @Override // com.jo0sef.flow.Screen
    android.view.View build() {
        android.widget.FrameLayout frameLayout = new android.widget.FrameLayout(this.a);
        android.widget.LinearLayout linearLayout = new android.widget.LinearLayout(this.a);
        linearLayout.setOrientation(1);
        android.widget.LinearLayout linearLayout2 = new android.widget.LinearLayout(this.a);
        linearLayout2.setGravity(16);
        linearLayout2.setPaddingRelative(com.jo0sef.flow.Ui.dp(12.0f), com.jo0sef.flow.Ui.dp(10.0f), com.jo0sef.flow.Ui.dp(8.0f), com.jo0sef.flow.Ui.dp(4.0f));
        android.widget.ImageView iconBtn = com.jo0sef.flow.Ui.iconBtn(this.a, com.jo0sef.flow.R.drawable.ic_back, 44.0f, 24.0f, com.jo0sef.flow.S.accent(), new android.view.View.OnClickListener() { // from class: com.jo0sef.flow.FilesScreen$$ExternalSyntheticLambda30
            @Override // android.view.View.OnClickListener
            public final void onClick(android.view.View view) {
                com.jo0sef.flow.FilesScreen.this.m18lambda$build$0$comjo0sefflowFilesScreen(view);
            }
        });
        this.backBtn = iconBtn;
        linearLayout2.addView(iconBtn);
        android.widget.TextView tv = com.jo0sef.flow.Ui.tv(this.a, "", 28.0f, true);
        this.title = tv;
        tv.setMaxLines(1);
        this.title.setEllipsize(android.text.TextUtils.TruncateAt.END);
        linearLayout2.addView(this.title, com.jo0sef.flow.Ui.lpw(1.0f));
        android.widget.TextView tv2 = com.jo0sef.flow.Ui.tv(this.a, "", 16.0f, true, com.jo0sef.flow.S.accent());
        this.selBtn = tv2;
        tv2.setPaddingRelative(com.jo0sef.flow.Ui.dp(10.0f), com.jo0sef.flow.Ui.dp(8.0f), com.jo0sef.flow.Ui.dp(10.0f), com.jo0sef.flow.Ui.dp(8.0f));
        this.selBtn.setOnClickListener(new android.view.View.OnClickListener() { // from class: com.jo0sef.flow.FilesScreen$$ExternalSyntheticLambda32
            @Override // android.view.View.OnClickListener
            public final void onClick(android.view.View view) {
                com.jo0sef.flow.FilesScreen.this.m19lambda$build$1$comjo0sefflowFilesScreen(view);
            }
        });
        linearLayout2.addView(this.selBtn);
        android.widget.ImageView iconBtn2 = com.jo0sef.flow.Ui.iconBtn(this.a, com.jo0sef.flow.R.drawable.ic_sort, 44.0f, 24.0f, com.jo0sef.flow.S.accent(), new android.view.View.OnClickListener() { // from class: com.jo0sef.flow.FilesScreen$$ExternalSyntheticLambda33
            @Override // android.view.View.OnClickListener
            public final void onClick(android.view.View view) {
                com.jo0sef.flow.FilesScreen.this.m20lambda$build$2$comjo0sefflowFilesScreen(view);
            }
        });
        this.sortBtn = iconBtn2;
        linearLayout2.addView(iconBtn2);
        android.widget.ImageView iconBtn3 = com.jo0sef.flow.Ui.iconBtn(this.a, com.jo0sef.flow.R.drawable.ic_trash, 44.0f, 24.0f, com.jo0sef.flow.S.accent(), new android.view.View.OnClickListener() { // from class: com.jo0sef.flow.FilesScreen$$ExternalSyntheticLambda34
            @Override // android.view.View.OnClickListener
            public final void onClick(android.view.View view) {
                com.jo0sef.flow.FilesScreen.this.m21lambda$build$3$comjo0sefflowFilesScreen(view);
            }
        });
        this.trashBtn = iconBtn3;
        linearLayout2.addView(iconBtn3);
        linearLayout.addView(linearLayout2);
        android.widget.HorizontalScrollView horizontalScrollView = new android.widget.HorizontalScrollView(this.a);
        horizontalScrollView.setHorizontalScrollBarEnabled(false);
        android.widget.LinearLayout linearLayout3 = new android.widget.LinearLayout(this.a);
        linearLayout3.setPaddingRelative(com.jo0sef.flow.Ui.dp(16.0f), com.jo0sef.flow.Ui.dp(6.0f), com.jo0sef.flow.Ui.dp(16.0f), com.jo0sef.flow.Ui.dp(6.0f));
        horizontalScrollView.addView(linearLayout3);
        linearLayout3.addView(action(com.jo0sef.flow.R.drawable.ic_folderadd, com.jo0sef.flow.S.t("New folder"), -10742, new android.view.View.OnClickListener() { // from class: com.jo0sef.flow.FilesScreen$$ExternalSyntheticLambda35
            @Override // android.view.View.OnClickListener
            public final void onClick(android.view.View view) {
                com.jo0sef.flow.FilesScreen.this.m22lambda$build$4$comjo0sefflowFilesScreen(view);
            }
        }));
        linearLayout3.addView(action(com.jo0sef.flow.R.drawable.ic_import, com.jo0sef.flow.S.t("Import files"), -16087809, new android.view.View.OnClickListener() { // from class: com.jo0sef.flow.FilesScreen$$ExternalSyntheticLambda36
            @Override // android.view.View.OnClickListener
            public final void onClick(android.view.View view) {
                com.jo0sef.flow.FilesScreen.this.m23lambda$build$5$comjo0sefflowFilesScreen(view);
            }
        }));
        linearLayout3.addView(action(com.jo0sef.flow.R.drawable.ic_folder, com.jo0sef.flow.S.l("Import folder", "استيراد فولدر"), -10169601, new android.view.View.OnClickListener() { // from class: com.jo0sef.flow.FilesScreen$$ExternalSyntheticLambda37
            @Override // android.view.View.OnClickListener
            public final void onClick(android.view.View view) {
                com.jo0sef.flow.FilesScreen.this.m24lambda$build$6$comjo0sefflowFilesScreen(view);
            }
        }));
        linearLayout3.addView(action(com.jo0sef.flow.R.drawable.ic_image, com.jo0sef.flow.S.t("From Photos"), -51361, new android.view.View.OnClickListener() { // from class: com.jo0sef.flow.FilesScreen$$ExternalSyntheticLambda38
            @Override // android.view.View.OnClickListener
            public final void onClick(android.view.View view) {
                com.jo0sef.flow.FilesScreen.this.m25lambda$build$7$comjo0sefflowFilesScreen(view);
            }
        }));
        linearLayout3.addView(action(com.jo0sef.flow.R.drawable.ic_tools, com.jo0sef.flow.S.t("Tools"), -4236558, new android.view.View.OnClickListener() { // from class: com.jo0sef.flow.FilesScreen$$ExternalSyntheticLambda39
            @Override // android.view.View.OnClickListener
            public final void onClick(android.view.View view) {
                com.jo0sef.flow.FilesScreen.this.m26lambda$build$8$comjo0sefflowFilesScreen(view);
            }
        }));
        linearLayout3.addView(action(com.jo0sef.flow.R.drawable.ic_check, com.jo0sef.flow.S.t("Select"), -13577896, new android.view.View.OnClickListener() { // from class: com.jo0sef.flow.FilesScreen$$ExternalSyntheticLambda40
            @Override // android.view.View.OnClickListener
            public final void onClick(android.view.View view) {
                com.jo0sef.flow.FilesScreen.this.m27lambda$build$9$comjo0sefflowFilesScreen(view);
            }
        }));
        linearLayout.addView(horizontalScrollView);
        android.widget.EditText editText = new android.widget.EditText(this.a);
        editText.setHint(com.jo0sef.flow.S.t("Search"));
        editText.setHintTextColor(com.jo0sef.flow.S.sub());
        editText.setTextColor(com.jo0sef.flow.S.text());
        editText.setTextSize(15.0f);
        editText.setSingleLine(true);
        editText.setPaddingRelative(com.jo0sef.flow.Ui.dp(44.0f), 0, com.jo0sef.flow.Ui.dp(14.0f), 0);
        com.jo0sef.flow.Ui.glass(editText, 16.0f);
        editText.setCompoundDrawablesRelativeWithIntrinsicBounds(tinted(com.jo0sef.flow.R.drawable.ic_search), (android.graphics.drawable.Drawable) null, (android.graphics.drawable.Drawable) null, (android.graphics.drawable.Drawable) null);
        editText.setCompoundDrawablePadding(com.jo0sef.flow.Ui.dp(8.0f));
        editText.setPaddingRelative(com.jo0sef.flow.Ui.dp(14.0f), 0, com.jo0sef.flow.Ui.dp(14.0f), 0);
        editText.setBackground(null);
        com.jo0sef.flow.Ui.glass(editText, 16.0f);
        editText.setGravity(8388627);
        editText.addTextChangedListener(new android.text.TextWatcher() { // from class: com.jo0sef.flow.FilesScreen.1
            @Override // android.text.TextWatcher
            public void beforeTextChanged(java.lang.CharSequence charSequence, int i, int i2, int i3) {
            }

            @Override // android.text.TextWatcher
            public void onTextChanged(java.lang.CharSequence charSequence, int i, int i2, int i3) {
            }

            @Override // android.text.TextWatcher
            public void afterTextChanged(android.text.Editable editable) {
                com.jo0sef.flow.FilesScreen.this.query = editable.toString().trim();
                com.jo0sef.flow.FilesScreen.this.reload();
            }
        });
        linearLayout.addView(editText, com.jo0sef.flow.Ui.margins(com.jo0sef.flow.Ui.lp(-1, com.jo0sef.flow.Ui.dp(46.0f)), 16.0f, 4.0f, 16.0f, 6.0f));
        android.widget.HorizontalScrollView horizontalScrollView2 = new android.widget.HorizontalScrollView(this.a);
        horizontalScrollView2.setHorizontalScrollBarEnabled(false);
        android.widget.LinearLayout linearLayout4 = new android.widget.LinearLayout(this.a);
        this.chips = linearLayout4;
        linearLayout4.setPaddingRelative(com.jo0sef.flow.Ui.dp(16.0f), com.jo0sef.flow.Ui.dp(2.0f), com.jo0sef.flow.Ui.dp(16.0f), com.jo0sef.flow.Ui.dp(6.0f));
        horizontalScrollView2.addView(this.chips);
        linearLayout.addView(horizontalScrollView2);
        android.widget.ListView listView = new android.widget.ListView(this.a);
        this.lv = listView;
        listView.setDivider(null);
        this.lv.setSelector(17170445);
        this.lv.setClipToPadding(false);
        this.lv.setPaddingRelative(com.jo0sef.flow.Ui.dp(16.0f), com.jo0sef.flow.Ui.dp(2.0f), com.jo0sef.flow.Ui.dp(16.0f), com.jo0sef.flow.Ui.dp(8.0f));
        this.lv.setOverScrollMode(2);
        com.jo0sef.flow.Adp<java.io.File> adp = new com.jo0sef.flow.Adp<>(new com.jo0sef.flow.Adp.Fn() { // from class: com.jo0sef.flow.FilesScreen$$ExternalSyntheticLambda31
            @Override // com.jo0sef.flow.Adp.Fn
            public final android.view.View get(java.lang.Object obj, int i, android.view.View view, android.view.ViewGroup viewGroup) {
                return com.jo0sef.flow.FilesScreen.this.row((java.io.File) obj, i, view, viewGroup);
            }
        });
        this.ad = adp;
        this.lv.setAdapter((android.widget.ListAdapter) adp);
        com.jo0sef.flow.Pull pull = new com.jo0sef.flow.Pull(this.lv, new com.jo0sef.flow.FilesScreen$$ExternalSyntheticLambda9(this));
        linearLayout.addView(pull, new android.widget.LinearLayout.LayoutParams(-1, -1));
        frameLayout.addView(linearLayout, new android.widget.FrameLayout.LayoutParams(-1, -1));
        android.widget.LinearLayout linearLayout5 = new android.widget.LinearLayout(this.a);
        this.empty = linearLayout5;
        linearLayout5.setOrientation(1);
        this.empty.setGravity(17);
        this.empty.setPaddingRelative(0, com.jo0sef.flow.Ui.dp(120.0f), 0, 0);
        this.empty.addView(com.jo0sef.flow.Ui.icon(this.a, com.jo0sef.flow.R.drawable.ic_folder, 64.0f, com.jo0sef.flow.S.alpha(com.jo0sef.flow.S.text(), 0.35f)));
        android.widget.TextView tv3 = com.jo0sef.flow.Ui.tv(this.a, "", 18.0f, true);
        this.emptyT = tv3;
        tv3.setPaddingRelative(0, com.jo0sef.flow.Ui.dp(12.0f), 0, 0);
        this.empty.addView(com.jo0sef.flow.Ui.ctr(this.emptyT), com.jo0sef.flow.Ui.lp(-1, -2));
        android.widget.TextView tv4 = com.jo0sef.flow.Ui.tv(this.a, "", 14.0f, false, com.jo0sef.flow.S.sub());
        this.emptyS = tv4;
        tv4.setPaddingRelative(com.jo0sef.flow.Ui.dp(30.0f), com.jo0sef.flow.Ui.dp(4.0f), com.jo0sef.flow.Ui.dp(30.0f), 0);
        this.empty.addView(com.jo0sef.flow.Ui.ctr(this.emptyS), com.jo0sef.flow.Ui.lp(-1, -2));
        this.empty.setClickable(false);
        frameLayout.addView(this.empty, new android.widget.FrameLayout.LayoutParams(-1, -1));
        pull.follow(this.empty);
        updateChips();
        updateBar();
        reload();
        return frameLayout;
    }

    /* JADX INFO: Access modifiers changed from: package-private */
    /* renamed from: lambda$build$0$com-jo0sef-flow-FilesScreen  reason: not valid java name */
    public /* synthetic */ void m18lambda$build$0$comjo0sefflowFilesScreen(android.view.View view) {
        goUp();
    }

    /* JADX INFO: Access modifiers changed from: package-private */
    /* renamed from: lambda$build$1$com-jo0sef-flow-FilesScreen  reason: not valid java name */
    public /* synthetic */ void m19lambda$build$1$comjo0sefflowFilesScreen(android.view.View view) {
        barTapped();
    }

    /* JADX INFO: Access modifiers changed from: package-private */
    /* renamed from: lambda$build$2$com-jo0sef-flow-FilesScreen  reason: not valid java name */
    public /* synthetic */ void m20lambda$build$2$comjo0sefflowFilesScreen(android.view.View view) {
        sortMenu();
    }

    /* JADX INFO: Access modifiers changed from: package-private */
    /* renamed from: lambda$build$3$com-jo0sef-flow-FilesScreen  reason: not valid java name */
    public /* synthetic */ void m21lambda$build$3$comjo0sefflowFilesScreen(android.view.View view) {
        this.a.openTrash();
    }

    /* JADX INFO: Access modifiers changed from: package-private */
    /* renamed from: lambda$build$4$com-jo0sef-flow-FilesScreen  reason: not valid java name */
    public /* synthetic */ void m22lambda$build$4$comjo0sefflowFilesScreen(android.view.View view) {
        newFolder();
    }

    /* JADX INFO: Access modifiers changed from: package-private */
    /* renamed from: lambda$build$5$com-jo0sef-flow-FilesScreen  reason: not valid java name */
    public /* synthetic */ void m23lambda$build$5$comjo0sefflowFilesScreen(android.view.View view) {
        importFiles("*/*");
    }

    /* JADX INFO: Access modifiers changed from: package-private */
    /* renamed from: lambda$build$6$com-jo0sef-flow-FilesScreen  reason: not valid java name */
    public /* synthetic */ void m24lambda$build$6$comjo0sefflowFilesScreen(android.view.View view) {
        importFolder();
    }

    /* JADX INFO: Access modifiers changed from: package-private */
    /* renamed from: lambda$build$7$com-jo0sef-flow-FilesScreen  reason: not valid java name */
    public /* synthetic */ void m25lambda$build$7$comjo0sefflowFilesScreen(android.view.View view) {
        importFiles("image/*,video/*");
    }

    /* JADX INFO: Access modifiers changed from: package-private */
    /* renamed from: lambda$build$8$com-jo0sef-flow-FilesScreen  reason: not valid java name */
    public /* synthetic */ void m26lambda$build$8$comjo0sefflowFilesScreen(android.view.View view) {
        this.a.openTools();
    }

    /* JADX INFO: Access modifiers changed from: package-private */
    /* renamed from: lambda$build$9$com-jo0sef-flow-FilesScreen  reason: not valid java name */
    public /* synthetic */ void m27lambda$build$9$comjo0sefflowFilesScreen(android.view.View view) {
        toggleSelect();
    }

    android.graphics.drawable.Drawable tinted(int i) {
        android.graphics.drawable.Drawable mutate = this.a.getDrawable(i).mutate();
        mutate.setTint(com.jo0sef.flow.S.sub());
        mutate.setBounds(0, 0, com.jo0sef.flow.Ui.dp(20.0f), com.jo0sef.flow.Ui.dp(20.0f));
        return mutate;
    }

    android.view.View action(int i, java.lang.String str, int i2, android.view.View.OnClickListener onClickListener) {
        android.widget.LinearLayout linearLayout = new android.widget.LinearLayout(this.a);
        linearLayout.setOrientation(1);
        linearLayout.setGravity(17);
        com.jo0sef.flow.Ui.glass(linearLayout, 20.0f);
        linearLayout.setPaddingRelative(com.jo0sef.flow.Ui.dp(8.0f), com.jo0sef.flow.Ui.dp(10.0f), com.jo0sef.flow.Ui.dp(8.0f), com.jo0sef.flow.Ui.dp(8.0f));
        linearLayout.addView(com.jo0sef.flow.Ui.icon(this.a, i, 26.0f, i2));
        android.widget.TextView tv = com.jo0sef.flow.Ui.tv(this.a, str, 11.0f, true);
        tv.setGravity(17);
        tv.setPaddingRelative(0, com.jo0sef.flow.Ui.dp(5.0f), 0, 0);
        tv.setMaxLines(1);
        linearLayout.addView(tv);
        linearLayout.setOnClickListener(onClickListener);
        android.widget.LinearLayout.LayoutParams lp = com.jo0sef.flow.Ui.lp(com.jo0sef.flow.Ui.dp(88.0f), com.jo0sef.flow.Ui.dp(76.0f));
        lp.setMarginEnd(com.jo0sef.flow.Ui.dp(10.0f));
        linearLayout.setLayoutParams(lp);
        return linearLayout;
    }

    void updateChips() {
        this.chips.removeAllViews();
        java.lang.String[] strArr = {com.jo0sef.flow.S.t("All"), com.jo0sef.flow.S.t("Folders"), com.jo0sef.flow.S.t("Images"), com.jo0sef.flow.S.t("Video"), com.jo0sef.flow.S.t("Audio"), com.jo0sef.flow.S.t("Documents")};
        final int i = 0;
        while (i < 6) {
            android.widget.TextView chip = com.jo0sef.flow.Ui.chip(this.a, strArr[i], i == this.filter, new android.view.View.OnClickListener() { // from class: com.jo0sef.flow.FilesScreen$$ExternalSyntheticLambda5
                @Override // android.view.View.OnClickListener
                public final void onClick(android.view.View view) {
                    com.jo0sef.flow.FilesScreen.this.m54lambda$updateChips$10$comjo0sefflowFilesScreen(i, view);
                }
            });
            android.widget.LinearLayout.LayoutParams lp = com.jo0sef.flow.Ui.lp(-2, -2);
            lp.setMarginEnd(com.jo0sef.flow.Ui.dp(8.0f));
            this.chips.addView(chip, lp);
            i++;
        }
    }

    /* JADX INFO: Access modifiers changed from: package-private */
    /* renamed from: lambda$updateChips$10$com-jo0sef-flow-FilesScreen  reason: not valid java name */
    public /* synthetic */ void m54lambda$updateChips$10$comjo0sefflowFilesScreen(int i, android.view.View view) {
        this.filter = i;
        updateChips();
        reload();
    }

    @Override // com.jo0sef.flow.Screen
    void onShow() {
        com.jo0sef.flow.Trash.autoPurge();
        if (!this.dir.exists()) {
            this.dir = com.jo0sef.flow.S.docs();
        }
        updateBar();
        reload();
    }

    @Override // com.jo0sef.flow.Screen
    boolean back() {
        if (this.selecting) {
            toggleSelect();
            return true;
        } else if (this.dir.equals(com.jo0sef.flow.S.docs())) {
            return false;
        } else {
            goUp();
            return true;
        }
    }

    /* JADX INFO: Access modifiers changed from: package-private */
    public void goRoot() {
        if (this.dir.equals(com.jo0sef.flow.S.docs())) {
            return;
        }
        this.dir = com.jo0sef.flow.S.docs();
        this.sel.clear();
        updateBar();
        reload();
    }

    void goUp() {
        java.io.File parentFile = this.dir.getParentFile();
        if (parentFile == null || this.dir.equals(com.jo0sef.flow.S.docs())) {
            return;
        }
        this.dir = parentFile;
        this.sel.clear();
        updateBar();
        reload();
    }

    /* JADX INFO: Access modifiers changed from: package-private */
    public void open(java.io.File file) {
        this.dir = file;
        this.sel.clear();
        updateBar();
        reload();
    }

    void updateBar() {
        java.lang.String name;
        java.lang.String str;
        boolean equals = this.dir.equals(com.jo0sef.flow.S.docs());
        android.widget.TextView textView = this.title;
        if (this.selecting) {
            if (this.sel.isEmpty()) {
                str = "Select";
                name = com.jo0sef.flow.S.t(str);
            } else {
                name = com.jo0sef.flow.S.t("Delete") + " (" + this.sel.size() + ")";
            }
        } else if (equals) {
            str = "My Files";
            name = com.jo0sef.flow.S.t(str);
        } else {
            name = this.dir.getName();
        }
        textView.setText(name);
        this.backBtn.setVisibility((equals || this.selecting) ? 8 : 0);
        this.selBtn.setText(this.selecting ? com.jo0sef.flow.S.t("Done ") : "");
        this.selBtn.setVisibility(this.selecting ? 0 : 8);
        this.sortBtn.setVisibility(this.selecting ? 8 : 0);
        this.trashBtn.setVisibility(this.selecting ? 8 : 0);
        android.widget.ImageView imageView = this.trashBtn;
        com.jo0sef.flow.Trash.items().isEmpty();
        imageView.setImageResource(com.jo0sef.flow.R.drawable.ic_trash);
    }

    void toggleSelect() {
        this.selecting = !this.selecting;
        this.sel.clear();
        updateBar();
        this.ad.notifyDataSetChanged();
    }

    void barTapped() {
        if (!this.selecting || this.sel.isEmpty()) {
            toggleSelect();
        } else {
            deleteSelected();
        }
    }

    void deleteSelected() {
        com.jo0sef.flow.MainActivity mainActivity = this.a;
        java.lang.String t = com.jo0sef.flow.S.t("Move to Trash?");
        com.jo0sef.flow.Ui.confirm(mainActivity, t, this.sel.size() + " " + com.jo0sef.flow.S.l("items", "عنصر"), com.jo0sef.flow.S.t("Delete"), new java.lang.Runnable() { // from class: com.jo0sef.flow.FilesScreen$$ExternalSyntheticLambda26
            @Override // java.lang.Runnable
            public final void run() {
                com.jo0sef.flow.FilesScreen.this.m28lambda$deleteSelected$11$comjo0sefflowFilesScreen();
            }
        });
    }

    /* JADX INFO: Access modifiers changed from: package-private */
    /* renamed from: lambda$deleteSelected$11$com-jo0sef-flow-FilesScreen  reason: not valid java name */
    public /* synthetic */ void m28lambda$deleteSelected$11$comjo0sefflowFilesScreen() {
        java.util.Iterator it = new java.util.ArrayList(this.sel).iterator();
        while (it.hasNext()) {
            java.lang.String str = (java.lang.String) it.next();
            if (com.jo0sef.flow.Player.active() && com.jo0sef.flow.Player.path.equals(str)) {
                this.a.stopPlayer();
            }
            com.jo0sef.flow.Trash.put(new java.io.File(str));
        }
        this.sel.clear();
        this.selecting = false;
        updateBar();
        reload();
    }

    /* JADX INFO: Access modifiers changed from: package-private */
    public void reload() {
        if (this.loading) {
            this.again = true;
            return;
        }
        this.loading = true;
        final java.io.File file = this.dir;
        final java.lang.String lowerCase = this.query.toLowerCase(java.util.Locale.ROOT);
        final int i = this.filter;
        final int sortFor = sortFor(file);
        final boolean z = com.jo0sef.flow.S.sp.getBoolean("foldersfirst", true);
        final java.util.Set<java.lang.String> pins = pins();
        new java.lang.Thread(new java.lang.Runnable() { // from class: com.jo0sef.flow.FilesScreen$$ExternalSyntheticLambda10
            @Override // java.lang.Runnable
            public final void run() {
                com.jo0sef.flow.FilesScreen.this.m48lambda$reload$14$comjo0sefflowFilesScreen(file, i, lowerCase, pins, z, sortFor);
            }
        }).start();
    }

    /* JADX INFO: Access modifiers changed from: package-private */
    /* renamed from: lambda$reload$14$com-jo0sef-flow-FilesScreen  reason: not valid java name */
    public /* synthetic */ void m48lambda$reload$14$comjo0sefflowFilesScreen(final java.io.File file, final int i, final java.lang.String str, final java.util.Set set, final boolean z, final int i2) {
        int i3;
        java.io.File[] listFiles = file.listFiles();
        final java.util.ArrayList<java.io.File> arrayList = new java.util.ArrayList();
        if (listFiles != null) {
            for (java.io.File file2 : listFiles) {
                if (!file2.getName().startsWith(".")) {
                    int kind = com.jo0sef.flow.S.kind(file2);
                    if ((i != 1 || kind == 0) && ((i != 2 || kind == 1) && ((i != 3 || kind == 2) && ((i != 4 || kind == 3) && (i != 5 || (kind >= 4 && kind != 0)))))) {
                        i3 = (str.isEmpty() || file2.getName().toLowerCase(java.util.Locale.ROOT).contains(str)) ? 0 : i3 + 1;
                        arrayList.add(file2);
                    }
                }
            }
        }
        final java.util.HashMap hashMap = new java.util.HashMap();
        for (java.io.File file3 : arrayList) {
            long[] jArr = new long[2];
            jArr[0] = file3.lastModified();
            jArr[1] = file3.isDirectory() ? 0L : file3.length();
            hashMap.put(file3, jArr);
        }
        java.util.Collections.sort(arrayList, new java.util.Comparator() { // from class: com.jo0sef.flow.FilesScreen$$ExternalSyntheticLambda11
            @Override // java.util.Comparator
            public final int compare(java.lang.Object obj, java.lang.Object obj2) {
                return com.jo0sef.flow.FilesScreen.lambda$reload$12(set, z, i2, hashMap, (java.io.File) obj, (java.io.File) obj2);
            }
        });
        this.a.runOnUiThread(new java.lang.Runnable() { // from class: com.jo0sef.flow.FilesScreen$$ExternalSyntheticLambda12
            @Override // java.lang.Runnable
            public final void run() {
                com.jo0sef.flow.FilesScreen.this.m47lambda$reload$13$comjo0sefflowFilesScreen(file, arrayList, str, i);
            }
        });
    }

    /* JADX INFO: Access modifiers changed from: package-private */
    public static /* synthetic */ int lambda$reload$12(java.util.Set set, boolean z, int i, java.util.Map map, java.io.File file, java.io.File file2) {
        boolean contains = set.contains(rel(file));
        if (contains != set.contains(rel(file2))) {
            return contains ? -1 : 1;
        }
        boolean isDirectory = file.isDirectory();
        boolean isDirectory2 = file2.isDirectory();
        if (z && isDirectory != isDirectory2) {
            return isDirectory ? -1 : 1;
        } else if (i != 1) {
            if (i != 2) {
                if (i != 3) {
                    if (i != 4) {
                        if (i == 5) {
                            return java.lang.Long.compare(((long[]) map.get(file))[1], ((long[]) map.get(file2))[1]);
                        }
                        return file.getName().compareToIgnoreCase(file2.getName());
                    }
                    return file2.getName().compareToIgnoreCase(file.getName());
                }
                return java.lang.Long.compare(((long[]) map.get(file))[0], ((long[]) map.get(file2))[0]);
            }
            return java.lang.Long.compare(((long[]) map.get(file2))[1], ((long[]) map.get(file))[1]);
        } else {
            return java.lang.Long.compare(((long[]) map.get(file2))[0], ((long[]) map.get(file))[0]);
        }
    }

    /* JADX INFO: Access modifiers changed from: package-private */
    /* renamed from: lambda$reload$13$com-jo0sef-flow-FilesScreen  reason: not valid java name */
    public /* synthetic */ void m47lambda$reload$13$comjo0sefflowFilesScreen(java.io.File file, java.util.List list, java.lang.String str, int i) {
        java.lang.String str2;
        java.lang.String str3;
        this.loading = false;
        if (!file.equals(this.dir)) {
            if (this.again) {
                this.again = false;
                reload();
                return;
            }
            return;
        }
        this.shown = list;
        this.ad.set(list);
        this.empty.setVisibility(list.isEmpty() ? 0 : 8);
        boolean z = (str.isEmpty() && i == 0) ? false : true;
        this.emptyT.setText(z ? com.jo0sef.flow.S.t("Nothing here") : com.jo0sef.flow.S.l("This folder is empty", "الفولدر ده فاضي"));
        android.widget.TextView textView = this.emptyS;
        if (z) {
            str2 = "Try another filter or search.";
            str3 = "جرب فلتر تاني أو بحث تاني.";
        } else {
            str2 = "Import files or download something.";
            str3 = "استورد ملفات أو نزّل حاجة.";
        }
        textView.setText(com.jo0sef.flow.S.l(str2, str3));
        if (this.again) {
            this.again = false;
            reload();
        }
    }

    static java.lang.String sortKey(java.io.File file) {
        return file.getAbsolutePath().equals(com.jo0sef.flow.S.docs().getAbsolutePath()) ? "/" : rel(file);
    }

    /* JADX INFO: Access modifiers changed from: package-private */
    public static int sortFor(java.io.File file) {
        try {
            org.json.JSONObject jSONObject = new org.json.JSONObject(com.jo0sef.flow.S.sp.getString("sortmap", "{}"));
            java.lang.String sortKey = sortKey(file);
            if (jSONObject.has(sortKey)) {
                return jSONObject.getInt(sortKey);
            }
        } catch (java.lang.Exception unused) {
        }
        return com.jo0sef.flow.S.sp.getInt("sortby", 0);
    }

    static void setSortFor(java.io.File file, int i) {
        try {
            org.json.JSONObject jSONObject = new org.json.JSONObject(com.jo0sef.flow.S.sp.getString("sortmap", "{}"));
            jSONObject.put(sortKey(file), i);
            com.jo0sef.flow.S.sp.edit().putString("sortmap", jSONObject.toString()).apply();
        } catch (java.lang.Exception unused) {
        }
    }

    /* JADX INFO: Access modifiers changed from: package-private */
    public static java.lang.String rel(java.io.File file) {
        java.lang.String absolutePath = com.jo0sef.flow.S.docs().getAbsolutePath();
        return file.getAbsolutePath().length() > absolutePath.length() ? file.getAbsolutePath().substring(absolutePath.length() + 1) : file.getName();
    }

    /* JADX INFO: Access modifiers changed from: package-private */
    public static java.util.Set<java.lang.String> pins() {
        java.util.HashSet hashSet = new java.util.HashSet();
        try {
            org.json.JSONArray jSONArray = new org.json.JSONArray(com.jo0sef.flow.S.sp.getString("pins", "[]"));
            for (int i = 0; i < jSONArray.length(); i++) {
                hashSet.add(jSONArray.getString(i));
            }
        } catch (java.lang.Exception unused) {
        }
        return hashSet;
    }

    static void savePins(java.util.Set<java.lang.String> set) {
        com.jo0sef.flow.S.sp.edit().putString("pins", new org.json.JSONArray((java.util.Collection) set).toString()).apply();
    }

    /* JADX INFO: Access modifiers changed from: package-private */
    public android.view.View row(final java.io.File file, int i, android.view.View view, android.view.ViewGroup viewGroup) {
        android.widget.FrameLayout frameLayout;
        com.jo0sef.flow.FilesScreen.H h;
        int i2;
        if (view == null) {
            frameLayout = new android.widget.FrameLayout(this.a);
            frameLayout.setPaddingRelative(0, 0, 0, com.jo0sef.flow.Ui.dp(10.0f));
            frameLayout.setLayoutParams(new android.widget.AbsListView.LayoutParams(-1, -2));
            h = new com.jo0sef.flow.FilesScreen.H();
            h.root = new android.widget.LinearLayout(this.a);
            h.root.setGravity(16);
            h.root.setPaddingRelative(com.jo0sef.flow.Ui.dp(12.0f), com.jo0sef.flow.Ui.dp(10.0f), com.jo0sef.flow.Ui.dp(6.0f), com.jo0sef.flow.Ui.dp(10.0f));
            com.jo0sef.flow.Ui.glass(h.root, 22.0f);
            h.tile = new android.widget.FrameLayout(this.a);
            h.ic = new android.widget.ImageView(this.a);
            h.tile.addView(h.ic, new android.widget.FrameLayout.LayoutParams(com.jo0sef.flow.Ui.dp(26.0f), com.jo0sef.flow.Ui.dp(26.0f), 17));
            h.th = new android.widget.ImageView(this.a);
            h.th.setScaleType(android.widget.ImageView.ScaleType.CENTER_CROP);
            h.th.setClipToOutline(true);
            h.th.setOutlineProvider(new android.view.ViewOutlineProvider() { // from class: com.jo0sef.flow.FilesScreen.2
                @Override // android.view.ViewOutlineProvider
                public void getOutline(android.view.View view2, android.graphics.Outline outline) {
                    outline.setRoundRect(0, 0, view2.getWidth(), view2.getHeight(), com.jo0sef.flow.Ui.dp(14.0f));
                }
            });
            h.tile.addView(h.th, new android.widget.FrameLayout.LayoutParams(-1, -1));
            h.root.addView(h.tile, com.jo0sef.flow.Ui.lp(com.jo0sef.flow.Ui.dp(52.0f), com.jo0sef.flow.Ui.dp(52.0f)));
            android.widget.LinearLayout linearLayout = new android.widget.LinearLayout(this.a);
            linearLayout.setOrientation(1);
            linearLayout.setPaddingRelative(com.jo0sef.flow.Ui.dp(12.0f), 0, com.jo0sef.flow.Ui.dp(4.0f), 0);
            h.name = com.jo0sef.flow.Ui.tv(this.a, "", 15.0f, true);
            h.name.setMaxLines(1);
            h.name.setEllipsize(android.text.TextUtils.TruncateAt.MIDDLE);
            linearLayout.addView(h.name);
            android.widget.LinearLayout linearLayout2 = new android.widget.LinearLayout(this.a);
            linearLayout2.setGravity(16);
            h.badge = com.jo0sef.flow.Ui.tv(this.a, "", 10.0f, true, -1);
            h.badge.setPaddingRelative(com.jo0sef.flow.Ui.dp(8.0f), com.jo0sef.flow.Ui.dp(2.0f), com.jo0sef.flow.Ui.dp(8.0f), com.jo0sef.flow.Ui.dp(2.0f));
            linearLayout2.addView(h.badge, com.jo0sef.flow.Ui.margins(com.jo0sef.flow.Ui.lp(-2, -2), 0.0f, 0.0f, 8.0f, 0.0f));
            h.meta = com.jo0sef.flow.Ui.tv(this.a, "", 12.0f, false, com.jo0sef.flow.S.sub());
            h.meta.setMaxLines(1);
            linearLayout2.addView(h.meta);
            linearLayout.addView(linearLayout2, com.jo0sef.flow.Ui.margins(com.jo0sef.flow.Ui.lp(-2, -2), 0.0f, 5.0f, 0.0f, 0.0f));
            h.root.addView(linearLayout, com.jo0sef.flow.Ui.lpw(1.0f));
            h.more = com.jo0sef.flow.Ui.iconBtn(this.a, com.jo0sef.flow.R.drawable.ic_more, 44.0f, 22.0f, com.jo0sef.flow.S.sub(), null);
            h.root.addView(h.more);
            h.check = com.jo0sef.flow.Ui.icon(this.a, com.jo0sef.flow.R.drawable.ic_check, 24.0f, -1);
            h.root.addView(h.check);
            frameLayout.addView(h.root);
            frameLayout.setTag(h);
        } else {
            frameLayout = (android.widget.FrameLayout) view;
            h = (com.jo0sef.flow.FilesScreen.H) frameLayout.getTag();
        }
        int kind = com.jo0sef.flow.S.kind(file);
        int kindColor = kindColor(kind);
        com.jo0sef.flow.Ui.pill(h.tile, com.jo0sef.flow.S.alpha(kindColor, 0.22f), 14.0f);
        h.ic.setImageResource(new int[]{com.jo0sef.flow.R.drawable.ic_folder, com.jo0sef.flow.R.drawable.ic_image, com.jo0sef.flow.R.drawable.ic_movie, com.jo0sef.flow.R.drawable.ic_music, com.jo0sef.flow.R.drawable.ic_doc, com.jo0sef.flow.R.drawable.ic_doc, com.jo0sef.flow.R.drawable.ic_doc}[kind]);
        h.ic.setColorFilter(kindColor);
        h.th.setImageDrawable(null);
        h.th.setTag(null);
        if (kind >= 1 && kind <= 3) {
            com.jo0sef.flow.Thumbs.into(h.th, file, kind);
        }
        boolean contains = pins().contains(rel(file));
        h.name.setText(com.jo0sef.flow.S.cleanTitle(file.getName()));
        h.badge.setText(new java.lang.String[]{com.jo0sef.flow.S.t("Folder"), com.jo0sef.flow.S.t("Image"), com.jo0sef.flow.S.t("Video"), com.jo0sef.flow.S.t("Audio"), com.jo0sef.flow.S.t("Document"), com.jo0sef.flow.S.l("Archive", "أرشيف"), com.jo0sef.flow.S.t("File")}[kind]);
        com.jo0sef.flow.Ui.pill(h.badge, com.jo0sef.flow.S.alpha(kindColor, 0.9f), 8.0f);
        if (kind == 0) {
            java.lang.String[] list = file.list();
            if (list != null) {
                i2 = 0;
                for (java.lang.String str : list) {
                    if (!str.startsWith(".")) {
                        i2++;
                    }
                }
            } else {
                i2 = 0;
            }
            android.widget.TextView textView = h.meta;
            java.lang.StringBuilder sb = new java.lang.StringBuilder();
            sb.append(i2);
            sb.append(" ");
            sb.append(com.jo0sef.flow.S.l(i2 == 1 ? "item" : "items", "عنصر"));
            sb.append(contains ? "  ·  " + com.jo0sef.flow.S.l("Pinned", "مثبّت") : "");
            textView.setText(sb.toString());
        } else {
            android.widget.TextView textView2 = h.meta;
            java.lang.StringBuilder sb2 = new java.lang.StringBuilder();
            sb2.append(com.jo0sef.flow.S.size(file.length()));
            sb2.append("  ·  ");
            sb2.append(java.text.DateFormat.getDateInstance(2, com.jo0sef.flow.S.isAr() ? new java.util.Locale("ar", "EG") : java.util.Locale.US).format(new java.util.Date(file.lastModified())));
            sb2.append(contains ? "  ·  " + com.jo0sef.flow.S.l("Pinned", "مثبّت") : "");
            textView2.setText(sb2.toString());
        }
        boolean contains2 = this.sel.contains(file.getAbsolutePath());
        h.more.setVisibility(this.selecting ? 8 : 0);
        h.check.setVisibility(this.selecting ? 0 : 8);
        com.jo0sef.flow.Ui.pill(h.check, contains2 ? com.jo0sef.flow.S.accent() : com.jo0sef.flow.S.alpha(com.jo0sef.flow.S.text(), 0.15f), 12.0f);
        h.check.setColorFilter(contains2 ? -1 : 0);
        h.check.setPaddingRelative(com.jo0sef.flow.Ui.dp(3.0f), com.jo0sef.flow.Ui.dp(3.0f), com.jo0sef.flow.Ui.dp(3.0f), com.jo0sef.flow.Ui.dp(3.0f));
        h.more.setOnClickListener(new android.view.View.OnClickListener() { // from class: com.jo0sef.flow.FilesScreen$$ExternalSyntheticLambda27
            @Override // android.view.View.OnClickListener
            public final void onClick(android.view.View view2) {
                com.jo0sef.flow.FilesScreen.this.m50lambda$row$15$comjo0sefflowFilesScreen(file, view2);
            }
        });
        h.root.setOnClickListener(new android.view.View.OnClickListener() { // from class: com.jo0sef.flow.FilesScreen$$ExternalSyntheticLambda28
            @Override // android.view.View.OnClickListener
            public final void onClick(android.view.View view2) {
                com.jo0sef.flow.FilesScreen.this.m51lambda$row$16$comjo0sefflowFilesScreen(file, view2);
            }
        });
        h.root.setOnLongClickListener(new android.view.View.OnLongClickListener() { // from class: com.jo0sef.flow.FilesScreen$$ExternalSyntheticLambda29
            @Override // android.view.View.OnLongClickListener
            public final boolean onLongClick(android.view.View view2) {
                return com.jo0sef.flow.FilesScreen.this.m52lambda$row$17$comjo0sefflowFilesScreen(file, view2);
            }
        });
        return frameLayout;
    }

    /* JADX INFO: Access modifiers changed from: package-private */
    /* renamed from: lambda$row$15$com-jo0sef-flow-FilesScreen  reason: not valid java name */
    public /* synthetic */ void m50lambda$row$15$comjo0sefflowFilesScreen(java.io.File file, android.view.View view) {
        menu(file);
    }

    /* JADX INFO: Access modifiers changed from: package-private */
    /* renamed from: lambda$row$16$com-jo0sef-flow-FilesScreen  reason: not valid java name */
    public /* synthetic */ void m51lambda$row$16$comjo0sefflowFilesScreen(java.io.File file, android.view.View view) {
        tap(file);
    }

    /* JADX INFO: Access modifiers changed from: package-private */
    /* renamed from: lambda$row$17$com-jo0sef-flow-FilesScreen  reason: not valid java name */
    public /* synthetic */ boolean m52lambda$row$17$comjo0sefflowFilesScreen(java.io.File file, android.view.View view) {
        if (this.selecting) {
            return true;
        }
        toggleSelect();
        this.sel.add(file.getAbsolutePath());
        updateBar();
        this.ad.notifyDataSetChanged();
        return true;
    }

    void tap(java.io.File file) {
        if (!this.selecting) {
            if (file.isDirectory()) {
                open(file);
                return;
            } else {
                com.jo0sef.flow.Actions.open(this.a, file);
                return;
            }
        }
        java.lang.String absolutePath = file.getAbsolutePath();
        if (!this.sel.remove(absolutePath)) {
            this.sel.add(absolutePath);
        }
        updateBar();
        this.ad.notifyDataSetChanged();
    }

    void menu(final java.io.File file) {
        java.lang.String str;
        java.lang.String str2;
        boolean isDirectory = file.isDirectory();
        boolean contains = pins().contains(rel(file));
        java.util.ArrayList arrayList = new java.util.ArrayList();
        final java.util.ArrayList arrayList2 = new java.util.ArrayList();
        if (!isDirectory) {
            arrayList.add(com.jo0sef.flow.S.t("Open"));
            arrayList2.add(new java.lang.Runnable() { // from class: com.jo0sef.flow.FilesScreen$$ExternalSyntheticLambda17
                @Override // java.lang.Runnable
                public final void run() {
                    com.jo0sef.flow.FilesScreen.this.m37lambda$menu$18$comjo0sefflowFilesScreen(file);
                }
            });
        }
        arrayList.add(com.jo0sef.flow.S.t("Rename"));
        arrayList2.add(new java.lang.Runnable() { // from class: com.jo0sef.flow.FilesScreen$$ExternalSyntheticLambda18
            @Override // java.lang.Runnable
            public final void run() {
                com.jo0sef.flow.FilesScreen.this.m38lambda$menu$19$comjo0sefflowFilesScreen(file);
            }
        });
        arrayList.add(com.jo0sef.flow.S.t("Move to"));
        arrayList2.add(new java.lang.Runnable() { // from class: com.jo0sef.flow.FilesScreen$$ExternalSyntheticLambda19
            @Override // java.lang.Runnable
            public final void run() {
                com.jo0sef.flow.FilesScreen.this.m39lambda$menu$20$comjo0sefflowFilesScreen(file);
            }
        });
        if (contains) {
            str = "Unpin";
            str2 = "إلغاء التثبيت";
        } else {
            str = "Pin to top";
            str2 = "تثبيت في الأول";
        }
        arrayList.add(com.jo0sef.flow.S.l(str, str2));
        arrayList2.add(new java.lang.Runnable() { // from class: com.jo0sef.flow.FilesScreen$$ExternalSyntheticLambda20
            @Override // java.lang.Runnable
            public final void run() {
                com.jo0sef.flow.FilesScreen.this.m40lambda$menu$21$comjo0sefflowFilesScreen(file);
            }
        });
        if (!isDirectory) {
            arrayList.add(com.jo0sef.flow.S.t("Share"));
            arrayList2.add(new java.lang.Runnable() { // from class: com.jo0sef.flow.FilesScreen$$ExternalSyntheticLambda21
                @Override // java.lang.Runnable
                public final void run() {
                    com.jo0sef.flow.FilesScreen.this.m41lambda$menu$22$comjo0sefflowFilesScreen(file);
                }
            });
            arrayList.add(com.jo0sef.flow.S.t("Save to device"));
            arrayList2.add(new java.lang.Runnable() { // from class: com.jo0sef.flow.FilesScreen$$ExternalSyntheticLambda22
                @Override // java.lang.Runnable
                public final void run() {
                    com.jo0sef.flow.FilesScreen.this.m42lambda$menu$23$comjo0sefflowFilesScreen(file);
                }
            });
        }
        if (com.jo0sef.flow.S.kind(file) == 3) {
            arrayList.add(com.jo0sef.flow.S.l("Fetch cover for this song", "هات غلاف الأغنية دي"));
            arrayList2.add(new java.lang.Runnable() { // from class: com.jo0sef.flow.FilesScreen$$ExternalSyntheticLambda23
                @Override // java.lang.Runnable
                public final void run() {
                    com.jo0sef.flow.FilesScreen.this.m43lambda$menu$24$comjo0sefflowFilesScreen(file);
                }
            });
        }
        arrayList.add(com.jo0sef.flow.S.t("Delete"));
        arrayList2.add(new java.lang.Runnable() { // from class: com.jo0sef.flow.FilesScreen$$ExternalSyntheticLambda24
            @Override // java.lang.Runnable
            public final void run() {
                com.jo0sef.flow.FilesScreen.this.m44lambda$menu$25$comjo0sefflowFilesScreen(file);
            }
        });
        com.jo0sef.flow.Ui.choose(this.a, com.jo0sef.flow.S.cleanTitle(file.getName()), (java.lang.String[]) arrayList.toArray(new java.lang.String[0]), new com.jo0sef.flow.Ui.Pick() { // from class: com.jo0sef.flow.FilesScreen$$ExternalSyntheticLambda25
            @Override // com.jo0sef.flow.Ui.Pick
            public final void on(int i) {
                ((java.lang.Runnable) arrayList2.get(i)).run();
            }
        });
    }

    /* JADX INFO: Access modifiers changed from: package-private */
    /* renamed from: lambda$menu$18$com-jo0sef-flow-FilesScreen  reason: not valid java name */
    public /* synthetic */ void m37lambda$menu$18$comjo0sefflowFilesScreen(java.io.File file) {
        com.jo0sef.flow.Actions.open(this.a, file);
    }

    /* JADX INFO: Access modifiers changed from: package-private */
    /* renamed from: lambda$menu$21$com-jo0sef-flow-FilesScreen  reason: not valid java name */
    public /* synthetic */ void m40lambda$menu$21$comjo0sefflowFilesScreen(java.io.File file) {
        java.util.Set<java.lang.String> pins = pins();
        if (!pins.remove(rel(file))) {
            pins.add(rel(file));
        }
        savePins(pins);
        reload();
    }

    /* JADX INFO: Access modifiers changed from: package-private */
    /* renamed from: lambda$menu$22$com-jo0sef-flow-FilesScreen  reason: not valid java name */
    public /* synthetic */ void m41lambda$menu$22$comjo0sefflowFilesScreen(java.io.File file) {
        com.jo0sef.flow.Actions.share(this.a, file);
    }

    /* JADX INFO: Access modifiers changed from: package-private */
    /* renamed from: lambda$menu$23$com-jo0sef-flow-FilesScreen  reason: not valid java name */
    public /* synthetic */ void m42lambda$menu$23$comjo0sefflowFilesScreen(java.io.File file) {
        com.jo0sef.flow.Actions.saveToDevice(this.a, file);
    }

    /* JADX INFO: Access modifiers changed from: package-private */
    /* renamed from: lambda$menu$24$com-jo0sef-flow-FilesScreen  reason: not valid java name */
    public /* synthetic */ void m43lambda$menu$24$comjo0sefflowFilesScreen(java.io.File file) {
        fetchCovers(java.util.Collections.singletonList(file));
    }

    /* JADX INFO: Access modifiers changed from: package-private */
    /* renamed from: lambda$menu$25$com-jo0sef-flow-FilesScreen  reason: not valid java name */
    public /* synthetic */ void m44lambda$menu$25$comjo0sefflowFilesScreen(java.io.File file) {
        com.jo0sef.flow.Actions.moveToTrash(this.a, file, new com.jo0sef.flow.FilesScreen$$ExternalSyntheticLambda9(this));
    }

    /* JADX INFO: Access modifiers changed from: package-private */
    /* renamed from: rename */
    public void m38lambda$menu$19$comjo0sefflowFilesScreen(final java.io.File file) {
        com.jo0sef.flow.Ui.input(this.a, com.jo0sef.flow.S.t("Rename"), file.getName(), com.jo0sef.flow.S.t("Rename"), new com.jo0sef.flow.Ui.Text() { // from class: com.jo0sef.flow.FilesScreen$$ExternalSyntheticLambda41
            @Override // com.jo0sef.flow.Ui.Text
            public final void on(java.lang.String str) {
                com.jo0sef.flow.FilesScreen.this.m49lambda$rename$27$comjo0sefflowFilesScreen(file, str);
            }
        });
    }

    /* JADX INFO: Access modifiers changed from: package-private */
    /* renamed from: lambda$rename$27$com-jo0sef-flow-FilesScreen  reason: not valid java name */
    public /* synthetic */ void m49lambda$rename$27$comjo0sefflowFilesScreen(java.io.File file, java.lang.String str) {
        if (str.isEmpty() || str.contains("/")) {
            return;
        }
        java.io.File file2 = new java.io.File(file.getParentFile(), str);
        if (file2.exists()) {
            com.jo0sef.flow.Ui.toast(this.a, com.jo0sef.flow.S.l("That name is taken", "الاسم ده مستخدم"));
            return;
        }
        if (!file.renameTo(file2)) {
            com.jo0sef.flow.Ui.toast(this.a, com.jo0sef.flow.S.t("Could not complete that."));
        }
        reload();
    }

    /* JADX INFO: Access modifiers changed from: package-private */
    /* renamed from: lambda$newFolder$28$com-jo0sef-flow-FilesScreen  reason: not valid java name */
    public /* synthetic */ void m46lambda$newFolder$28$comjo0sefflowFilesScreen(java.lang.String str) {
        if (str.isEmpty() || str.contains("/")) {
            return;
        }
        java.io.File file = new java.io.File(this.dir, str);
        if (file.exists() || !file.mkdirs()) {
            com.jo0sef.flow.Ui.toast(this.a, com.jo0sef.flow.S.t("Could not complete that."));
        }
        reload();
    }

    void newFolder() {
        com.jo0sef.flow.Ui.input(this.a, com.jo0sef.flow.S.t("New folder"), "", com.jo0sef.flow.S.t("Create"), new com.jo0sef.flow.Ui.Text() { // from class: com.jo0sef.flow.FilesScreen$$ExternalSyntheticLambda0
            @Override // com.jo0sef.flow.Ui.Text
            public final void on(java.lang.String str) {
                com.jo0sef.flow.FilesScreen.this.m46lambda$newFolder$28$comjo0sefflowFilesScreen(str);
            }
        });
    }

    /* JADX INFO: Access modifiers changed from: package-private */
    /* renamed from: moveTo */
    public void m39lambda$menu$20$comjo0sefflowFilesScreen(final java.io.File file) {
        java.util.ArrayList arrayList = new java.util.ArrayList();
        arrayList.add(com.jo0sef.flow.S.docs());
        collect(com.jo0sef.flow.S.docs(), arrayList, 0);
        java.util.ArrayList arrayList2 = new java.util.ArrayList();
        final java.util.ArrayList arrayList3 = new java.util.ArrayList();
        for (java.io.File file2 : arrayList) {
            if (!file2.equals(file.getParentFile()) && (!file.isDirectory() || !file2.getAbsolutePath().startsWith(file.getAbsolutePath()))) {
                arrayList3.add(file2);
                arrayList2.add(file2.equals(com.jo0sef.flow.S.docs()) ? com.jo0sef.flow.S.t("My Files") : rel(file2));
            }
        }
        if (arrayList3.isEmpty()) {
            com.jo0sef.flow.Ui.toast(this.a, com.jo0sef.flow.S.l("No other folder", "مفيش فولدر تاني"));
        } else {
            com.jo0sef.flow.Ui.choose(this.a, com.jo0sef.flow.S.t("Move to"), (java.lang.String[]) arrayList2.toArray(new java.lang.String[0]), new com.jo0sef.flow.Ui.Pick() { // from class: com.jo0sef.flow.FilesScreen$$ExternalSyntheticLambda14
                @Override // com.jo0sef.flow.Ui.Pick
                public final void on(int i) {
                    com.jo0sef.flow.FilesScreen.this.m45lambda$moveTo$29$comjo0sefflowFilesScreen(arrayList3, file, i);
                }
            });
        }
    }

    /* JADX INFO: Access modifiers changed from: package-private */
    /* renamed from: lambda$moveTo$29$com-jo0sef-flow-FilesScreen  reason: not valid java name */
    public /* synthetic */ void m45lambda$moveTo$29$comjo0sefflowFilesScreen(java.util.List list, java.io.File file, int i) {
        if (!file.renameTo(com.jo0sef.flow.S.unique((java.io.File) list.get(i), file.getName()))) {
            com.jo0sef.flow.Ui.toast(this.a, com.jo0sef.flow.S.t("Could not complete that."));
        }
        reload();
    }

    void collect(java.io.File file, java.util.List<java.io.File> list, int i) {
        java.io.File[] listFiles = file.listFiles();
        if (listFiles == null || i > 4) {
            return;
        }
        for (java.io.File file2 : listFiles) {
            if (file2.isDirectory() && !file2.getName().startsWith(".")) {
                list.add(file2);
                collect(file2, list, i + 1);
            }
        }
    }

    void importFiles(java.lang.String str) {
        final java.io.File file = this.dir;
        this.a.pickFiles(str, new com.jo0sef.flow.MainActivity.UriCb() { // from class: com.jo0sef.flow.FilesScreen$$ExternalSyntheticLambda15
            @Override // com.jo0sef.flow.MainActivity.UriCb
            public final void on(java.util.List list) {
                com.jo0sef.flow.FilesScreen.this.m33lambda$importFiles$32$comjo0sefflowFilesScreen(file, list);
            }
        });
    }

    /* JADX INFO: Access modifiers changed from: package-private */
    /* renamed from: lambda$importFiles$32$com-jo0sef-flow-FilesScreen  reason: not valid java name */
    public /* synthetic */ void m33lambda$importFiles$32$comjo0sefflowFilesScreen(final java.io.File file, final java.util.List list) {
        final android.app.AlertDialog busy = com.jo0sef.flow.Ui.busy(this.a, com.jo0sef.flow.S.l("Importing...", "بستورد..."));
        new java.lang.Thread(new java.lang.Runnable() { // from class: com.jo0sef.flow.FilesScreen$$ExternalSyntheticLambda8
            @Override // java.lang.Runnable
            public final void run() {
                com.jo0sef.flow.FilesScreen.this.m32lambda$importFiles$31$comjo0sefflowFilesScreen(list, file, busy);
            }
        }).start();
    }

    /* JADX INFO: Access modifiers changed from: package-private */
    /* renamed from: lambda$importFiles$31$com-jo0sef-flow-FilesScreen  reason: not valid java name */
    public /* synthetic */ void m32lambda$importFiles$31$comjo0sefflowFilesScreen(java.util.List list, java.io.File file, final android.app.AlertDialog alertDialog) {
        int columnIndex;
        java.util.Iterator it = list.iterator();
        final int i = 0;
        while (it.hasNext()) {
            android.net.Uri uri = (android.net.Uri) it.next();
            try {
                java.lang.String str = "import";
                android.database.Cursor query = this.a.getContentResolver().query(uri, null, null, null, null);
                if (query != null) {
                    if (query.moveToFirst() && (columnIndex = query.getColumnIndex("_display_name")) >= 0) {
                        str = query.getString(columnIndex);
                    }
                    query.close();
                }
                java.io.File unique = com.jo0sef.flow.S.unique(file, com.jo0sef.flow.S.safeName(str));
                java.io.InputStream openInputStream = this.a.getContentResolver().openInputStream(uri);
                java.io.FileOutputStream fileOutputStream = new java.io.FileOutputStream(unique);
                byte[] bArr = new byte[65536];
                while (true) {
                    int read = openInputStream.read(bArr);
                    if (read <= 0) {
                        break;
                    }
                    fileOutputStream.write(bArr, 0, read);
                }
                openInputStream.close();
                fileOutputStream.close();
                i++;
            } catch (java.lang.Exception unused) {
            }
        }
        this.a.runOnUiThread(new java.lang.Runnable() { // from class: com.jo0sef.flow.FilesScreen$$ExternalSyntheticLambda1
            @Override // java.lang.Runnable
            public final void run() {
                com.jo0sef.flow.FilesScreen.this.m31lambda$importFiles$30$comjo0sefflowFilesScreen(alertDialog, i);
            }
        });
    }

    /* JADX INFO: Access modifiers changed from: package-private */
    /* renamed from: lambda$importFiles$30$com-jo0sef-flow-FilesScreen  reason: not valid java name */
    public /* synthetic */ void m31lambda$importFiles$30$comjo0sefflowFilesScreen(android.app.AlertDialog alertDialog, int i) {
        alertDialog.dismiss();
        com.jo0sef.flow.MainActivity mainActivity = this.a;
        com.jo0sef.flow.Ui.toast(mainActivity, com.jo0sef.flow.S.l("Imported ", "اتستورد ") + i);
        reload();
    }

    void importFolder() {
        final java.io.File file = this.dir;
        this.a.pickFolder(new com.jo0sef.flow.MainActivity.UriCb() { // from class: com.jo0sef.flow.FilesScreen$$ExternalSyntheticLambda13
            @Override // com.jo0sef.flow.MainActivity.UriCb
            public final void on(java.util.List list) {
                com.jo0sef.flow.FilesScreen.this.m36lambda$importFolder$35$comjo0sefflowFilesScreen(file, list);
            }
        });
    }

    /* JADX INFO: Access modifiers changed from: package-private */
    /* renamed from: lambda$importFolder$35$com-jo0sef-flow-FilesScreen  reason: not valid java name */
    public /* synthetic */ void m36lambda$importFolder$35$comjo0sefflowFilesScreen(final java.io.File file, java.util.List list) {
        final android.net.Uri uri = (android.net.Uri) list.get(0);
        final android.app.AlertDialog busy = com.jo0sef.flow.Ui.busy(this.a, com.jo0sef.flow.S.l("Importing...", "بستورد..."));
        new java.lang.Thread(new java.lang.Runnable() { // from class: com.jo0sef.flow.FilesScreen$$ExternalSyntheticLambda42
            @Override // java.lang.Runnable
            public final void run() {
                com.jo0sef.flow.FilesScreen.this.m35lambda$importFolder$34$comjo0sefflowFilesScreen(uri, file, busy);
            }
        }).start();
    }

    /* JADX INFO: Access modifiers changed from: package-private */
    /* renamed from: lambda$importFolder$34$com-jo0sef-flow-FilesScreen  reason: not valid java name */
    public /* synthetic */ void m35lambda$importFolder$34$comjo0sefflowFilesScreen(android.net.Uri uri, java.io.File file, final android.app.AlertDialog alertDialog) {
        final int i;
        try {
            java.lang.String treeDocumentId = android.provider.DocumentsContract.getTreeDocumentId(uri);
            java.lang.String substring = treeDocumentId.contains(":") ? treeDocumentId.substring(treeDocumentId.lastIndexOf(58) + 1) : treeDocumentId;
            if (substring.contains("/")) {
                substring = substring.substring(substring.lastIndexOf(47) + 1);
            }
            if (substring.isEmpty()) {
                substring = "Folder";
            }
            java.io.File unique = com.jo0sef.flow.S.unique(file, com.jo0sef.flow.S.safeName(substring));
            unique.mkdirs();
            i = com.jo0sef.flow.S.copyTree(this.a.getContentResolver(), uri, treeDocumentId, unique);
        } catch (java.lang.Throwable unused) {
            i = 0;
        }
        this.a.runOnUiThread(new java.lang.Runnable() { // from class: com.jo0sef.flow.FilesScreen$$ExternalSyntheticLambda16
            @Override // java.lang.Runnable
            public final void run() {
                com.jo0sef.flow.FilesScreen.this.m34lambda$importFolder$33$comjo0sefflowFilesScreen(alertDialog, i);
            }
        });
    }

    /* JADX INFO: Access modifiers changed from: package-private */
    /* renamed from: lambda$importFolder$33$com-jo0sef-flow-FilesScreen  reason: not valid java name */
    public /* synthetic */ void m34lambda$importFolder$33$comjo0sefflowFilesScreen(android.app.AlertDialog alertDialog, int i) {
        alertDialog.dismiss();
        com.jo0sef.flow.MainActivity mainActivity = this.a;
        com.jo0sef.flow.Ui.toast(mainActivity, com.jo0sef.flow.S.l("Imported ", "اتستورد ") + i);
        reload();
    }

    void sortMenu() {
        java.lang.StringBuilder sb;
        java.lang.String str;
        int sortFor = sortFor(this.dir);
        java.lang.String[] strArr = {com.jo0sef.flow.S.t("A to Z"), com.jo0sef.flow.S.t("Z to A"), com.jo0sef.flow.S.t("Newest first"), com.jo0sef.flow.S.t("Oldest first (newest at the end)"), com.jo0sef.flow.S.t("Largest first"), com.jo0sef.flow.S.t("Smallest first"), com.jo0sef.flow.S.t("Fetch missing covers")};
        final int[] iArr = {0, 4, 1, 3, 2, 5};
        java.lang.String[] strArr2 = new java.lang.String[7];
        int i = 0;
        while (i < 7) {
            java.lang.StringBuilder sb2 = new java.lang.StringBuilder();
            java.lang.String str2 = "";
            sb2.append((i >= 6 || iArr[i] != sortFor) ? i < 6 ? "     " : "" : "✓  ");
            if (i < 2) {
                sb = new java.lang.StringBuilder();
                str = "Name";
            } else if (i < 4) {
                sb = new java.lang.StringBuilder();
                str = "Date added";
            } else if (i < 6) {
                sb = new java.lang.StringBuilder();
                str = "Size";
            } else {
                sb2.append(str2);
                sb2.append(strArr[i]);
                strArr2[i] = sb2.toString();
                i++;
            }
            sb.append(com.jo0sef.flow.S.t(str));
            sb.append(": ");
            str2 = sb.toString();
            sb2.append(str2);
            sb2.append(strArr[i]);
            strArr2[i] = sb2.toString();
            i++;
        }
        com.jo0sef.flow.Ui.choose(this.a, com.jo0sef.flow.S.t("Sort by"), strArr2, new com.jo0sef.flow.Ui.Pick() { // from class: com.jo0sef.flow.FilesScreen$$ExternalSyntheticLambda2
            @Override // com.jo0sef.flow.Ui.Pick
            public final void on(int i2) {
                com.jo0sef.flow.FilesScreen.this.m53lambda$sortMenu$36$comjo0sefflowFilesScreen(iArr, i2);
            }
        });
    }

    /* JADX INFO: Access modifiers changed from: package-private */
    /* renamed from: lambda$sortMenu$36$com-jo0sef-flow-FilesScreen  reason: not valid java name */
    public /* synthetic */ void m53lambda$sortMenu$36$comjo0sefflowFilesScreen(int[] iArr, int i) {
        if (i >= 6) {
            fetchCovers(null);
            return;
        }
        setSortFor(this.dir, iArr[i]);
        reload();
    }

    void fetchCovers(final java.util.List<java.io.File> list) {
        final java.io.File file = this.dir;
        final com.jo0sef.flow.Covers.Job job = new com.jo0sef.flow.Covers.Job();
        final android.app.AlertDialog show = com.jo0sef.flow.Ui.show(com.jo0sef.flow.Ui.builder(this.a).setTitle(com.jo0sef.flow.S.t("Fetch missing covers")).setMessage(com.jo0sef.flow.S.l("Scanning audio files...", "بفحص ملفات الصوت...")).setCancelable(false).setNegativeButton(com.jo0sef.flow.S.t("Cancel"), new android.content.DialogInterface.OnClickListener() { // from class: com.jo0sef.flow.FilesScreen$$ExternalSyntheticLambda6
            @Override // android.content.DialogInterface.OnClickListener
            public final void onClick(android.content.DialogInterface dialogInterface, int i) {
                com.jo0sef.flow.Covers.Job.this.cancel = true;
            }
        }).create());
        new java.lang.Thread(new java.lang.Runnable() { // from class: com.jo0sef.flow.FilesScreen$$ExternalSyntheticLambda7
            @Override // java.lang.Runnable
            public final void run() {
                com.jo0sef.flow.FilesScreen.this.m30lambda$fetchCovers$40$comjo0sefflowFilesScreen(list, file, job, show);
            }
        }).start();
    }

    /* JADX INFO: Access modifiers changed from: package-private */
    /* renamed from: lambda$fetchCovers$40$com-jo0sef-flow-FilesScreen  reason: not valid java name */
    public /* synthetic */ void m30lambda$fetchCovers$40$comjo0sefflowFilesScreen(java.util.List list, java.io.File file, final com.jo0sef.flow.Covers.Job job, final android.app.AlertDialog alertDialog) {
        java.util.ArrayList<java.io.File> arrayList = new java.util.ArrayList();
        if (list != null) {
            arrayList.addAll(list);
        } else {
            java.io.File[] listFiles = file.listFiles();
            if (listFiles != null) {
                for (java.io.File file2 : listFiles) {
                    if (!file2.getName().startsWith(".") && com.jo0sef.flow.S.kind(file2) == 3 && !com.jo0sef.flow.Covers.has(file2.getAbsolutePath())) {
                        arrayList.add(file2);
                    }
                }
            }
        }
        job.total = arrayList.size();
        for (java.io.File file3 : arrayList) {
            if (job.cancel) {
                break;
            }
            final java.lang.String str = com.jo0sef.flow.S.l("Checked ", "اتفحص ") + job.done + " / " + job.total + "\n" + com.jo0sef.flow.S.cleanTitle(com.jo0sef.flow.S.baseName(file3.getName()));
            this.a.runOnUiThread(new java.lang.Runnable() { // from class: com.jo0sef.flow.FilesScreen$$ExternalSyntheticLambda3
                @Override // java.lang.Runnable
                public final void run() {
                    alertDialog.setMessage(str);
                }
            });
            byte[] find = com.jo0sef.flow.Covers.find(file3.getName(), job);
            if (find != null && !job.cancel) {
                com.jo0sef.flow.Covers.saveSidecar(file3.getAbsolutePath(), find);
                job.found++;
            }
            job.done++;
        }
        this.a.runOnUiThread(new java.lang.Runnable() { // from class: com.jo0sef.flow.FilesScreen$$ExternalSyntheticLambda4
            @Override // java.lang.Runnable
            public final void run() {
                com.jo0sef.flow.FilesScreen.this.m29lambda$fetchCovers$39$comjo0sefflowFilesScreen(alertDialog, job);
            }
        });
    }

    /* JADX INFO: Access modifiers changed from: package-private */
    /* renamed from: lambda$fetchCovers$39$com-jo0sef-flow-FilesScreen  reason: not valid java name */
    public /* synthetic */ void m29lambda$fetchCovers$39$comjo0sefflowFilesScreen(android.app.AlertDialog alertDialog, com.jo0sef.flow.Covers.Job job) {
        java.lang.String str;
        java.lang.String str2;
        java.lang.String sb;
        try {
            alertDialog.dismiss();
        } catch (java.lang.Exception unused) {
        }
        com.jo0sef.flow.Thumbs.clear();
        reload();
        if (job.total == 0) {
            sb = com.jo0sef.flow.S.l("Every audio file here already has a cover.", "كل ملفات الصوت هنا عندها غلاف.");
        } else {
            java.lang.StringBuilder sb2 = new java.lang.StringBuilder();
            if (job.cancel) {
                str = "Stopped. Found ";
                str2 = "اتوقف. لقيت ";
            } else {
                str = "Found ";
                str2 = "لقيت ";
            }
            sb2.append(com.jo0sef.flow.S.l(str, str2));
            sb2.append(job.found);
            sb2.append(com.jo0sef.flow.S.l(" of ", " من "));
            sb2.append(job.total);
            sb2.append(com.jo0sef.flow.S.l(" files without a cover. Songs with no confident match were left alone.", " ملف من غير غلاف. الأغاني اللي ملقتش ليها تطابق أكيد اتسابت زي ما هي."));
            sb = sb2.toString();
        }
        com.jo0sef.flow.Ui.alert(this.a, com.jo0sef.flow.S.l("Covers", "الأغلفة"), sb);
    }
}
