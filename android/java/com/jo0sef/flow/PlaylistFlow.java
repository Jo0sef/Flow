package com.jo0sef.flow;

import android.app.AlertDialog;
import android.content.DialogInterface;
import android.os.Handler;
import android.os.Looper;
import org.json.JSONArray;
import org.json.JSONObject;
import java.util.concurrent.CountDownLatch;
import java.util.concurrent.TimeUnit;

/* Download a whole YouTube playlist: read the list, pick a quality once, queue every video. */
public class PlaylistFlow {
    static final Handler MAIN = new Handler(Looper.getMainLooper());
    static volatile boolean running = false;
    static final int MAX_ITEMS = 300;

    /* Called first thing in MainActivity.startLinkEx. True when the link is a playlist and was handled here. */
    public static boolean intercept(final MainActivity a, final String url) {
        try {
            if (url == null) return false;
            if (isMixWatch(url)) {
                if (running) { Ui.toast(a, S.l("A playlist is already being added", "فيه قايمة تشغيل بتتضاف دلوقتي")); return true; }
                askMix(a, url);
                return true;
            }
            if (!isPlaylist(url)) return false;
            readList(a, url);
            return true;
        } catch (Throwable t) {
            return false;
        }
    }

    static void readList(final MainActivity a, final String url) {
        try {
            if (running) {
                Ui.toast(a, S.l("A playlist is already being added", "فيه قايمة تشغيل بتتضاف دلوقتي"));
                return;
            }
            final AlertDialog busy = Ui.busy(a, S.l("Reading the playlist...", "بقرا قايمة التشغيل..."));
            Engine.extract(url, new Engine.Result() {
                @Override public void on(final JSONObject info, final String err) {
                    MAIN.post(new Runnable() {
                        @Override public void run() {
                            try { busy.dismiss(); } catch (Throwable t) { }
                            if (info == null || !info.optBoolean("playlist") || info.optJSONArray("items") == null) {
                                String msg = err != null ? localize(err) : S.l("Could not read this playlist.", "معرفتش أقرا قايمة التشغيل دي.");
                                Ui.show(Ui.builder(a).setTitle(S.l("Could not read this link", "معرفتش أقرا الرابط ده")).setMessage(msg).setPositiveButton("OK", null).create());
                                return;
                            }
                            choose(a, info);
                        }
                    });
                }
            });
        } catch (Throwable t) {
        }
    }

    /* Replace the machine codes from extractors.js with a message in the app language. */
    public static String localize(String msg) {
        if (msg == null) return null;
        if (msg.startsWith("AGE_RESTRICTED")) {
            return S.l("This video is age-restricted. YouTube only plays it for signed-in accounts, so Flow cannot download it.",
                "الفيديو ده متقيّد بالعمر. يوتيوب بيشغّله للحسابات المسجّلة بس، فمقدرش أنزّله.");
        }
        if (msg.startsWith("MIX_NEEDS_LOGIN")) {
            return S.l("This Mix is personal (My Mix) or not available without signing in, so Flow cannot read it.",
                "الميكس ده شخصي (My Mix) أو مش متاح من غير تسجيل دخول، فمقدرش أقراه.");
        }
        return msg;
    }

    static boolean isMixWatch(String u) {
        String s = u.toLowerCase();
        return s.matches("^https?://([a-z0-9-]+\\.)*youtube\\.com/watch\\?.*") && s.matches(".*[?&]list=rd[a-z0-9_-]+.*") && s.matches(".*[?&]v=[a-z0-9_-]{11}.*");
    }

    static String param(String u, String key) {
        java.util.regex.Matcher m = java.util.regex.Pattern.compile("[?&]" + key + "=([A-Za-z0-9_-]+)").matcher(u);
        return m.find() ? m.group(1) : null;
    }

    /* A video link that carries a Mix: ask whether to take the one video or the Mix. */
    static void askMix(final MainActivity a, final String url) {
        final String v = param(url, "v"), list = param(url, "list");
        final String single = "https://www.youtube.com/watch?v=" + v;
        final String mix = "https://www.youtube.com/playlist?list=" + list + "&v=" + v;
        AlertDialog.Builder b = Ui.builder(a)
            .setTitle(S.l("This video is in a Mix", "الفيديو ده جوه ميكس"))
            .setMessage(S.l("Download only this video, or the Mix (up to 50 videos)?", "تنزّل الفيديو ده بس، ولا الميكس كله (لحد 50 فيديو)؟"));
        b.setPositiveButton(S.l("This video only", "الفيديو ده بس"), new DialogInterface.OnClickListener() {
            @Override public void onClick(DialogInterface d, int i) { a.startLinkEx(single, false); }
        });
        b.setNegativeButton(S.l("Mix (up to 50)", "الميكس (لحد 50)"), new DialogInterface.OnClickListener() {
            @Override public void onClick(DialogInterface d, int i) { readList(a, mix); }
        });
        b.setNeutralButton(S.l("Cancel", "إلغاء"), null);
        Ui.show(b.create());
    }

