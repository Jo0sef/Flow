package com.jo0sef.flow;
/* JADX INFO: Access modifiers changed from: package-private */
/* compiled from: Screens.java */
/* loaded from: classes.dex */
public abstract class Screen {
    final com.jo0sef.flow.MainActivity a;
    android.view.View view;

    /* JADX INFO: Access modifiers changed from: package-private */
    public boolean back() {
        return false;
    }

    /* JADX INFO: Access modifiers changed from: package-private */
    public abstract android.view.View build();

    /* JADX INFO: Access modifiers changed from: package-private */
    public void onHide() {
    }

    /* JADX INFO: Access modifiers changed from: package-private */
    public void onShow() {
    }

    /* JADX INFO: Access modifiers changed from: package-private */
    public Screen(com.jo0sef.flow.MainActivity mainActivity) {
        this.a = mainActivity;
    }

    android.content.Context c() {
        return this.a;
    }

    /* JADX INFO: Access modifiers changed from: package-private */
    public android.widget.TextView header(java.lang.String str) {
        android.widget.TextView tv = com.jo0sef.flow.Ui.tv(this.a, str, 32.0f, true);
        tv.setPaddingRelative(0, 0, 0, com.jo0sef.flow.Ui.dp(4.0f));
        return tv;
    }

    /* JADX INFO: Access modifiers changed from: package-private */
    public static android.widget.ImageView kindIcon(android.content.Context context, int i, int i2) {
        return com.jo0sef.flow.Ui.icon(context, new int[]{com.jo0sef.flow.R.drawable.ic_folder, com.jo0sef.flow.R.drawable.ic_image, com.jo0sef.flow.R.drawable.ic_movie, com.jo0sef.flow.R.drawable.ic_music, com.jo0sef.flow.R.drawable.ic_doc, com.jo0sef.flow.R.drawable.ic_doc, com.jo0sef.flow.R.drawable.ic_doc}[i], 26.0f, i2);
    }

    /* JADX INFO: Access modifiers changed from: package-private */
    public static int kindColor(int i) {
        return new int[]{-10742, -51361, -16087809, -24822, -7434605, -4236558, -7434605}[i];
    }
}
