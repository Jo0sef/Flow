package com.jo0sef.flow;

import android.graphics.Color;
import android.view.Gravity;
import android.view.View;
import android.view.ViewGroup;
import android.view.ViewParent;
import android.widget.FrameLayout;
import android.widget.LinearLayout;
import android.widget.TextView;
import java.io.File;
import java.io.FileInputStream;
import java.io.FileOutputStream;
import java.util.ArrayList;
import java.util.List;

/* Move / Copy / Delete for a whole selection in the Files tab, in a bar that floats above the tab bar.
   Also fixes the top-right button: it used to delete the selection, now it only leaves select mode. */
public class FileActions {
    static final String TAG = "fileselbar";

    /* Called from SelectTools.filesBar, which runs at the end of FilesScreen.updateBar. */
    public static void sync(FilesScreen f) {
        try {
            FrameLayout host = host(f);
            if (host == null) return;
            boolean show = f.selecting && !f.sel.isEmpty();
            LinearLayout bar = (LinearLayout) host.findViewWithTag(TAG);
            if (bar == null) {
                if (!show) return;
                bar = build(f);
                bar.setTag(TAG);
                FrameLayout.LayoutParams lp = new FrameLayout.LayoutParams(ViewGroup.LayoutParams.MATCH_PARENT, Ui.dp(52.0f), Gravity.BOTTOM);
                lp.setMargins(Ui.dp(14.0f), 0, Ui.dp(14.0f), bottom(f));
                host.addView(bar, lp);
            }
            ViewGroup.LayoutParams raw = bar.getLayoutParams();
            if (raw instanceof FrameLayout.LayoutParams) {
                FrameLayout.LayoutParams lp = (FrameLayout.LayoutParams) raw;
                int b = bottom(f);
                if (lp.bottomMargin != b) {
                    lp.setMargins(Ui.dp(14.0f), 0, Ui.dp(14.0f), b);
                    bar.setLayoutParams(lp);
                }
            }
            bar.setVisibility(show ? View.VISIBLE : View.GONE);
        } catch (Throwable t) { }
    }

    /* MainActivity already lifts its content above the tab bar and the mini player (updateContentMargin), so the bar
       only needs a small gap from the bottom of this screen to float just above the tab bar. */
    static int bottom(FilesScreen f) {
        return Ui.dp(8.0f);
    }

    /* The Files screen's own root FrameLayout, the one MainActivity adds to its content view. */
    static FrameLayout host(FilesScreen f) {
        View v = f.lv;
        while (v != null) {
            ViewParent p = v.getParent();
            if (!(p instanceof View)) return null;
            if (p == f.a.content) return v instanceof FrameLayout ? (FrameLayout) v : null;
            v = (View) p;
        }
        return null;
    }

    static LinearLayout build(final FilesScreen f) {
        MainActivity a = f.a;
        LinearLayout bar = new LinearLayout(a);
        bar.setOrientation(LinearLayout.HORIZONTAL);
        bar.setGravity(Gravity.CENTER_VERTICAL);
        Ui.glass(bar, 20.0f);
        bar.setPaddingRelative(Ui.dp(6.0f), 0, Ui.dp(6.0f), 0);
        bar.addView(button(a, S.l("Move", "نقل"), S.accent(), new View.OnClickListener() {
            @Override public void onClick(View v) { pick(f, false); }
        }), cell());
        bar.addView(button(a, S.l("Copy", "نسخ"), S.accent(), new View.OnClickListener() {
            @Override public void onClick(View v) { pick(f, true); }
        }), cell());
        bar.addView(button(a, S.l("Delete", "حذف"), Color.rgb(229, 72, 77), new View.OnClickListener() {
            @Override public void onClick(View v) { f.deleteSelected(); }
        }), cell());
        return bar;
    }

    static TextView button(MainActivity a, String label, int color, View.OnClickListener l) {
        TextView t = Ui.tv(a, label, 15.0f, true, color);
        t.setGravity(Gravity.CENTER);
        t.setOnClickListener(l);
        return t;
    }

    static LinearLayout.LayoutParams cell() {
        return new LinearLayout.LayoutParams(0, ViewGroup.LayoutParams.MATCH_PARENT, 1.0f);
    }