    static boolean isPlaylist(String u) {
        String s = u.toLowerCase();
        return s.matches("^https?://([a-z0-9-]+\\.)*youtube\\.com/playlist\\?.*list=[a-z0-9_-]+.*");
    }

    static JSONArray pendingItems = null;
    static int pendingN = 0;

    /* Same "Choose quality" screen as a single video (PickerView), with one row per quality. */
    static void choose(final MainActivity a, final JSONObject info) {
        try {
            final JSONArray items = info.optJSONArray("items");
            int total = items.length();
            final int n = Math.min(total, MAX_ITEMS);
            boolean mix = info.optBoolean("mix");
            String kind = mix ? S.l("Mix", "ميكس") : S.l("Playlist", "قايمة تشغيل");
            String title = info.optString("title", kind) + " · " + n + S.l(" videos", " فيديو");
            String sub = total > n ? S.l("The first " + MAX_ITEMS + " of " + total, "أول " + MAX_ITEMS + " من " + total) : kind;
            String thumb = items.optJSONObject(0) != null ? items.optJSONObject(0).optString("thumb", "") : "";
            String cnt = n + S.l(" videos", " فيديو");
            JSONArray fm = new JSONArray();
            fm.put(plRow("plvideo", S.l("Best quality", "أعلى جودة"), S.l("MP4 · up to 1080p (+ Audio)", "MP4 · لحد 1080p (+ صوت)"), 1080, cnt));
            fm.put(plRow("plvideo", "720p", S.l("MP4 · up to 720p (+ Audio)", "MP4 · لحد 720p (+ صوت)"), 720, cnt));
            fm.put(plRow("plvideo", "480p", S.l("MP4 · up to 480p (+ Audio)", "MP4 · لحد 480p (+ صوت)"), 480, cnt));
            fm.put(plRow("audio", S.l("Audio", "صوت"), S.l("M4A (taken from each video)", "M4A (مأخوذ من كل فيديو)"), 0, cnt));
            JSONObject pi = new JSONObject();
            pi.put("title", title);
            pi.put("uploader", sub);
            pi.put("thumb", thumb);
            pi.put("duration", 0);
            pi.put("formats", fm);
            pendingItems = items;
            pendingN = n;
            a.overlay(new PickerView(a, pi));
        } catch (Throwable t) {
            Ui.toast(a, S.l("Could not show the playlist", "معرفتش أعرض القايمة"));
        }
    }

    static JSONObject plRow(String kind, String label, String detail, int h, String cnt) throws Exception {
        JSONObject o = new JSONObject();
        o.put("kind", kind);
        o.put("label", label);
        o.put("detail", detail);
        o.put("height", h);
        o.put("plh", h);
        o.put("plsize", cnt);
        o.put("size", 0);
        return o;
    }

    /* Called from PickerView row building: playlist rows show the video count instead of a size. */
    public static String rowSize(JSONObject fmt, String dflt) {
        try { if (fmt != null && fmt.has("plsize")) return fmt.optString("plsize"); } catch (Throwable t) { }
        return dflt;
    }

    /* Called from PickerView.go(): true when the chosen row belongs to a playlist and was handled here. */
    public static boolean goPlaylist(MainActivity a, JSONObject fmt, JSONObject info, android.view.View v) {
        try {
            if (fmt == null || !fmt.has("plh") || pendingItems == null) return false;
            a.closeOverlay(v);
            start(a, pendingItems, pendingN, fmt.optInt("plh"));
            return true;
        } catch (Throwable t) {
            return false;
        }
    }

