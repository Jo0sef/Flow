package com.jo0sef.flow;
/* JADX INFO: Access modifiers changed from: package-private */
/* compiled from: More.java */
/* loaded from: classes.dex */
public class TrashView extends android.widget.FrameLayout {
    final com.jo0sef.flow.MainActivity a;
    com.jo0sef.flow.Adp<com.jo0sef.flow.Trash.Item> ad;
    android.widget.LinearLayout empty;
    android.widget.ListView lv;

    /* JADX INFO: Access modifiers changed from: package-private */
    public TrashView(final com.jo0sef.flow.MainActivity mainActivity) {
        super(mainActivity);
        this.a = mainActivity;
        setBackgroundColor(com.jo0sef.flow.S.bg());
        setClickable(true);
        android.widget.LinearLayout linearLayout = new android.widget.LinearLayout(mainActivity);
        linearLayout.setOrientation(1);
        linearLayout.setPaddingRelative(0, mainActivity.topInset, 0, 0);
        android.widget.LinearLayout linearLayout2 = new android.widget.LinearLayout(mainActivity);
        linearLayout2.setGravity(16);
        linearLayout2.setPaddingRelative(com.jo0sef.flow.Ui.dp(12.0f), com.jo0sef.flow.Ui.dp(10.0f), com.jo0sef.flow.Ui.dp(12.0f), com.jo0sef.flow.Ui.dp(6.0f));
        linearLayout2.addView(com.jo0sef.flow.Ui.iconBtn(mainActivity, com.jo0sef.flow.R.drawable.ic_back, 44.0f, 24.0f, com.jo0sef.flow.S.accent(), new android.view.View.OnClickListener() { // from class: com.jo0sef.flow.TrashView$$ExternalSyntheticLambda3
            @Override // android.view.View.OnClickListener
            public final void onClick(android.view.View view) {
                com.jo0sef.flow.TrashView.this.m147lambda$new$0$comjo0sefflowTrashView(mainActivity, view);
            }
        }));
        linearLayout2.addView(com.jo0sef.flow.Ui.tv(mainActivity, com.jo0sef.flow.S.t("Trash"), 26.0f, true), com.jo0sef.flow.Ui.lpw(1.0f));
        android.widget.TextView tv = com.jo0sef.flow.Ui.tv(mainActivity, com.jo0sef.flow.S.l("Empty", "فضّي"), 16.0f, true, com.jo0sef.flow.S.accent());
        tv.setPaddingRelative(com.jo0sef.flow.Ui.dp(10.0f), com.jo0sef.flow.Ui.dp(8.0f), com.jo0sef.flow.Ui.dp(10.0f), com.jo0sef.flow.Ui.dp(8.0f));
        tv.setOnClickListener(new android.view.View.OnClickListener() { // from class: com.jo0sef.flow.TrashView$$ExternalSyntheticLambda4
            @Override // android.view.View.OnClickListener
            public final void onClick(android.view.View view) {
                com.jo0sef.flow.TrashView.this.m149lambda$new$2$comjo0sefflowTrashView(mainActivity, view);
            }
        });
        linearLayout2.addView(tv);
        linearLayout.addView(linearLayout2);
        android.widget.ListView listView = new android.widget.ListView(mainActivity);
        this.lv = listView;
        listView.setDivider(null);
        this.lv.setSelector(17170445);
        this.lv.setClipToPadding(false);
        this.lv.setPaddingRelative(com.jo0sef.flow.Ui.dp(16.0f), com.jo0sef.flow.Ui.dp(4.0f), com.jo0sef.flow.Ui.dp(16.0f), mainActivity.bottomInset + com.jo0sef.flow.Ui.dp(16.0f));
        com.jo0sef.flow.Adp<com.jo0sef.flow.Trash.Item> adp = new com.jo0sef.flow.Adp<>(new com.jo0sef.flow.Adp.Fn() { // from class: com.jo0sef.flow.TrashView$$ExternalSyntheticLambda5
            @Override // com.jo0sef.flow.Adp.Fn
            public final android.view.View get(java.lang.Object obj, int i, android.view.View view, android.view.ViewGroup viewGroup) {
                return com.jo0sef.flow.TrashView.this.row((com.jo0sef.flow.Trash.Item) obj, i, view, viewGroup);
            }
        });
        this.ad = adp;
        this.lv.setAdapter((android.widget.ListAdapter) adp);
        linearLayout.addView(this.lv, new android.widget.LinearLayout.LayoutParams(-1, -1));
        addView(linearLayout, new android.widget.FrameLayout.LayoutParams(-1, -1));
        android.widget.LinearLayout linearLayout3 = new android.widget.LinearLayout(mainActivity);
        this.empty = linearLayout3;
        linearLayout3.setOrientation(1);
        this.empty.setGravity(17);
        this.empty.addView(com.jo0sef.flow.Ui.icon(mainActivity, com.jo0sef.flow.R.drawable.ic_trash, 64.0f, com.jo0sef.flow.S.alpha(com.jo0sef.flow.S.text(), 0.35f)));
        android.widget.TextView tv2 = com.jo0sef.flow.Ui.tv(mainActivity, com.jo0sef.flow.S.l("Trash is empty", "السلة فاضية"), 18.0f, true);
        tv2.setPaddingRelative(0, com.jo0sef.flow.Ui.dp(12.0f), 0, 0);
        this.empty.addView(com.jo0sef.flow.Ui.ctr(tv2), com.jo0sef.flow.Ui.lp(-1, -2));
        addView(this.empty, new android.widget.FrameLayout.LayoutParams(-1, -1));
        refresh();
    }

