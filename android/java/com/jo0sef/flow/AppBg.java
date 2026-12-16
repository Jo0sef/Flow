package com.jo0sef.flow;

import android.view.ViewGroup;
import android.widget.FrameLayout;

/* Full-screen overlays (Trash, Tools) used to paint a flat colour, which looked black next to the rest of the app.
   This puts the app's own animated background behind them, the same one the Files screen sits on. */
public class AppBg {
    public static void paint(FrameLayout v) {
        try {
            v.setBackgroundColor(0);
            Ui.Aurora a = new Ui.Aurora(v.getContext());
            v.addView(a, 0, new FrameLayout.LayoutParams(ViewGroup.LayoutParams.MATCH_PARENT, ViewGroup.LayoutParams.MATCH_PARENT));
        } catch (Throwable t) { }
    }
}