    /* ---------------- move / copy ---------------- */

    static void pick(final FilesScreen f, final boolean copy) {
        try {
            final List<File> dest = destinations(f);
            if (dest.isEmpty()) {
                Ui.toast(f.a, S.l("No other folder", "مفيش مجلد تاني"));
                return;
            }
            String[] names = new String[dest.size()];
            for (int i = 0; i < dest.size(); i++) names[i] = label(dest.get(i));
            String title = copy ? S.l("Copy to", "انسخ إلى") : S.l("Move to", "انقل إلى");
            Ui.choose(f.a, title, names, new Ui.Pick() {
                @Override public void on(int i) {
                    if (i >= 0 && i < dest.size()) apply(f, dest.get(i), copy);
                }
            });
        } catch (Throwable t) { }
    }

    static String label(File d) {
        try {
            String rel = FilesScreen.rel(d);
            if (rel != null && rel.length() > 0) return rel;
        } catch (Throwable t) { }
        return S.t("Home");
    }

    /* Every folder under the app's storage, minus the selected folders themselves and the folders the items already sit in. */
    static List<File> destinations(FilesScreen f) {
        List<File> all = new ArrayList<File>();
        File docs = S.docs();
        all.add(docs);
        walk(docs, all, 0);
        List<String> sel = new ArrayList<String>(f.sel);
        List<File> keep = new ArrayList<File>();
        for (File d : all) {
            String path = d.getAbsolutePath();
            boolean skip = false;
            for (String p : sel) {
                if (path.equals(p) || path.startsWith(p + "/")) { skip = true; break; }
                File src = new File(p);
                File parent = src.getParentFile();
                if (parent != null && d.equals(parent)) { skip = true; break; }
            }
            if (!skip) keep.add(d);
        }
        return keep;
    }

    static void walk(File dir, List<File> out, int depth) {
        if (depth > 12) return;
        File[] fs = dir.listFiles();
        if (fs == null) return;
        for (File x : fs) {
            if (!x.isDirectory() || x.getName().startsWith(".")) continue;
            out.add(x);
            walk(x, out, depth + 1);
        }
    }

    static void apply(FilesScreen f, File dir, boolean copy) {
        List<String> paths = new ArrayList<String>(f.sel);
        int ok = 0, bad = 0;
        for (String p : paths) {
            File src = new File(p);
            File parent = src.getParentFile();
            if (parent != null && dir.equals(parent)) continue;
            boolean done;
            if (copy) {
                done = copyTree(src, S.unique(dir, src.getName()));
            } else {
                done = S.moveInto(src, dir) != 0;
            }
            if (done) ok++; else bad++;
        }
        f.sel.clear();
        f.selecting = false;
        f.updateBar();
        try { f.reload(); } catch (Throwable t) { f.ad.notifyDataSetChanged(); }
        if (bad > 0) Ui.toast(f.a, ok + " / " + paths.size());
    }

    static boolean copyTree(File src, File dst) {
        try {
            if (src.isDirectory()) {
                if (!dst.exists() && !dst.mkdirs()) return false;
                File[] fs = src.listFiles();
                if (fs != null) for (File x : fs) copyTree(x, new File(dst, x.getName()));
                return true;
            }
            FileInputStream in = new FileInputStream(src);
            try {
                FileOutputStream out = new FileOutputStream(dst);
                try {
                    byte[] buf = new byte[65536];
                    int n;
                    while ((n = in.read(buf)) > 0) out.write(buf, 0, n);
                    out.flush();
                } finally { out.close(); }
            } finally { in.close(); }
            return true;
        } catch (Throwable t) { return false; }
    }

    /* ---------------- top-right button ---------------- */

    /* Select mode: leave it and clear the selection. It used to delete the selection, which is what the bar is for now. */
    public static void barTapped(FilesScreen f) {
        try {
            if (f.selecting) {
                f.sel.clear();
                f.selecting = false;
                f.updateBar();
                f.ad.notifyDataSetChanged();
            } else {
                f.toggleSelect();
            }
        } catch (Throwable t) { }
    }
}
