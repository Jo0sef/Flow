package com.jo0sef.flow;

import android.app.Activity;
import android.graphics.Rect;
import android.os.Build;
import android.view.MotionEvent;
import android.view.View;

/* Back by swiping, in the direction the interface reads. Same rules as the iPhone build:
   Arabic (right to left): a swipe in from the right edge towards the left goes back, and the left edge does
   nothing. English: a swipe in from the left edge towards the right, as before.

   The app reads the touches in MainActivity.dispatchTouchEvent, before any child sees them, and it never
   consumes a touch it does not use, so lists, the player's seek gesture and the browser keep working.
   Nothing is drawn on screen. */
public class BackSwipe {
    private static int downX, downY, width, height;
    private static boolean tracking, rtl, fired;
    private static boolean exRtl = false;
    private static int exW = -1, exH = -1;

    public static boolean handle(Activity a, MotionEvent e) {
        try {
            if (a == null || e == null) return false;
            int act = e.getActionMasked();
            if (act == MotionEvent.ACTION_DOWN) {
                rtl = S.isAr();
                width = a.getResources().getDisplayMetrics().widthPixels;
                height = a.getResources().getDisplayMetrics().heightPixels;
                keepEdge(a);
                float edge = 48f * a.getResources().getDisplayMetrics().density;
                float x = e.getX();
                tracking = rtl ? (x >= width - edge) : (x <= edge);
                downX = (int) x;
                downY = (int) e.getY();
                fired = false;
                return false;
            }
            if (!tracking) return false;
            if (act == MotionEvent.ACTION_CANCEL) { tracking = false; return false; }
            int dx = (int) e.getX() - downX;
            int dy = (int) e.getY() - downY;
            boolean flat = Math.abs(dy) < Math.abs(dx);
            if (act == MotionEvent.ACTION_MOVE) {
                if (fired || !flat) return false;
                boolean far = rtl ? (dx <= -width * 0.34f) : (dx >= width * 0.34f);
                if (far) { fired = true; a.onBackPressed(); return true; }
                return false;
            }
            if (act != MotionEvent.ACTION_UP) return false;
            tracking = false;
            if (fired) return false;
            long dt = Math.max(1L, e.getEventTime() - e.getDownTime());
            float vx = dx * 1000f / dt;
            float dens = a.getResources().getDisplayMetrics().density;
            float dist = 60f * dens;
            float vmax = 500f * dens;
            boolean far = rtl ? (dx <= -dist || vx <= -vmax) : (dx >= dist || vx >= vmax);
            if (far && flat) { fired = true; a.onBackPressed(); return true; }
            return false;
        } catch (Throwable t) { return false; }
    }

    /* In Arabic the left edge is kept away from the system back gesture, so going back is the right edge
       only, the way it is on the iPhone. English leaves the system gesture exactly as it was. */
    private static void keepEdge(Activity a) {
        try {
            if (Build.VERSION.SDK_INT < 29) return;
            if (exRtl == rtl && exW == width && exH == height) return;
            exRtl = rtl;
            exW = width;
            exH = height;
            View root = a.getWindow().getDecorView();
            java.util.List<Rect> rects = new java.util.ArrayList<Rect>();
            if (rtl) {
                int d = (int) (48f * a.getResources().getDisplayMetrics().density);
                rects.add(new Rect(0, 0, d, height));
            }
            root.setSystemGestureExclusionRects(rects);
        } catch (Throwable t) { }
    }
}
