package com.jo0sef.netscope;
/* loaded from: classes.dex */
public class Speed {
    static final java.lang.String[][] DL = {new java.lang.String[]{"https://speed.cloudflare.com/__down?bytes=25000000", "Cloudflare"}, new java.lang.String[]{"https://cachefly.cachefly.net/10mb.test", "CacheFly"}, new java.lang.String[]{"https://ash-speed.hetzner.com/100MB.bin", "Hetzner"}, new java.lang.String[]{"https://download.thinkbroadband.com/10MB.zip", "ThinkBroadband"}};
    static final java.lang.String[][] UL = {new java.lang.String[]{"https://speed.cloudflare.com/__up", "Cloudflare"}, new java.lang.String[]{"https://httpbin.org/post", "httpbin"}};
    final com.jo0sef.netscope.Speed.CB cb;
    volatile java.lang.String lastErr;
    final android.os.Handler main = new android.os.Handler(android.os.Looper.getMainLooper());
    final com.jo0sef.netscope.Speed.Result res = new com.jo0sef.netscope.Speed.Result();
    volatile boolean running;

    /* loaded from: classes.dex */
    interface CB {
        void done(com.jo0sef.netscope.Speed.Result result);

        void live(double d);

        void phase(java.lang.String str);
    }

    /* JADX INFO: Access modifiers changed from: package-private */
    /* loaded from: classes.dex */
    public static class Result {
        java.lang.String err;
        java.lang.String server;
        double ping = -1.0d;
        double jitter = 0.0d;
        double down = 0.0d;
        double up = 0.0d;
        long ts = java.lang.System.currentTimeMillis();

        Result() {
        }
    }

    /* JADX INFO: Access modifiers changed from: package-private */
    /* loaded from: classes.dex */
    public static class Run {
        final java.util.concurrent.atomic.AtomicLong bytes = new java.util.concurrent.atomic.AtomicLong();
        volatile boolean cancelled;

        Run() {
        }
    }

    /* JADX INFO: Access modifiers changed from: package-private */
    public Speed(com.jo0sef.netscope.Speed.CB cb) {
        this.cb = cb;
    }

    /* JADX INFO: Access modifiers changed from: package-private */
    public void start() {
        if (this.running) {
            return;
        }
        this.running = true;
        new java.lang.Thread(new java.lang.Runnable() { // from class: com.jo0sef.netscope.Speed$$ExternalSyntheticLambda1
            @Override // java.lang.Runnable
            public final void run() {
                com.jo0sef.netscope.Speed.this.run();
            }
        }).start();
    }

    void post(java.lang.Runnable runnable) {
        this.main.post(runnable);
    }

    /* JADX INFO: Access modifiers changed from: package-private */
    /* renamed from: lambda$run$0$com-jo0sef-netscope-Speed  reason: not valid java name */
    public /* synthetic */ void m184lambda$run$0$comjo0sefnetscopeSpeed() {
        this.cb.phase("Ping");
    }

