package com.jo0sef.flow;

import android.app.Activity;
import android.view.MotionEvent;

/* Back by swiping, in the direction the interface reads. Android's own back gesture belongs to the
   system and runs from the left edge in every language, so the app brings its own: a swipe from the
   right edge towards the left goes back in the Arabic (right to left) interface, and from the left edge
   towards the right in English, the same as the iPhone build. A swipe that does not qualify is left
   alone, so lists, the player and the browser keep their own gestures. */
public class BackSwipe {
    private static int downX, downY, width;
    private static boolean tracking, rtl;

    public static boolean handle(Activity a, MotionEvent e) {
        try {
            if (a == null || e == null) return false;
            int act = e.getActionMasked();
            if (act == MotionEvent.ACTION_DOWN) {
                rtl = S.isAr();
                width = a.getResources().getDisplayMetrics().widthPixels;
                float edge = 26f * a.getResources().getDisplayMetrics().density;
                float x = e.getX();
                tracking = rtl ? (x >= width - edge) : (x <= edge);
                downX = (int) x;
                downY = (int) e.getY();
                return false;
            }
            if (!tracking) return false;
            if (act == MotionEvent.ACTION_CANCEL) { tracking = false; return false; }
            if (act != MotionEvent.ACTION_UP) return false;
            tracking = false;
            int dx = (int) e.getX() - downX;
            int dy = (int) e.getY() - downY;
            boolean far = rtl ? (dx <= -width / 4) : (dx >= width / 4);
            if (far && Math.abs(dy) < Math.abs(dx)) { a.onBackPressed(); return true; }
            return false;
        } catch (Throwable t) { return false; }
    }
}
