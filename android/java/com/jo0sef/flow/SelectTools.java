package com.jo0sef.flow;

import android.graphics.drawable.GradientDrawable;
import android.view.View;
import android.view.ViewGroup;
import android.widget.ImageView;
import android.widget.LinearLayout;
import android.widget.TextView;
import java.util.ArrayList;
import java.util.HashSet;
import java.util.List;
import java.util.Set;

/* "Select all" for the Files tab, and a select mode (with select all) for the Downloads tab. */
public class SelectTools {
    static boolean dlMode = false;
    static final Set<Job> dlSel = new HashSet<Job>();

    static TextView button(MainActivity a, String tag, boolean bold) {
        TextView t = Ui.tv(a, "", 14.0f, true, S.accent());
        t.setTag(tag);
        t.setPaddingRelative(Ui.dp(8.0f), Ui.dp(8.0f), Ui.dp(8.0f), Ui.dp(8.0f));
        return t;
    }

    /* ---------------- Files tab ---------------- */
    public static void filesBar(final FilesScreen f) {
        try {
            ViewGroup p = (ViewGroup) f.selBtn.getParent();
            TextView all = (TextView) p.findViewWithTag("selall");
            if (all == null) {
                all = button(f.a, "selall", true);
                all.setOnClickListener(new View.OnClickListener() {
                    @Override public void onClick(View v) { filesToggle(f); }
                });
                p.addView(all, p.indexOfChild(f.selBtn));
            }
            // Select mode only: one button that toggles the whole list, "Select all" while nothing is ticked, "Deselect all" once something is.
            boolean some = !f.sel.isEmpty();
            all.setVisibility(f.selecting ? View.VISIBLE : View.GONE);
            all.setText(some ? S.l("Deselect all", "إلغاء التحديد") : S.l("Select all", "تحديد الكل"));
            // Done is gone; this button is the only text button in the header.
            f.selBtn.setVisibility(View.GONE);
            // Delete lives in the bar under the list now, so the title keeps the folder name instead of "Delete (n)".
            if (f.selecting) {
                f.title.setText(f.dir.equals(S.docs()) ? S.t("My Files") : f.dir.getName());
            }
            paintTile(f);
            FileActions.sync(f);
        } catch (Throwable t) { }
    }

    /* The green Select tile turns red while select mode is on, so the state is visible at a glance. */
    static void paintTile(FilesScreen f) {
        try {
            View host = FileActions.host(f);
            if (host == null) return;
            View tile = host.findViewWithTag("seltile");
            if (!(tile instanceof ViewGroup)) return;
            int icon = f.selecting ? 0xFFE5484D : 0xFF30D158;
            int label = f.selecting ? 0xFFE5484D : S.text();
            ViewGroup g = (ViewGroup) tile;
            for (int i = 0; i < g.getChildCount(); i++) {
                View c = g.getChildAt(i);
                if (c instanceof ImageView) ((ImageView) c).setColorFilter(icon);
                else if (c instanceof TextView) ((TextView) c).setTextColor(label);
            }
        } catch (Throwable t) { }
    }

    /* Toggles the whole list: ticks everything when nothing is ticked, clears the selection otherwise. */
    static void filesToggle(FilesScreen f) {
        try {
            if (f.sel.isEmpty()) {
                for (java.io.File x : new ArrayList<java.io.File>(f.shown)) f.sel.add(x.getAbsolutePath());
            } else {
                f.sel.clear();
            }
            f.updateBar();
            f.ad.notifyDataSetChanged();
        } catch (Throwable t) { }
    }

    /* ---------------- Downloads tab ---------------- */
    static LinearLayout header(DownloadsScreen d) {
        View v = d.lv;
        while (v.getParent() instanceof ViewGroup) {
            ViewGroup g = (ViewGroup) v.getParent();
            if (g instanceof LinearLayout && g.getChildCount() >= 2 && g.getChildAt(0) instanceof LinearLayout) return (LinearLayout) g.getChildAt(0);
            v = g;
        }
        return null;
    }