    /* JADX INFO: Access modifiers changed from: package-private */
    public void run() {
        try {
            post(new java.lang.Runnable() { // from class: com.jo0sef.netscope.Speed$$ExternalSyntheticLambda2
                @Override // java.lang.Runnable
                public final void run() {
                    com.jo0sef.netscope.Speed.this.m184lambda$run$0$comjo0sefnetscopeSpeed();
                }
            });
            pingStage();
            this.res.down = 0.0d;
            java.lang.String str = null;
            int i = 0;
            java.lang.String str2 = null;
            while (true) {
                java.lang.String[][] strArr = DL;
                java.lang.String str3 = "no server reachable";
                if (i >= strArr.length) {
                    break;
                }
                post(new java.lang.Runnable() { // from class: com.jo0sef.netscope.Speed$$ExternalSyntheticLambda3
                    @Override // java.lang.Runnable
                    public final void run() {
                        com.jo0sef.netscope.Speed.this.m185lambda$run$1$comjo0sefnetscopeSpeed();
                    }
                });
                this.lastErr = null;
                double measure = measure(false, strArr[i][0], 9.0d);
                if (measure >= 0.0d) {
                    this.res.down = measure;
                    this.res.server = strArr[i][1];
                    str2 = null;
                    break;
                }
                java.lang.StringBuilder sb = new java.lang.StringBuilder();
                sb.append("Download failed: ");
                if (this.lastErr != null) {
                    str3 = this.lastErr;
                }
                sb.append(str3);
                str2 = sb.toString();
                i++;
            }
            int i2 = 0;
            java.lang.String str4 = null;
            while (true) {
                java.lang.String[][] strArr2 = UL;
                if (i2 >= strArr2.length) {
                    str = str4;
                    break;
                }
                post(new java.lang.Runnable() { // from class: com.jo0sef.netscope.Speed$$ExternalSyntheticLambda4
                    @Override // java.lang.Runnable
                    public final void run() {
                        com.jo0sef.netscope.Speed.this.m186lambda$run$2$comjo0sefnetscopeSpeed();
                    }
                });
                this.lastErr = null;
                double measure2 = measure(true, strArr2[i2][0], 8.0d);
                if (measure2 >= 0.0d) {
                    this.res.up = measure2;
                    break;
                }
                java.lang.StringBuilder sb2 = new java.lang.StringBuilder();
                sb2.append("Upload failed: ");
                sb2.append(this.lastErr != null ? this.lastErr : "no server reachable");
                str4 = sb2.toString();
                i2++;
            }
            com.jo0sef.netscope.Speed.Result result = this.res;
            if (str2 == null) {
                str2 = str;
            }
            result.err = str2;
        } catch (java.lang.Throwable th) {
            this.res.err = java.lang.String.valueOf(th.getMessage());
        }
        this.running = false;
        post(new java.lang.Runnable() { // from class: com.jo0sef.netscope.Speed$$ExternalSyntheticLambda5
            @Override // java.lang.Runnable
            public final void run() {
                com.jo0sef.netscope.Speed.this.m187lambda$run$3$comjo0sefnetscopeSpeed();
            }
        });
    }

    /* JADX INFO: Access modifiers changed from: package-private */
    /* renamed from: lambda$run$1$com-jo0sef-netscope-Speed  reason: not valid java name */
    public /* synthetic */ void m185lambda$run$1$comjo0sefnetscopeSpeed() {
        this.cb.phase("Download");
    }

    /* JADX INFO: Access modifiers changed from: package-private */
    /* renamed from: lambda$run$2$com-jo0sef-netscope-Speed  reason: not valid java name */
    public /* synthetic */ void m186lambda$run$2$comjo0sefnetscopeSpeed() {
        this.cb.phase("Upload");
    }

    /* JADX INFO: Access modifiers changed from: package-private */
    /* renamed from: lambda$run$3$com-jo0sef-netscope-Speed  reason: not valid java name */
    public /* synthetic */ void m187lambda$run$3$comjo0sefnetscopeSpeed() {
        this.cb.done(this.res);
    }

    void pingStage() {
        java.util.ArrayList<java.lang.Double> arrayList;
        final java.util.List synchronizedList = java.util.Collections.synchronizedList(new java.util.ArrayList());
        java.lang.Thread thread = new java.lang.Thread(new java.lang.Runnable() { // from class: com.jo0sef.netscope.Speed$$ExternalSyntheticLambda0
            @Override // java.lang.Runnable
            public final void run() {
                com.jo0sef.netscope.Speed.lambda$pingStage$4(synchronizedList);
            }
        });
        thread.start();
        try {
            thread.join(10000L);
        } catch (java.lang.Exception unused) {
        }
        synchronized (synchronizedList) {
            arrayList = new java.util.ArrayList(synchronizedList);
        }
        if (arrayList.isEmpty()) {
            return;
        }
        double d = 1.0E9d;
        for (java.lang.Double d2 : arrayList) {
            d = java.lang.Math.min(d, d2.doubleValue());
        }
        double d3 = 0.0d;
        for (int i = 1; i < arrayList.size(); i++) {
            d3 += java.lang.Math.abs(((java.lang.Double) arrayList.get(i)).doubleValue() - ((java.lang.Double) arrayList.get(i - 1)).doubleValue());
        }
        this.res.ping = d;
        this.res.jitter = arrayList.size() > 1 ? d3 / (arrayList.size() - 1) : 0.0d;
    }

