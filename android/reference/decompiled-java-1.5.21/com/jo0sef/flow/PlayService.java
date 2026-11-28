package com.jo0sef.flow;
/* loaded from: classes.dex */
public class PlayService extends android.app.Service {
    static java.lang.String lastPath = "";
    static boolean running;
    static android.media.session.MediaSession session;

    @Override // android.app.Service
    public android.os.IBinder onBind(android.content.Intent intent) {
        return null;
    }

    /* JADX INFO: Access modifiers changed from: package-private */
    public static void sync(android.content.Context context) {
        if (context == null) {
            return;
        }
        try {
            if (com.jo0sef.flow.Player.active()) {
                android.content.Intent intent = new android.content.Intent(context, com.jo0sef.flow.PlayService.class);
                if (android.os.Build.VERSION.SDK_INT >= 26) {
                    context.startForegroundService(intent);
                } else {
                    context.startService(intent);
                }
            } else if (running) {
                context.stopService(new android.content.Intent(context, com.jo0sef.flow.PlayService.class));
            }
        } catch (java.lang.Exception unused) {
        }
    }

    @Override // android.app.Service
    public int onStartCommand(android.content.Intent intent, int i, int i2) {
        java.lang.String action = intent == null ? null : intent.getAction();
        if ("flow.toggle".equals(action)) {
            com.jo0sef.flow.Player.toggle();
        } else if ("flow.stop".equals(action)) {
            com.jo0sef.flow.Player.stop();
            stopSelf();
            return 2;
        }
        if (!com.jo0sef.flow.Player.active()) {
            stopForeground(true);
            stopSelf();
            return 2;
        }
        running = true;
        android.app.NotificationManager notificationManager = (android.app.NotificationManager) getSystemService("notification");
        if (android.os.Build.VERSION.SDK_INT >= 26) {
            notificationManager.createNotificationChannel(new android.app.NotificationChannel("play", "Playback", 2));
        }
        if (session == null) {
            android.media.session.MediaSession mediaSession = new android.media.session.MediaSession(this, "Flow");
            session = mediaSession;
            mediaSession.setCallback(new android.media.session.MediaSession.Callback() { // from class: com.jo0sef.flow.PlayService.1
                @Override // android.media.session.MediaSession.Callback
                public void onPlay() {
                    if (com.jo0sef.flow.Player.playing()) {
                        return;
                    }
                    com.jo0sef.flow.Player.toggle();
                }

                @Override // android.media.session.MediaSession.Callback
                public void onPause() {
                    if (com.jo0sef.flow.Player.playing()) {
                        com.jo0sef.flow.Player.toggle();
                    }
                }

                @Override // android.media.session.MediaSession.Callback
                public void onSeekTo(long j) {
                    com.jo0sef.flow.Player.seek((int) j);
                }

                @Override // android.media.session.MediaSession.Callback
                public void onStop() {
                    com.jo0sef.flow.Player.stop();
                }

                @Override // android.media.session.MediaSession.Callback
                public void onFastForward() {
                    com.jo0sef.flow.Player.skip(10000);
                }

                @Override // android.media.session.MediaSession.Callback
                public void onRewind() {
                    com.jo0sef.flow.Player.skip(-10000);
                }
            });
            session.setActive(true);
        }
        android.media.MediaMetadata.Builder putLong = new android.media.MediaMetadata.Builder().putString("android.media.metadata.TITLE", com.jo0sef.flow.Player.title).putString("android.media.metadata.ARTIST", "Flow").putLong("android.media.metadata.DURATION", com.jo0sef.flow.Player.dur());
        if (com.jo0sef.flow.Player.cover != null) {
            putLong.putBitmap("android.media.metadata.ALBUM_ART", com.jo0sef.flow.Player.cover).putBitmap("android.media.metadata.ART", com.jo0sef.flow.Player.cover);
        }
        session.setMetadata(putLong.build());
        boolean playing = com.jo0sef.flow.Player.playing();
        session.setPlaybackState(new android.media.session.PlaybackState.Builder().setActions(847L).setState(playing ? 3 : 2, com.jo0sef.flow.Player.pos(), playing ? com.jo0sef.flow.Player.speed : 0.0f).build());
        android.content.Intent intent2 = new android.content.Intent(this, com.jo0sef.flow.MainActivity.class);
        intent2.setFlags(603979776);
        android.app.PendingIntent activity = android.app.PendingIntent.getActivity(this, 0, intent2, 201326592);
        android.app.PendingIntent service = android.app.PendingIntent.getService(this, 1, new android.content.Intent(this, com.jo0sef.flow.PlayService.class).setAction("flow.toggle"), 201326592);
        android.app.PendingIntent service2 = android.app.PendingIntent.getService(this, 2, new android.content.Intent(this, com.jo0sef.flow.PlayService.class).setAction("flow.stop"), 201326592);
        android.app.Notification.Builder builder = android.os.Build.VERSION.SDK_INT >= 26 ? new android.app.Notification.Builder(this, "play") : new android.app.Notification.Builder(this);
        builder.setSmallIcon(com.jo0sef.flow.R.drawable.ic_music).setContentTitle(com.jo0sef.flow.Player.title).setContentText("Flow").setContentIntent(activity).setOngoing(playing).setVisibility(1).addAction(new android.app.Notification.Action.Builder(android.graphics.drawable.Icon.createWithResource(this, playing ? com.jo0sef.flow.R.drawable.ic_pause : com.jo0sef.flow.R.drawable.ic_play), playing ? "Pause" : "Play", service).build()).addAction(new android.app.Notification.Action.Builder(android.graphics.drawable.Icon.createWithResource(this, (int) com.jo0sef.flow.R.drawable.ic_close), "Stop", service2).build()).setStyle(new android.app.Notification.MediaStyle().setMediaSession(session.getSessionToken()).setShowActionsInCompactView(0, 1));
        if (com.jo0sef.flow.Player.cover != null) {
            builder.setLargeIcon(com.jo0sef.flow.Player.cover);
        }
        try {
            startForeground(2, builder.build());
        } catch (java.lang.Exception unused) {
        }
        return 2;
    }

    @Override // android.app.Service
    public void onDestroy() {
        running = false;
        android.media.session.MediaSession mediaSession = session;
        if (mediaSession != null) {
            mediaSession.release();
            session = null;
        }
        super.onDestroy();
    }
}