    /* JADX INFO: Access modifiers changed from: package-private */
    /* renamed from: lambda$new$0$com-jo0sef-flow-TrashView  reason: not valid java name */
    public /* synthetic */ void m147lambda$new$0$comjo0sefflowTrashView(com.jo0sef.flow.MainActivity mainActivity, android.view.View view) {
        mainActivity.closeOverlay(this);
    }

    /* JADX INFO: Access modifiers changed from: package-private */
    /* renamed from: lambda$new$1$com-jo0sef-flow-TrashView  reason: not valid java name */
    public /* synthetic */ void m148lambda$new$1$comjo0sefflowTrashView() {
        com.jo0sef.flow.Trash.empty();
        refresh();
    }

    /* JADX INFO: Access modifiers changed from: package-private */
    /* renamed from: lambda$new$2$com-jo0sef-flow-TrashView  reason: not valid java name */
    public /* synthetic */ void m149lambda$new$2$comjo0sefflowTrashView(com.jo0sef.flow.MainActivity mainActivity, android.view.View view) {
        if (com.jo0sef.flow.Trash.items().isEmpty()) {
            return;
        }
        com.jo0sef.flow.Ui.confirm(mainActivity, com.jo0sef.flow.S.l("Empty Trash?", "تفضّي السلة؟"), com.jo0sef.flow.S.l("This cannot be undone.", "مش هتقدر ترجّعهم."), com.jo0sef.flow.S.l("Empty", "فضّي"), new java.lang.Runnable() { // from class: com.jo0sef.flow.TrashView$$ExternalSyntheticLambda1
            @Override // java.lang.Runnable
            public final void run() {
                com.jo0sef.flow.TrashView.this.m148lambda$new$1$comjo0sefflowTrashView();
            }
        });
    }

    void refresh() {
        java.util.List<com.jo0sef.flow.Trash.Item> items = com.jo0sef.flow.Trash.items();
        this.ad.set(items);
        this.empty.setVisibility(items.isEmpty() ? 0 : 8);
        this.a.refreshFiles();
    }