    /* JADX INFO: Access modifiers changed from: package-private */
    public static /* synthetic */ void lambda$pingStage$4(java.util.List list) {
        java.lang.String[] strArr = {"1.1.1.1", "8.8.8.8"};
        for (int i = 0; i < 2; i++) {
            java.lang.String str = strArr[i];
            int i2 = 0;
            for (int i3 = 0; i3 < 6 && i2 < 2; i3++) {
                double ping = com.jo0sef.netscope.Net.ping(str, 1);
                if (ping >= 0.0d) {
                    list.add(java.lang.Double.valueOf(ping));
                } else {
                    i2++;
                }
                try {
                    java.lang.Thread.sleep(120L);
                } catch (java.lang.Exception unused) {
                }
            }
            if (list.size() >= 3) {
                return;
            }
        }
        if (list.isEmpty()) {
            java.lang.String[] strArr2 = {"https://www.gstatic.com/generate_204", "https://speed.cloudflare.com/__down?bytes=0"};
            for (int i4 = 0; i4 < 2; i4++) {
                java.lang.String str2 = strArr2[i4];
                int i5 = 0;
                for (int i6 = 0; i6 < 6 && i5 < 2; i6++) {
                    long nanoTime = java.lang.System.nanoTime();
                    try {
                        java.lang.StringBuilder sb = new java.lang.StringBuilder();
                        sb.append(str2);
                        sb.append(str2.contains("?") ? "&" : "?");
                        sb.append("r=");
                        sb.append(java.lang.System.nanoTime());
                        java.net.HttpURLConnection httpURLConnection = (java.net.HttpURLConnection) new java.net.URL(sb.toString()).openConnection();
                        httpURLConnection.setConnectTimeout(2500);
                        httpURLConnection.setReadTimeout(2500);
                        httpURLConnection.setUseCaches(false);
                        httpURLConnection.getResponseCode();
                        httpURLConnection.disconnect();
                        if (i6 > 0) {
                            list.add(java.lang.Double.valueOf((java.lang.System.nanoTime() - nanoTime) / 1000000.0d));
                        }
                    } catch (java.lang.Exception unused2) {
                        i5++;
                    }
                }
                if (!list.isEmpty()) {
                    return;
                }
            }
        }
    }

    double measure(final boolean z, final java.lang.String str, double d) {
        double max;
        final com.jo0sef.netscope.Speed.Run run = new com.jo0sef.netscope.Speed.Run();
        java.util.ArrayList arrayList = new java.util.ArrayList();
        boolean z2 = false;
        for (int i = 0; i < 4; i++) {
            java.lang.Thread thread = new java.lang.Thread(new java.lang.Runnable() { // from class: com.jo0sef.netscope.Speed$$ExternalSyntheticLambda6
                @Override // java.lang.Runnable
                public final void run() {
                    com.jo0sef.netscope.Speed.this.m182lambda$measure$5$comjo0sefnetscopeSpeed(run, z, str);
                }
            });
            thread.setDaemon(true);
            thread.start();
            arrayList.add(thread);
        }
        long nanoTime = java.lang.System.nanoTime();
        long j = nanoTime;
        long j2 = 0;
        long j3 = 0;
        long j4 = 0;
        while (true) {
            try {
                java.lang.Thread.sleep(200L);
            } catch (java.lang.Exception unused) {
            }
            long nanoTime2 = java.lang.System.nanoTime();
            long j5 = run.bytes.get();
            long j6 = j3;
            double d2 = nanoTime2 - nanoTime;
            double d3 = d2 / 1000000.0d;
            if (j5 == 0 && d3 > 4000.0d) {
                run.cancelled = true;
                return -1.0d;
            }
            long j7 = nanoTime;
            final double max2 = (((j5 - j2) * 8.0d) / 1000000.0d) / java.lang.Math.max(0.05d, (nanoTime2 - j) / 1.0E9d);
            post(new java.lang.Runnable() { // from class: com.jo0sef.netscope.Speed$$ExternalSyntheticLambda7
                @Override // java.lang.Runnable
                public final void run() {
                    com.jo0sef.netscope.Speed.this.m183lambda$measure$6$comjo0sefnetscopeSpeed(max2);
                }
            });
            if (!z2 && d3 > 1500.0d) {
                j4 = j5;
                j6 = nanoTime2;
                z2 = true;
            }
            if (d3 >= 1000.0d * d) {
                if (z2) {
                    double d4 = nanoTime2 - j6;
                    if (d4 > 5.0E8d) {
                        max = (((j5 - j4) * 8.0d) / 1000000.0d) / (d4 / 1.0E9d);
                        run.cancelled = true;
                        return max;
                    }
                }
                max = ((j5 * 8.0d) / 1000000.0d) / java.lang.Math.max(0.1d, d2 / 1.0E9d);
                run.cancelled = true;
                return max;
            }
            nanoTime = j7;
            j2 = j5;
            j = nanoTime2;
            j3 = j6;
        }
    }

