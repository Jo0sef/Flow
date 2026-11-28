package com.jo0sef.flow;
/* loaded from: classes.dex */
public class FlowService extends android.app.Service {
    static boolean running;
    android.net.wifi.WifiManager.WifiLock wfl;
    android.os.PowerManager.WakeLock wl;

    static void ensureLoaded() {
    }

    @Override // android.app.Service
    public android.os.IBinder onBind(android.content.Intent intent) {
        return null;
    }

    void locks(boolean z) {
        try {
            if (z) {
                if (this.wl == null) {
                    android.os.PowerManager.WakeLock newWakeLock = ((android.os.PowerManager) getSystemService("power")).newWakeLock(1, "flow:dl");
                    this.wl = newWakeLock;
                    newWakeLock.setReferenceCounted(false);
                }
                if (!this.wl.isHeld()) {
                    this.wl.acquire(21600000L);
                }
                if (this.wfl == null) {
                    android.net.wifi.WifiManager.WifiLock createWifiLock = ((android.net.wifi.WifiManager) getApplicationContext().getSystemService("wifi")).createWifiLock(3, "flow:dl");
                    this.wfl = createWifiLock;
                    createWifiLock.setReferenceCounted(false);
                }
                if (this.wfl.isHeld()) {
                    return;
                }
                this.wfl.acquire();
                return;
            }
            android.os.PowerManager.WakeLock wakeLock = this.wl;
            if (wakeLock != null && wakeLock.isHeld()) {
                this.wl.release();
            }
            android.net.wifi.WifiManager.WifiLock wifiLock = this.wfl;
            if (wifiLock == null || !wifiLock.isHeld()) {
                return;
            }
            this.wfl.release();
        } catch (java.lang.Exception unused) {
        }
    }

    /* JADX INFO: Access modifiers changed from: package-private */
    public static void sync(android.content.Context context) {
        if (context == null) {
            return;
        }
        try {
            if (com.jo0sef.flow.Mgr.activeCount() > 0) {
                if (!com.jo0sef.flow.S.sp.getBoolean("battprompt", false) && com.jo0sef.flow.MainActivity.cur != null) {
                    com.jo0sef.flow.S.sp.edit().putBoolean("battprompt", true).apply();
                    com.jo0sef.flow.MainActivity.cur.askBattery();
                }
                android.content.Intent intent = new android.content.Intent(context, com.jo0sef.flow.FlowService.class);
                if (android.os.Build.VERSION.SDK_INT >= 26) {
                    context.startForegroundService(intent);
                } else {
                    context.startService(intent);
                }
            } else if (running) {
                context.stopService(new android.content.Intent(context, com.jo0sef.flow.FlowService.class));
            }
        } catch (java.lang.Exception unused) {
        }
    }

    @Override // android.app.Service
    public int onStartCommand(android.content.Intent intent, int i, int i2) {
        running = true;
        locks(true);
        if (intent == null) {
            com.jo0sef.flow.S.init(this);
            com.jo0sef.flow.Mgr.load();
            com.jo0sef.flow.Mgr.resumePending();
        }
        android.app.NotificationManager notificationManager = (android.app.NotificationManager) getSystemService("notification");
        if (android.os.Build.VERSION.SDK_INT >= 26) {
            notificationManager.createNotificationChannel(new android.app.NotificationChannel("dl", "Downloads", 2));
        }
        int activeCount = com.jo0sef.flow.Mgr.activeCount();
        long j = 0;
        long j2 = 0;
        for (com.jo0sef.flow.Job job : com.jo0sef.flow.Mgr.jobs) {
            if (!job.hidden && (job.state == 0 || job.state == 1 || job.state == 5)) {
                j2 += job.progress();
                j += job.size();
            }
        }
        android.content.Intent intent2 = new android.content.Intent(this, com.jo0sef.flow.MainActivity.class);
        intent2.setFlags(603979776);
        android.app.PendingIntent activity = android.app.PendingIntent.getActivity(this, 0, intent2, 201326592);
        android.app.Notification.Builder builder = android.os.Build.VERSION.SDK_INT >= 26 ? new android.app.Notification.Builder(this, "dl") : new android.app.Notification.Builder(this);
        android.app.Notification.Builder ongoing = builder.setSmallIcon(com.jo0sef.flow.R.drawable.ic_download).setContentTitle("Flow").setContentText(activeCount + " " + com.jo0sef.flow.S.l("downloading", "بيتحمّل")).setContentIntent(activity).setOngoing(true);
        int i3 = (j > 0L ? 1 : (j == 0L ? 0 : -1));
        ongoing.setProgress(i3 > 0 ? 1000 : 0, i3 > 0 ? (int) ((j2 * 1000) / j) : 0, i3 <= 0);
        try {
            startForeground(1, builder.build());
        } catch (java.lang.Exception unused) {
        }
        return 2;
    }

    @Override // android.app.Service
    public void onDestroy() {
        running = false;
        locks(false);
        super.onDestroy();
    }

    @Override // android.app.Service
    public void onTaskRemoved(android.content.Intent intent) {
        super.onTaskRemoved(intent);
    }
}
