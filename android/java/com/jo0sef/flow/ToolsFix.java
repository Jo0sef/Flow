package com.jo0sef.flow;

import android.database.Cursor;
import android.net.Uri;
import android.provider.OpenableColumns;

import java.io.File;
import java.io.FileOutputStream;
import java.io.InputStream;
import java.util.List;

/**
 * New Tools flows: pick any file on the device through the system picker (not only My Files),
 * MP3 audio convert, and a From Photos option for background removal on Android.
 */
public final class ToolsFix {
    public static void pickConvert(final ToolsView tv) {
        final MainActivity a = tv.a;
        a.pickFiles("video/*,audio/*", new MainActivity.UriCb() {
            @Override public void on(List<Uri> uris) {
                File f = copyIn(a, uris);
                if (f != null) Mp3Tool.convertAsync(a, f);
            }
        });
    }

    public static void pickRingtone(final ToolsView tv) {
        final MainActivity a = tv.a;
        a.pickFiles("video/*,audio/*", new MainActivity.UriCb() {
            @Override public void on(List<Uri> uris) {
                File f = copyIn(a, uris);
                if (f != null) tv.ringtone(f);
            }
        });
    }

    public static void pickBg(final ToolsView tv) {
        final MainActivity a = tv.a;
        a.pickFiles("image/*", new MainActivity.UriCb() {
            @Override public void on(List<Uri> uris) {
                File f = copyIn(a, uris);
                if (f != null) tv.removeBg(f);
            }
        });
    }

    /** Copy the first picked Uri into a cache file so tools can read it as a File. */
    private static File copyIn(MainActivity a, List<Uri> uris) {
        if (uris == null || uris.isEmpty()) return null;
        Uri u = uris.get(0);
        try {
            String name = null;
            Cursor c = a.getContentResolver().query(u, null, null, null, null);
            if (c != null) {
                int i = c.getColumnIndex(OpenableColumns.DISPLAY_NAME);
                if (i >= 0 && c.moveToFirst()) name = c.getString(i);
                c.close();
            }
            if (name == null || name.length() == 0) name = "picked";
            File dir = new File(a.getCacheDir(), "picked");
            dir.mkdirs();
            File dst = S.unique(dir, name);
            InputStream in = a.getContentResolver().openInputStream(u);
            if (in == null) return null;
            FileOutputStream out = new FileOutputStream(dst);
            byte[] buf = new byte[65536];
            int n;
            while ((n = in.read(buf)) > 0) out.write(buf, 0, n);
            out.close(); in.close();
            return dst;
        } catch (Exception e) {
            return null;
        }
    }

    // ---- Auto-save + two-way sync with the root Flow folder ----

    /** Called from Mgr.persist(), Mgr.notifyChange(), MainActivity.refreshFiles() and onResume.
        Trailing-edge scheduler: every call marks a scan as wanted; one worker keeps scanning
        until no scan was requested during its pass, so the completion event is never lost. */
    private static boolean scanning = false;
    private static boolean wanted = false;

    public static void autoSave() {
        try {
            final android.content.Context c = S.ctx;
            if (c == null) return;
            synchronized (ToolsFix.class) {
                wanted = true;
                if (scanning) return;
                scanning = true;
            }
            new Thread(new Runnable() {
                @Override public void run() {
                    try {
                        while (true) {
                            synchronized (ToolsFix.class) {
                                if (!wanted) { scanning = false; return; }
                                wanted = false;
                            }
                            try { Thread.sleep(1500); } catch (Throwable t) { }
                            scanOnce(c);
                            // Keep scanning while any download is unfinished, so completion is
                            // picked up even when no UI event fires afterwards (any screen).
                            if (hasActiveJobs()) {
                                synchronized (ToolsFix.class) { wanted = true; }
                            }
                        }
                    } catch (Throwable t) {
                        synchronized (ToolsFix.class) { scanning = false; }
                    }
                }
            }).start();
        } catch (Throwable t) { }
    }

    private static final java.util.Set<String> told = new java.util.HashSet<String>();

    private static void tellOnce(android.content.Context c, File f, String why) {
        try {
            String k = f.getAbsolutePath() + "|" + why;
            synchronized (told) { if (!told.add(k)) return; }
            toast(c, "Not saved: " + f.getName() + " - " + why);
        } catch (Throwable t) { }
    }