    /* JADX INFO: Access modifiers changed from: package-private */
    /* renamed from: lambda$measure$6$com-jo0sef-netscope-Speed  reason: not valid java name */
    public /* synthetic */ void m183lambda$measure$6$comjo0sefnetscopeSpeed(double d) {
        this.cb.live(d);
    }

    /* JADX INFO: Access modifiers changed from: package-private */
    /* renamed from: worker */
    public void m182lambda$measure$5$comjo0sefnetscopeSpeed(com.jo0sef.netscope.Speed.Run run, boolean z, java.lang.String str) {
        java.lang.String sb;
        java.net.HttpURLConnection httpURLConnection;
        int read;
        com.jo0sef.netscope.Speed speed = this;
        byte[] bArr = new byte[65536];
        while (!run.cancelled) {
            java.net.HttpURLConnection httpURLConnection2 = null;
            try {
                try {
                    java.lang.StringBuilder sb2 = new java.lang.StringBuilder();
                    sb2.append(str);
                    if (z) {
                        sb = "";
                    } else {
                        java.lang.StringBuilder sb3 = new java.lang.StringBuilder();
                        sb3.append(str.contains("?") ? "&" : "?");
                        sb3.append("r=");
                        sb3.append(java.lang.System.nanoTime());
                        sb = sb3.toString();
                    }
                    sb2.append(sb);
                    httpURLConnection = (java.net.HttpURLConnection) new java.net.URL(sb2.toString()).openConnection();
                    try {
                        httpURLConnection.setConnectTimeout(4000);
                        httpURLConnection.setReadTimeout(5000);
                        httpURLConnection.setUseCaches(false);
                    } catch (java.lang.Exception e) {
                        e = e;
                    } catch (java.lang.Throwable th) {
                        th = th;
                    }
                } catch (java.lang.Throwable th2) {
                    th = th2;
                }
            } catch (java.lang.Exception e2) {
                e = e2;
            }
            if (z) {
                httpURLConnection.setRequestMethod("POST");
                httpURLConnection.setDoOutput(true);
                httpURLConnection.setFixedLengthStreamingMode(524288L);
                httpURLConnection.setRequestProperty("Content-Type", "application/octet-stream");
                java.io.OutputStream outputStream = httpURLConnection.getOutputStream();
                long j = 0;
                while (j < 524288) {
                    try {
                        if (run.cancelled) {
                            break;
                        }
                        int min = (int) java.lang.Math.min(65536, 524288 - j);
                        outputStream.write(bArr, 0, min);
                        j += min;
                    } catch (java.lang.Exception e3) {
                        e = e3;
                        speed = this;
                        httpURLConnection2 = httpURLConnection;
                        if (!run.cancelled) {
                            speed.lastErr = e.getMessage() != null ? e.getMessage() : e.getClass().getSimpleName();
                            try {
                                java.lang.Thread.sleep(400L);
                            } catch (java.lang.Exception unused) {
                            }
                        }
                        if (httpURLConnection2 != null) {
                            httpURLConnection2.disconnect();
                        }
                    } catch (java.lang.Throwable th3) {
                        th = th3;
                        httpURLConnection2 = httpURLConnection;
                        if (httpURLConnection2 != null) {
                            httpURLConnection2.disconnect();
                        }
                        throw th;
                    }
                }
                if (run.cancelled) {
                    if (httpURLConnection != null) {
                        httpURLConnection.disconnect();
                        return;
                    }
                    return;
                }
                outputStream.flush();
                int responseCode = httpURLConnection.getResponseCode();
                if (responseCode < 200 || responseCode >= 300) {
                    speed = this;
                    speed.lastErr = "Server error " + responseCode;
                    java.lang.Thread.sleep(500L);
                } else {
                    run.bytes.addAndGet(524288L);
                    speed = this;
                }
            } else {
                int responseCode2 = httpURLConnection.getResponseCode();
                if (responseCode2 >= 200 && responseCode2 < 300) {
                    java.io.InputStream inputStream = httpURLConnection.getInputStream();
                    while (!run.cancelled && (read = inputStream.read(bArr)) > 0) {
                        run.bytes.addAndGet(read);
                    }
                }
                speed.lastErr = "Server error " + responseCode2;
                java.lang.Thread.sleep(500L);
                if (httpURLConnection != null) {
                    httpURLConnection.disconnect();
                }
            }
            if (httpURLConnection != null) {
                httpURLConnection.disconnect();
            }
        }
    }
}
