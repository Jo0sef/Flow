package com.jo0sef.flow;
/* JADX INFO: Access modifiers changed from: package-private */
/* compiled from: Screens.java */
/* loaded from: classes.dex */
public class PickerView extends android.widget.FrameLayout {
    final com.jo0sef.flow.MainActivity a;
    final java.util.List<android.widget.LinearLayout> cards;
    final java.util.List<org.json.JSONObject> fmts;
    final org.json.JSONObject info;
    int sel;

    /* JADX INFO: Access modifiers changed from: package-private */
    /* JADX WARN: Removed duplicated region for block: B:49:0x026a  */
    /* JADX WARN: Removed duplicated region for block: B:50:0x02a7  */
    /*
        Code decompiled incorrectly, please refer to instructions dump.
        To view partially-correct add '--show-bad-code' argument
    */
    public PickerView(final com.jo0sef.flow.MainActivity r20, org.json.JSONObject r21) {
        /*
            Method dump skipped, instructions count: 916
            To view this dump add '--comments-level debug' option
        */
        throw new UnsupportedOperationException("Method not decompiled: com.jo0sef.flow.PickerView.<init>(com.jo0sef.flow.MainActivity, org.json.JSONObject):void");
    }

    /* JADX INFO: Access modifiers changed from: package-private */
    /* renamed from: lambda$new$1$com-jo0sef-flow-PickerView  reason: not valid java name */
    public /* synthetic */ void m77lambda$new$1$comjo0sefflowPickerView(int i, android.view.View view) {
        this.sel = i;
        refresh();
    }

    /* JADX INFO: Access modifiers changed from: package-private */
    /* renamed from: lambda$new$2$com-jo0sef-flow-PickerView  reason: not valid java name */
    public /* synthetic */ void m78lambda$new$2$comjo0sefflowPickerView(com.jo0sef.flow.MainActivity mainActivity, android.view.View view) {
        mainActivity.closeOverlay(this);
    }

    /* JADX INFO: Access modifiers changed from: package-private */
    /* renamed from: lambda$new$3$com-jo0sef-flow-PickerView  reason: not valid java name */
    public /* synthetic */ void m79lambda$new$3$comjo0sefflowPickerView(android.view.View view) {
        go();
    }

    void refresh() {
        int i = 0;
        while (i < this.cards.size()) {
            android.widget.LinearLayout linearLayout = this.cards.get(i);
            android.graphics.drawable.GradientDrawable rect = com.jo0sef.flow.Ui.rect(com.jo0sef.flow.S.glassFill(), 20.0f);
            rect.setStroke(com.jo0sef.flow.Ui.dp(i == this.sel ? 2.0f : 1.0f), i == this.sel ? com.jo0sef.flow.S.accent() : com.jo0sef.flow.S.glassStroke());
            linearLayout.setBackground(rect);
            i++;
        }
    }

    void go() {
        if (this.fmts.isEmpty()) {
            return;
        }
        com.jo0sef.flow.Mgr.addFormat(this.fmts.get(this.sel), this.info.optString("title"), this.info.optString("thumb"));
        this.a.closeOverlay(this);
        this.a.selectTab(1);
    }

    static void loadImage(final java.lang.String str, final android.widget.ImageView imageView) {
        if (str == null || str.isEmpty()) {
            return;
        }
        com.jo0sef.flow.Mgr.pool.execute(new java.lang.Runnable() { // from class: com.jo0sef.flow.PickerView$$ExternalSyntheticLambda5
            @Override // java.lang.Runnable
            public final void run() {
                com.jo0sef.flow.PickerView.lambda$loadImage$5(str, imageView);
            }
        });
    }

    /* JADX INFO: Access modifiers changed from: package-private */
    public static /* synthetic */ void lambda$loadImage$5(java.lang.String str, final android.widget.ImageView imageView) {
        final android.graphics.Bitmap decode = com.jo0sef.flow.Covers.decode(com.jo0sef.flow.Covers.get(str, null), 800);
        if (decode != null) {
            imageView.post(new java.lang.Runnable() { // from class: com.jo0sef.flow.PickerView$$ExternalSyntheticLambda0
                @Override // java.lang.Runnable
                public final void run() {
                    imageView.setImageBitmap(decode);
                }
            });
        }
    }
}