    private static int jobState(File f) {
        try {
            String p = f.getAbsolutePath();
            synchronized (Mgr.jobs) {
                for (Object o : Mgr.jobs) {
                    Job j = (Job) o;
                    if (p.equals(j.path)) return j.state;
                }
            }
        } catch (Throwable t) { }
        return -1;
    }

    private static void scanOnce(final android.content.Context c) {
        try {
            syncPairs(c);
            final android.content.SharedPreferences sp = prefs(c);
            final java.util.Set<String> done = new java.util.HashSet<String>(sp.getStringSet("done", new java.util.HashSet<String>()));
            final java.util.Set<String> pairs = new java.util.HashSet<String>(sp.getStringSet("pairs", new java.util.HashSet<String>()));
            final boolean first = !sp.contains("init");
            // Files modified before this moment are covered by the legacy "done" keys;
            // anything newer is judged by the pair registry (a real Flow copy), not by name+size.
            final long initMs = sp.getLong("initms", 0L) > 0 ? sp.getLong("initms", 0L) : System.currentTimeMillis();
            final long now = System.currentTimeMillis();
            final java.util.List<File> cand = new java.util.ArrayList<File>();
            final java.util.List<Long> sizes = new java.util.ArrayList<Long>();
            java.io.FileFilter collect = new java.io.FileFilter() {
                @Override public boolean accept(File f) {
                    if (f == null || !f.isFile()) return false;
                    boolean recent = now - f.lastModified() < 10 * 60 * 1000L;
                    boolean idle = now - f.lastModified() > 8000L;
                    if (isActiveDownload(f)) {
                        
                        return false;
                    }
                    String p = f.getAbsolutePath();
                    boolean paired = false;
                    for (String s : pairs) {
                        int t = s.indexOf('\t');
                        if (t > 0 && s.substring(0, t).equals(p) && new File(s.substring(t + 1)).exists()) { paired = true; break; }
                    }
                    if (paired) return false; // already has its Flow copy
                    boolean legacyDone = done.contains(p + "|" + f.length()) && f.lastModified() < initMs;
                    if (legacyDone) {
                        
                        return false;
                    }
                    cand.add(f); sizes.add(Long.valueOf(f.length()));
                    return false;
                }
            };
            File dl = S.downloadsDir();
            File tools = new File(S.docs(), "Tools");
            dl.listFiles(collect);
            if (!tools.equals(dl)) tools.listFiles(collect);
            sp.edit().putBoolean("init", true).putLong("initms", initMs).apply();
            if (cand.isEmpty()) return;
            try { Thread.sleep(2000); } catch (Throwable t) { }
            final java.util.List<File> todo = new java.util.ArrayList<File>();
            for (int i = 0; i < cand.size(); i++) {
                File f = cand.get(i);
                if (!f.exists()) continue;
                if (f.length() != sizes.get(i).longValue()) continue;
                if (isActiveDownload(f)) continue;
                todo.add(f);
            }
            if (first) {
                for (File f : todo) done.add(f.getAbsolutePath() + "|" + f.length());
                sp.edit().putStringSet("done", done).apply();
                return; // first run after install: mark existing files, do not bulk copy
            }
            for (File f : todo) saveOne(c, f);
        } catch (Throwable t) {
            try { toast(c, "Auto-save scan error: " + t); } catch (Throwable u) { }
        }
    }

    /** True if a download job still owns this path and is not finished (states: 2 done, 3 failed, 4 canceled). */
    private static boolean isActiveDownload(File f) {
        try {
            String p = f.getAbsolutePath();
            synchronized (Mgr.jobs) {
                for (Object o : Mgr.jobs) {
                    Job j = (Job) o;
                    if (p.equals(j.path) && (j.hidden || (j.state != 2 && j.state != 3 && j.state != 4))) return true;
                }
            }
        } catch (Throwable t) { }
        return false;
    }


    /** True while any download job is not in a final state (final: 2 done, 3 failed, 4 canceled).
        Keeps the scan loop alive through downloads so completion is never missed. */
    private static boolean hasActiveJobs() {
        try {
            synchronized (Mgr.jobs) {
                for (Object o : Mgr.jobs) {
                    Job j = (Job) o;
                    if (j.state != 2 && j.state != 3 && j.state != 4) return true;
                }
            }
        } catch (Throwable t) { }
        return false;
    }

    private static android.content.SharedPreferences prefs(android.content.Context c) {
        return c.getSharedPreferences("flow_autosave", 0);
    }