    /* JADX INFO: Access modifiers changed from: package-private */
    public android.view.View row(final com.jo0sef.flow.Trash.Item item, int i, android.view.View view, android.view.ViewGroup viewGroup) {
        android.widget.FrameLayout frameLayout = new android.widget.FrameLayout(this.a);
        frameLayout.setPaddingRelative(0, 0, 0, com.jo0sef.flow.Ui.dp(10.0f));
        frameLayout.setLayoutParams(new android.widget.AbsListView.LayoutParams(-1, -2));
        android.widget.LinearLayout linearLayout = new android.widget.LinearLayout(this.a);
        linearLayout.setGravity(16);
        linearLayout.setPaddingRelative(com.jo0sef.flow.Ui.dp(14.0f), com.jo0sef.flow.Ui.dp(12.0f), com.jo0sef.flow.Ui.dp(8.0f), com.jo0sef.flow.Ui.dp(12.0f));
        com.jo0sef.flow.Ui.glass(linearLayout, 22.0f);
        int kind = com.jo0sef.flow.S.kind(item.file());
        linearLayout.addView(com.jo0sef.flow.Screen.kindIcon(this.a, kind, com.jo0sef.flow.Screen.kindColor(kind)));
        android.widget.LinearLayout linearLayout2 = new android.widget.LinearLayout(this.a);
        linearLayout2.setOrientation(1);
        linearLayout2.setPaddingRelative(com.jo0sef.flow.Ui.dp(12.0f), 0, 0, 0);
        android.widget.TextView tv = com.jo0sef.flow.Ui.tv(this.a, com.jo0sef.flow.S.cleanTitle(item.name), 15.0f, true);
        tv.setMaxLines(1);
        tv.setEllipsize(android.text.TextUtils.TruncateAt.MIDDLE);
        linearLayout2.addView(tv);
        com.jo0sef.flow.MainActivity mainActivity = this.a;
        linearLayout2.addView(com.jo0sef.flow.Ui.tv(mainActivity, com.jo0sef.flow.S.size(item.size) + "  ·  " + new java.text.SimpleDateFormat("MMM d", java.util.Locale.US).format(new java.util.Date(item.date)), 12.0f, false, com.jo0sef.flow.S.sub()), com.jo0sef.flow.Ui.margins(com.jo0sef.flow.Ui.lp(-2, -2), 0.0f, 3.0f, 0.0f, 0.0f));
        linearLayout.addView(linearLayout2, com.jo0sef.flow.Ui.lpw(1.0f));
        linearLayout.addView(com.jo0sef.flow.Ui.iconBtn(this.a, com.jo0sef.flow.R.drawable.ic_more, 44.0f, 22.0f, com.jo0sef.flow.S.sub(), new android.view.View.OnClickListener() { // from class: com.jo0sef.flow.TrashView$$ExternalSyntheticLambda6
            @Override // android.view.View.OnClickListener
            public final void onClick(android.view.View view2) {
                com.jo0sef.flow.TrashView.this.m150lambda$row$3$comjo0sefflowTrashView(item, view2);
            }
        }));
        linearLayout.setOnClickListener(new android.view.View.OnClickListener() { // from class: com.jo0sef.flow.TrashView$$ExternalSyntheticLambda7
            @Override // android.view.View.OnClickListener
            public final void onClick(android.view.View view2) {
                com.jo0sef.flow.TrashView.this.m151lambda$row$4$comjo0sefflowTrashView(item, view2);
            }
        });
        frameLayout.addView(linearLayout);
        return frameLayout;
    }

    /* JADX INFO: Access modifiers changed from: package-private */
    /* renamed from: lambda$row$3$com-jo0sef-flow-TrashView  reason: not valid java name */
    public /* synthetic */ void m150lambda$row$3$comjo0sefflowTrashView(com.jo0sef.flow.Trash.Item item, android.view.View view) {
        menu(item);
    }

    /* JADX INFO: Access modifiers changed from: package-private */
    /* renamed from: lambda$row$4$com-jo0sef-flow-TrashView  reason: not valid java name */
    public /* synthetic */ void m151lambda$row$4$comjo0sefflowTrashView(com.jo0sef.flow.Trash.Item item, android.view.View view) {
        menu(item);
    }

    void menu(final com.jo0sef.flow.Trash.Item item) {
        com.jo0sef.flow.Ui.choose(this.a, com.jo0sef.flow.S.cleanTitle(item.name), new java.lang.String[]{com.jo0sef.flow.S.l("Restore", "رجّع"), com.jo0sef.flow.S.l("Delete forever", "احذف نهائي")}, new com.jo0sef.flow.Ui.Pick() { // from class: com.jo0sef.flow.TrashView$$ExternalSyntheticLambda2
            @Override // com.jo0sef.flow.Ui.Pick
            public final void on(int i) {
                com.jo0sef.flow.TrashView.this.m146lambda$menu$6$comjo0sefflowTrashView(item, i);
            }
        });
    }

    /* JADX INFO: Access modifiers changed from: package-private */
    /* renamed from: lambda$menu$5$com-jo0sef-flow-TrashView  reason: not valid java name */
    public /* synthetic */ void m145lambda$menu$5$comjo0sefflowTrashView(com.jo0sef.flow.Trash.Item item) {
        com.jo0sef.flow.Trash.forever(item);
        refresh();
    }

    /* JADX INFO: Access modifiers changed from: package-private */
    /* renamed from: lambda$menu$6$com-jo0sef-flow-TrashView  reason: not valid java name */
    public /* synthetic */ void m146lambda$menu$6$comjo0sefflowTrashView(final com.jo0sef.flow.Trash.Item item, int i) {
        if (i != 0) {
            com.jo0sef.flow.Ui.confirm(this.a, com.jo0sef.flow.S.l("Delete forever?", "تحذف نهائي؟"), com.jo0sef.flow.S.l("This cannot be undone.", "مش هتقدر ترجّعه."), com.jo0sef.flow.S.l("Delete forever", "احذف نهائي"), new java.lang.Runnable() { // from class: com.jo0sef.flow.TrashView$$ExternalSyntheticLambda0
                @Override // java.lang.Runnable
                public final void run() {
                    com.jo0sef.flow.TrashView.this.m145lambda$menu$5$comjo0sefflowTrashView(item);
                }
            });
            return;
        }
        com.jo0sef.flow.Trash.restore(item);
        refresh();
    }
}
