package com.jo0sef.flow;

import android.app.Notification;
import android.app.NotificationChannel;
import android.app.NotificationManager;
import android.app.PendingIntent;
import android.app.Service;
import android.content.Context;
import android.content.Intent;
import android.graphics.Bitmap;
import android.graphics.Canvas;
import android.graphics.Paint;
import android.graphics.Typeface;
import android.graphics.drawable.Icon;
import android.media.MediaMetadata;
import android.media.session.MediaSession;
import android.media.session.PlaybackState;
import android.os.Build;
import android.os.Handler;
import android.os.IBinder;
import android.os.Looper;

import java.io.File;

/* Playback service: media notification with previous, play/pause, next, speed and stop. Rewritten from the 1.5.21 smali. */
public class PlayService extends Service {
    static String lastPath = "";
    static boolean running;
    static MediaSession session;

    @Override
    public IBinder onBind(Intent intent) {
        return null;
    }

    static void sync(Context context) {
        if (context == null) {
            return;
        }
        try {
            if (Player.active()) {
                Intent intent = new Intent(context, PlayService.class);
                if (Build.VERSION.SDK_INT >= 26) {
                    context.startForegroundService(intent);
                } else {
                    context.startService(intent);
                }
            } else if (running) {
                context.stopService(new Intent(context, PlayService.class));
            }
        } catch (Exception unused) {
        }
    }

    static String speedText() {
        float sp = PlayerView.curSpeed > 0 ? PlayerView.curSpeed : Player.speed;
        return PlayerView.speedLabel(sp);
    }

    /* Next speed in the list, same rule as the player's speed button. */
    static void cycleSpeed() {
        float cur = PlayerView.curSpeed > 0 ? PlayerView.curSpeed : Player.speed;
        int idx = 0;
        float best = 99f;
        for (int i = 0; i < PlayerView.SPEEDS.length; i++) {
            float d = Math.abs(PlayerView.SPEEDS[i] - cur);
            if (d < best) { best = d; idx = i; }
        }
        float next = PlayerView.SPEEDS[(idx + 1) % PlayerView.SPEEDS.length];
        PlayerView.curSpeed = next;
        PlayerView.applySpeed(next);
        try { S.sp.edit().putFloat("playspeed", next).apply(); } catch (Throwable t) { }
        Player.changed();
    }

    static void say(final String m) {
        try {
            new Handler(Looper.getMainLooper()).post(new Runnable() {
                public void run() {
                    try { android.widget.Toast.makeText(S.ctx, m, android.widget.Toast.LENGTH_SHORT).show(); } catch (Throwable t) { }
                }
            });
        } catch (Throwable t) { }
    }

    /* Runs on the main thread, like the app's own auto-next does. */
    static void goTrack(final boolean forward) {
        new Handler(Looper.getMainLooper()).post(new Runnable() {
            public void run() {
                String err = null;
                File target = null;
                int siblings = -1;
                try {
                    final String cur = Player.path;
                    if (cur == null || cur.length() == 0) { say("No track is loaded"); return; }
                    File f = new File(cur);
                    if (forward) {
                        target = Player.nextOf(cur);
                    } else {
                        File dir = f.getParentFile();
                        File[] all = dir == null ? null : dir.listFiles();
                        if (all != null) {
                            int kind = S.kind(f);
                            siblings = 0;
                            for (File c : all) {
                                if (c.isFile() && !c.getName().startsWith(".") && S.kind(c) == kind) {
                                    siblings++;
                                    if (!c.getAbsolutePath().equals(f.getAbsolutePath()) && siblings < 600) {
                                        File n = Player.nextOf(c.getAbsolutePath());
                                        if (n != null && n.getAbsolutePath().equals(f.getAbsolutePath())) { target = c; break; }
                                    }
                                }
                            }
                        }
                    }
                } catch (Throwable t) {
                    err = t.getClass().getSimpleName();
                }
                if (target == null) {
                    if (err != null) say("Track change failed: " + err);
                    else say(forward ? "No next track in this folder" : "No previous track in this folder");
                    if (!forward) { try { Player.seek(0); } catch (Throwable t) { } }
                    return;
                }
                try {
                    Player.switching = true;
                    try {
                        Player.start(S.ctx, target);
                    } finally {
                        Player.switching = false;
                    }
                } catch (Throwable t) {
                    say("Track change failed: " + t.getClass().getSimpleName());
                }
            }
        });
    }

    static void previous() {
        if (Player.pos() > 3000) Player.seek(0);
        else goTrack(false);
    }

    static Icon speedIcon(Context c) {
        try {
            String t = speedText();
            int w = 96;
            Bitmap b = Bitmap.createBitmap(w, w, Bitmap.Config.ARGB_8888);
            Canvas cv = new Canvas(b);
            Paint p = new Paint(Paint.ANTI_ALIAS_FLAG);
            p.setColor(0xFFFFFFFF);
            p.setTypeface(Typeface.DEFAULT_BOLD);
            p.setTextAlign(Paint.Align.CENTER);
            p.setTextSize(t.length() > 3 ? 40f : 48f);
            cv.drawText(t, w / 2f, w / 2f + 16f, p);
            return Icon.createWithBitmap(b);
        } catch (Throwable e) {
            return Icon.createWithResource(c, R.drawable.ic_speed);
        }
    }

    int res(String name, int fallback) {
        try {
            int id = getResources().getIdentifier(name, "drawable", getPackageName());
            return id != 0 ? id : fallback;
        } catch (Throwable t) {
            return fallback;
        }
    }