    /** Remember app-file <-> Flow-copy pairs (tab separated) and the name|size of every copy
        we wrote, so delete sync and listings can tell our copies from the user's own files. */
    private static void recordPair(android.content.Context c, File src, File dst) {
        try {
            android.content.SharedPreferences sp = prefs(c);
            java.util.Set<String> pairs = new java.util.HashSet<String>(sp.getStringSet("pairs", new java.util.HashSet<String>()));
            pairs.add(src.getAbsolutePath() + "\t" + dst.getAbsolutePath());
            java.util.Set<String> ours = new java.util.HashSet<String>(sp.getStringSet("ours", new java.util.HashSet<String>()));
            ours.add(dst.getName() + "|" + dst.length());
            sp.edit().putStringSet("pairs", pairs).putStringSet("ours", ours).apply();
        } catch (Throwable t) { }
    }

    /** Drop our own auto-saved copies from a listing of the Flow folder. */
    public static File[] filterOurs(File[] files) {
        try {
            android.content.Context c = S.ctx;
            if (c == null || files == null) return files;
            java.util.Set<String> ours = prefs(c).getStringSet("ours", new java.util.HashSet<String>());
            if (ours.isEmpty()) return files;
            java.util.List<File> keep = new java.util.ArrayList<File>();
            for (File f : files) {
                if (f == null || !f.isFile() || !ours.contains(f.getName() + "|" + f.length())) keep.add(f);
            }
            return keep.toArray(new File[0]);
        } catch (Throwable t) {
            return files;
        }
    }

    /** A file was deleted inside the app: delete its Flow copy too, if we made one. */
    public static void onAppDelete(final File f) {
        try {
            final android.content.Context c = S.ctx;
            if (c == null || f == null) return;
            new Thread(new Runnable() {
                @Override public void run() {
                    try {
                        // A delete happened in the app: schedule a scan so syncPairs catches
                        // anything the pair lookup below does not (and the reverse direction).
                        autoSave();
                        android.content.SharedPreferences sp = prefs(c);
                        java.util.Set<String> pairs = new java.util.HashSet<String>(sp.getStringSet("pairs", new java.util.HashSet<String>()));
                        String hit = null;
                        for (String p : pairs) {
                            int t = p.indexOf('\t');
                            if (t <= 0) continue;
                            if (p.substring(0, t).equals(f.getAbsolutePath())) { hit = p; break; }
                        }
                        if (hit == null) return;
                        File copy = new File(hit.substring(hit.indexOf('\t') + 1));
                        if (copy.exists()) copy.delete();
                        pairs.remove(hit);
                        sp.edit().putStringSet("pairs", pairs).apply();
                        toast(c, "Removed from Flow too");
                    } catch (Throwable t) { }
                }
            }).start();
        } catch (Throwable t) { }
    }

    /** Two-way delete sync: a pair whose Flow copy was deleted loses its app file (and its download
        job); a pair whose app file was deleted loses its Flow copy; dead pairs are dropped. */
    private static void syncPairs(android.content.Context c) {
        try {
            android.content.SharedPreferences sp = prefs(c);
            java.util.Set<String> pairs = new java.util.HashSet<String>(sp.getStringSet("pairs", new java.util.HashSet<String>()));
            boolean changed = false;
            boolean jobsChanged = false;
            java.util.Iterator<String> it = pairs.iterator();
            while (it.hasNext()) {
                String p = it.next();
                int t = p.indexOf('\t');
                if (t <= 0) { it.remove(); changed = true; continue; }
                File app = new File(p.substring(0, t));
                File copy = new File(p.substring(t + 1));
                if (app.exists() && !copy.exists()) {
                    app.delete();
                    if (removeJob(app.getAbsolutePath())) jobsChanged = true;
                    it.remove();
                    changed = true;
                    toast(c, "Removed from Flow downloads too");
                } else if (!app.exists() && copy.exists()) {
                    copy.delete();
                    it.remove();
                    changed = true;
                } else if (!app.exists() && !copy.exists()) {
                    it.remove();
                    changed = true;
                }
            }
            if (changed) sp.edit().putStringSet("pairs", pairs).apply();
            if (jobsChanged) {
                try { Mgr.persist(); } catch (Throwable t) { }
                try { Mgr.notifyChange(); } catch (Throwable t) { }
            }
        } catch (Throwable t) { }
    }

    /** Remove the download job that owns this path; true if one was removed. */
    private static boolean removeJob(String path) {
        try {
            synchronized (Mgr.jobs) {
                java.util.Iterator it = Mgr.jobs.iterator();
                while (it.hasNext()) {
                    Job j = (Job) it.next();
                    if (path.equals(j.path)) { it.remove(); return true; }
                }
            }
        } catch (Throwable t) { }
        return false;
    }