    /* Pick the format for the chosen quality. height 0 = audio only. */
    static JSONObject pick(JSONObject info, int height) {
        JSONArray f = info.optJSONArray("formats");
        if (f == null) return null;
        JSONObject best = null;
        int bestH = -1;
        for (int i = 0; i < f.length(); i++) {
            JSONObject o = f.optJSONObject(i);
            if (o == null) continue;
            String kind = o.optString("kind");
            if (height == 0) {
                if ("audio".equals(kind)) return o;
                continue;
            }
            if ("audio".equals(kind)) continue;
            int h = o.optInt("height", 0);
            if (h > height) continue;
            if (h > bestH || (h == bestH && "muxed".equals(kind))) { best = o; bestH = h; }
        }
        if (best == null && height != 0) {
            // nothing at or below the limit: take the smallest one available
            int lo = Integer.MAX_VALUE;
            for (int i = 0; i < f.length(); i++) {
                JSONObject o = f.optJSONObject(i);
                if (o == null || "audio".equals(o.optString("kind"))) continue;
                int h = o.optInt("height", 0);
                if (h < lo) { lo = h; best = o; }
            }
        }
        return best;
    }

    static void start(final MainActivity a, final JSONArray items, final int n, final int height) {
        running = true;
        final boolean[] cancel = { false };
        AlertDialog.Builder pb = Ui.builder(a).setTitle(S.l("Adding playlist...", "بضيف قايمة التشغيل..."))
            .setMessage("0 / " + n)
            .setCancelable(false)
            .setNegativeButton(S.l("Stop", "وقف"), new DialogInterface.OnClickListener() {
                @Override public void onClick(DialogInterface d, int i) { cancel[0] = true; }
            });
        final AlertDialog dlg = Ui.show(pb.create());
        a.selectTab(1);
        new Thread(new Runnable() {
            @Override public void run() {
                int added = 0, failed = 0, age = 0;
                for (int i = 0; i < n && !cancel[0]; i++) {
                    JSONObject it = items.optJSONObject(i);
                    if (it == null) { failed++; continue; }
                    final String id = it.optString("id");
                    final int idx = i + 1;
                    MAIN.post(new Runnable() { @Override public void run() { try { dlg.setMessage(idx + " / " + n); } catch (Throwable t) { } } });
                    JSONObject info = fetch("https://www.youtube.com/watch?v=" + id);
                    if (info == null && lastErr != null && lastErr.startsWith("AGE_RESTRICTED")) { age++; failed++; continue; }
                    JSONObject fmt = info == null ? null : pick(info, height);
                    if (fmt == null) { failed++; continue; }
                    final JSONObject ff = fmt;
                    final String title = info.optString("title", it.optString("title"));
                    final String thumb = info.optString("thumb", it.optString("thumb"));
                    final CountDownLatch done = new CountDownLatch(1);
                    MAIN.post(new Runnable() { @Override public void run() {
                        try { Mgr.addFormat(ff, title, thumb); } catch (Throwable t) { }
                        done.countDown();
                    } });
                    try { done.await(10, TimeUnit.SECONDS); } catch (Exception e) { }
                    added++;
                    try { Thread.sleep(400); } catch (Exception e) { }
                }
                running = false;
                final int ad = added, fa = failed, ag = age;
                MAIN.post(new Runnable() { @Override public void run() {
                    try { dlg.dismiss(); } catch (Throwable t) { }
                    String m = S.l(ad + " added to downloads", "اتضاف " + ad + " للتنزيلات");
                    if (fa > 0) {
                        m += S.l(", " + fa + " skipped", "، و" + fa + " اتخطوا");
                        if (ag > 0) m += S.l(" (" + ag + " age-restricted)", " (" + ag + " متقيّد بالعمر)");
                    }
                    Ui.toast(a, m);
                } });
            }
        }).start();
    }

    /* Extract one video, waiting for the engine. Null when it fails. */
    static String lastErr = null;

    static JSONObject fetch(final String url) {
        lastErr = null;
        for (int attempt = 0; attempt < 2; attempt++) {
            final JSONObject[] out = { null };
            final String[] er = { null };
            final CountDownLatch latch = new CountDownLatch(1);
            MAIN.post(new Runnable() { @Override public void run() {
                try {
                    Engine.extract(url, new Engine.Result() {
                        @Override public void on(JSONObject info, String err) { out[0] = info; er[0] = err; latch.countDown(); }
                    });
                } catch (Throwable t) { latch.countDown(); }
            } });
            try { latch.await(90, TimeUnit.SECONDS); } catch (Exception e) { }
            if (out[0] != null) return out[0];
            lastErr = er[0];
            if (er[0] != null && er[0].startsWith("AGE_RESTRICTED")) return null;
            try { Thread.sleep(1500); } catch (Exception e) { }
        }
        return null;
    }
}