    public static void dlBar(final DownloadsScreen d) {
        try {
            LinearLayout h = header(d);
            if (h == null) return;
            // forget jobs that are gone
            List<Job> live;
            synchronized (Mgr.jobs) { live = new ArrayList<Job>(Mgr.jobs); }
            dlSel.retainAll(live);
            TextView sb = (TextView) h.findViewWithTag("dlsel");
            if (sb == null) {
                sb = button(d.a, "dlsel", true);
                sb.setOnClickListener(new View.OnClickListener() {
                    @Override public void onClick(View v) { dlMode = !dlMode; dlSel.clear(); dlBar(d); d.ad.notifyDataSetChanged(); }
                });
                TextView all = button(d.a, "dlall", true);
                all.setOnClickListener(new View.OnClickListener() {
                    @Override public void onClick(View v) {
                        List<Job> vis = visible();
                        if (!vis.isEmpty() && dlSel.size() >= vis.size()) dlSel.clear(); else { dlSel.clear(); dlSel.addAll(vis); }
                        dlBar(d); d.ad.notifyDataSetChanged();
                    }
                });
                TextView del = button(d.a, "dldel", true);
                del.setTextColor(0xFFFF5A5A);
                del.setOnClickListener(new View.OnClickListener() {
                    @Override public void onClick(View v) { dlRemove(d); }
                });
                int at = Math.max(1, h.getChildCount() - 1);
                h.addView(sb, at);
                h.addView(all, at, new LinearLayout.LayoutParams(0, ViewGroup.LayoutParams.WRAP_CONTENT, 1.0f));
                h.addView(del, at + 1);
            }
            TextView all = (TextView) h.findViewWithTag("dlall");
            TextView del = (TextView) h.findViewWithTag("dldel");
            List<Job> vis = visible();
            boolean any = !vis.isEmpty();
            sb.setVisibility(any || dlMode ? View.VISIBLE : View.GONE);
            sb.setText(dlMode ? S.l("Done", "تم") : S.l("Select", "تحديد"));
            all.setVisibility(dlMode ? View.VISIBLE : View.GONE);
            all.setGravity(android.view.Gravity.START | android.view.Gravity.CENTER_VERTICAL);
            all.setText(!vis.isEmpty() && dlSel.size() >= vis.size() ? S.l("Deselect all", "إلغاء التحديد") : S.l("Select all", "تحديد الكل"));
            del.setVisibility(dlMode && !dlSel.isEmpty() ? View.VISIBLE : View.GONE);
            del.setText(S.l("Remove", "شيل") + " (" + dlSel.size() + ")");
            // hide the title and the broom while selecting so the buttons fit
            h.getChildAt(0).setVisibility(dlMode ? View.GONE : View.VISIBLE);
            View broom = h.getChildAt(h.getChildCount() - 1);
            if (broom != null && !(broom instanceof TextView)) broom.setVisibility(dlMode ? View.GONE : View.VISIBLE);
        } catch (Throwable t) { }
    }

    static List<Job> visible() {
        List<Job> out = new ArrayList<Job>();
        synchronized (Mgr.jobs) { for (Job j : Mgr.jobs) if (!j.hidden) out.add(j); }
        return out;
    }

    static void dlRemove(final DownloadsScreen d) {
        try {
            final List<Job> sel = new ArrayList<Job>(dlSel);
            if (sel.isEmpty()) return;
            Ui.confirm(d.a, S.l("Remove from the list?", "تشيلهم من القايمة؟"),
                sel.size() + S.l(" items. Finished files stay in My Files.", " عنصر. الملفات اللي خلصت فاضلة في ملفاتي."),
                S.l("Remove", "شيل"), new Runnable() {
                    @Override public void run() {
                        for (Job j : sel) { try { Mgr.remove(j); } catch (Throwable t) { } }
                        dlSel.clear();
                        dlMode = false;
                        d.refresh();
                    }
                });
        } catch (Throwable t) { }
    }

    /* Called from the row click listener: in select mode a tap selects instead of opening. */
    public static boolean dlClick(DownloadsScreen d, Job job) {
        if (!dlMode) return false;
        try {
            if (!dlSel.remove(job)) dlSel.add(job);
            dlBar(d);
            d.ad.notifyDataSetChanged();
        } catch (Throwable t) { }
        return true;
    }

    /* Called when a row is built: tint the selected ones. */
    public static void dlDecorate(View row, Job job) {
        try {
            if (dlMode && dlSel.contains(job)) {
                GradientDrawable g = new GradientDrawable();
                g.setColor((S.accent() & 0x00FFFFFF) | 0x40000000);
                g.setCornerRadius(Ui.dp(22.0f));
                g.setStroke(Ui.dp(2.0f), S.accent());
                row.setBackground(g);
            } else {
                row.setBackground(null);
            }
        } catch (Throwable t) { }
    }
}