    /** Manual "Save to device": same single destination as auto-save (root Flow folder). */
    public static void saveDevice(android.content.Context c, File f) {
        if (S.sharedAllowed()) {
            final android.content.Context cc = c; final File ff = f;
            new Thread(new Runnable() {
                @Override public void run() { saveOne(cc, ff); }
            }).start();
        } else {
            Actions.saveToDevice(c, f);
        }
    }

    private static final Object SAVE_LOCK = new Object();

    /** Existing Flow copy of this app file (from the pair registry), or null. */
    private static File existingCopy(android.content.Context c, File f) {
        try {
            String p = f.getAbsolutePath();
            for (String s : prefs(c).getStringSet("pairs", new java.util.HashSet<String>())) {
                int t = s.indexOf('\t');
                if (t > 0 && s.substring(0, t).equals(p)) {
                    File d = new File(s.substring(t + 1));
                    if (d.exists() && d.length() == f.length()) return d;
                }
            }
        } catch (Throwable t) { }
        return null;
    }

    /** Copies f to the root Flow folder exactly once: a second request for the same file
        (auto-save scan racing a manual Save to device, or a repeat tap) finds the pair and does nothing. */
    static void saveOne(android.content.Context c, File f) {
        String msg;
        synchronized (SAVE_LOCK) {
            try {
                if (existingCopy(c, f) != null) {
                    msg = "Saved to Flow";
                } else {
                    File dst = copyOut(c, f);
                    recordPair(c, f, dst);
                    msg = "Saved to Flow";
                }
            } catch (Throwable t) {
                msg = "Auto-save failed: " + t;
            }
        }
        toast(c, msg);
    }

    /** The app's own UI-thread pattern: the shared main Handler in Mgr plus Ui.toast. */
    static void toast(final android.content.Context c, final String m) {
        try {
            android.os.Handler h = Mgr.main;
            if (h == null) return;
            h.post(new Runnable() {
                @Override public void run() {
                    try { Ui.toast(c, m); } catch (Throwable t) { }
                }
            });
        } catch (Throwable t) { }
    }

    /** Single destination: the root Flow folder at /storage/emulated/0/Flow, via all-files access.
        Written under a temp name and renamed when complete, so nobody picks a half-copied file. */
    static File copyOut(android.content.Context c, File f) throws Exception {
        if (!S.sharedAllowed()) throw new Exception("all-files access is off - enable it for Flow in system settings");
        if (f.length() == 0) throw new Exception("source file is empty");
        File dir = S.shared();
        dir.mkdirs();
        if (!dir.isDirectory()) throw new Exception("cannot open the Flow folder");
        File out = S.unique(dir, f.getName());
        File tmp = new File(dir, out.getName() + ".flowtmp");
        java.io.FileOutputStream os = new java.io.FileOutputStream(tmp);
        java.io.FileInputStream in = new java.io.FileInputStream(f);
        byte[] b = new byte[65536]; int n;
        while ((n = in.read(b)) > 0) os.write(b, 0, n);
        in.close(); os.close();
        if (tmp.length() != f.length()) { tmp.delete(); throw new Exception("copy incomplete (" + tmp.length() + " of " + f.length() + " bytes)"); }
        if (!tmp.renameTo(out)) { tmp.delete(); throw new Exception("could not finish the copy"); }
        return out;
    }

    /** Remove background, then verify the saved PNG really has transparency; otherwise report a real error
        instead of keeping an unchanged picture. 1 = ok, 0 = no person, -1 = failed. */
    static int cutChecked(android.content.Context c, File in, File out) {
        int r = Segmenter.cutPerson(c, in, out);
        if (r != 1) return r;
        try {
            android.graphics.Bitmap b = android.graphics.BitmapFactory.decodeFile(out.getAbsolutePath());
            if (b == null) return -1;
            boolean transparent = false;
            if (b.hasAlpha()) {
                int w = b.getWidth(), h = b.getHeight();
                for (int y = 0; y < h && !transparent; y += Math.max(1, h / 64)) {
                    for (int x = 0; x < w; x += Math.max(1, w / 64)) {
                        if ((b.getPixel(x, y) >>> 24) < 250) { transparent = true; break; }
                    }
                }
            }
            b.recycle();
            if (!transparent) { out.delete(); return -1; }
        } catch (Throwable t) { }
        return 1;
    }
}