    PendingIntent act(int code, String action) {
        return PendingIntent.getService(this, code, new Intent(this, PlayService.class).setAction(action), 201326592);
    }

    @Override
    public int onStartCommand(Intent intent, int i, int i2) {
        String action = intent == null ? null : intent.getAction();
        if ("flow.toggle".equals(action)) {
            Player.toggle();
        } else if ("flow.next".equals(action)) {
            goTrack(true);
        } else if ("flow.prev".equals(action)) {
            previous();
        } else if ("flow.speed".equals(action)) {
            cycleSpeed();
        } else if ("flow.stop".equals(action)) {
            Player.stop();
            stopSelf();
            return 2;
        }
        if (!Player.active()) {
            stopForeground(true);
            stopSelf();
            return 2;
        }
        running = true;
        NotificationManager nm = (NotificationManager) getSystemService("notification");
        if (Build.VERSION.SDK_INT >= 26) {
            nm.createNotificationChannel(new NotificationChannel("play", "Playback", 2));
        }
        if (session == null) {
            MediaSession ms = new MediaSession(this, "Flow");
            session = ms;
            ms.setCallback(new MediaSession.Callback() {
                @Override public void onPlay() { if (!Player.playing()) Player.toggle(); }
                @Override public void onPause() { if (Player.playing()) Player.toggle(); }
                @Override public void onSeekTo(long j) { Player.seek((int) j); }
                @Override public void onStop() { Player.stop(); }
                @Override public void onFastForward() { Player.skip(10000); }
                @Override public void onRewind() { Player.skip(-10000); }
                @Override public void onSkipToNext() { goTrack(true); }
                @Override public void onSkipToPrevious() { previous(); }
                @Override public void onCustomAction(String a, android.os.Bundle e) { if ("flow.speed".equals(a)) cycleSpeed(); }
            });
            session.setActive(true);
        }
        String ttl = Player.title;
        if (ttl == null || ttl.length() == 0) {
            try {
                String pth = Player.path;
                if (pth != null && pth.length() > 0) ttl = S.baseName(new File(pth).getName());
            } catch (Throwable t) { }
        }
        if (ttl == null || ttl.length() == 0) ttl = "Flow";
        String sub = "Flow";
        float spNow = PlayerView.curSpeed > 0 ? PlayerView.curSpeed : Player.speed;
        if (Math.abs(spNow - 1.0f) > 0.01f) sub = "Flow - " + speedText();
        MediaMetadata.Builder mb = new MediaMetadata.Builder()
                .putString("android.media.metadata.TITLE", ttl)
                .putString("android.media.metadata.DISPLAY_TITLE", ttl)
                .putString("android.media.metadata.DISPLAY_SUBTITLE", sub)
                .putString("android.media.metadata.ARTIST", sub)
                .putLong("android.media.metadata.DURATION", Player.dur());
        if (Player.cover != null) {
            mb.putBitmap("android.media.metadata.ALBUM_ART", Player.cover).putBitmap("android.media.metadata.ART", Player.cover);
        }
        session.setMetadata(mb.build());
        boolean playing = Player.playing();
        PlaybackState.Builder pb = new PlaybackState.Builder()
                .setActions(847L | 16L | 32L)
                .setState(playing ? 3 : 2, Player.pos(), playing ? spNow : 0.0f)
                .addCustomAction(new PlaybackState.CustomAction.Builder("flow.speed", speedText(), R.drawable.ic_speed).build());
        session.setPlaybackState(pb.build());
        Intent mi = new Intent(this, MainActivity.class);
        mi.setFlags(603979776);
        PendingIntent open = PendingIntent.getActivity(this, 0, mi, 201326592);
        Notification.Builder nb = Build.VERSION.SDK_INT >= 26 ? new Notification.Builder(this, "play") : new Notification.Builder(this);
        nb.setSmallIcon(R.drawable.ic_music)
                .setContentTitle(ttl)
                .setContentText(sub)
                .setContentIntent(open)
                .setOngoing(playing)
                .setVisibility(1)
                .addAction(new Notification.Action.Builder(Icon.createWithResource(this, res("ic_prev", R.drawable.ic_back)), "Previous", act(3, "flow.prev")).build())
                .addAction(new Notification.Action.Builder(Icon.createWithResource(this, playing ? R.drawable.ic_pause : R.drawable.ic_play), playing ? "Pause" : "Play", act(1, "flow.toggle")).build())
                .addAction(new Notification.Action.Builder(Icon.createWithResource(this, res("ic_next", R.drawable.ic_chevron)), "Next", act(4, "flow.next")).build())
                .addAction(new Notification.Action.Builder(speedIcon(this), "Speed " + speedText(), act(5, "flow.speed")).build())
                .addAction(new Notification.Action.Builder(Icon.createWithResource(this, R.drawable.ic_close), "Stop", act(2, "flow.stop")).build())
                .setStyle(new Notification.MediaStyle().setMediaSession(session.getSessionToken()).setShowActionsInCompactView(0, 1, 2));
        if (Player.cover != null) {
            nb.setLargeIcon(Player.cover);
        }
        try {
            startForeground(2, nb.build());
        } catch (Exception unused) {
        }
        return 2;
    }

    @Override
    public void onDestroy() {
        running = false;
        MediaSession ms = session;
        if (ms != null) {
            ms.release();
            session = null;
        }
        super.onDestroy();
    }
}
