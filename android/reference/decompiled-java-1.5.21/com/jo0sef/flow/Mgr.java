package com.jo0sef.flow;
/* JADX INFO: Access modifiers changed from: package-private */
/* compiled from: Dl.java */
/* loaded from: classes.dex */
public final class Mgr {
    static boolean loaded;
    static boolean posted;
    static final java.util.List<com.jo0sef.flow.Job> jobs = new java.util.ArrayList();
    static final java.util.List<java.lang.Runnable> listeners = new java.util.ArrayList();
    static final android.os.Handler main = new android.os.Handler(android.os.Looper.getMainLooper());
    static final java.util.concurrent.ExecutorService pool = java.util.concurrent.Executors.newFixedThreadPool(6);
    static final java.util.concurrent.ExecutorService blocks = java.util.concurrent.Executors.newFixedThreadPool(8);

    Mgr() {
    }

    /* JADX INFO: Access modifiers changed from: package-private */
    public static void load() {
        if (loaded) {
            return;
        }
        loaded = true;
        try {
            org.json.JSONArray jSONArray = new org.json.JSONArray(com.jo0sef.flow.S.sp.getString("jobs", "[]"));
            for (int i = 0; i < jSONArray.length(); i++) {
                org.json.JSONObject jSONObject = jSONArray.getJSONObject(i);
                com.jo0sef.flow.Job job = new com.jo0sef.flow.Job();
                job.id = jSONObject.getString("id");
                job.name = jSONObject.getString("name");
                job.path = jSONObject.getString("path");
                job.total = jSONObject.optLong("total");
                job.got = job.total;
                job.date = jSONObject.optLong("date");
                job.note = jSONObject.optString("note", null);
                job.state = 2;
                if (new java.io.File(job.path).exists()) {
                    jobs.add(job);
                }
            }
        } catch (java.lang.Exception unused) {
        }
    }

    static org.json.JSONObject part(com.jo0sef.flow.Job job) throws java.lang.Exception {
        org.json.JSONObject jSONObject = new org.json.JSONObject();
        jSONObject.put("url", job.url);
        jSONObject.put("name", job.name);
        jSONObject.put("chunk", job.chunk);
        jSONObject.put("size", job.knownSize);
        jSONObject.put("headers", new org.json.JSONObject(job.headers));
        return jSONObject;
    }

    static com.jo0sef.flow.Job unpart(org.json.JSONObject jSONObject) {
        com.jo0sef.flow.Job job = new com.jo0sef.flow.Job();
        job.url = jSONObject.optString("url");
        job.name = jSONObject.optString("name");
        job.chunk = jSONObject.optLong("chunk");
        job.knownSize = jSONObject.optLong("size");
        job.date = java.lang.System.currentTimeMillis();
        org.json.JSONObject optJSONObject = jSONObject.optJSONObject("headers");
        if (optJSONObject != null) {
            java.util.Iterator<java.lang.String> keys = optJSONObject.keys();
            while (keys.hasNext()) {
                java.lang.String next = keys.next();
                job.headers.put(next, java.lang.String.valueOf(optJSONObject.opt(next)));
            }
        }
        return job;
    }

    static void persistPending() {
        java.lang.String str;
        org.json.JSONObject part;
        try {
            org.json.JSONArray jSONArray = new org.json.JSONArray();
            java.util.List<com.jo0sef.flow.Job> list = jobs;
            synchronized (list) {
                for (com.jo0sef.flow.Job job : list) {
                    if (!job.hidden && (job.state == 0 || job.state == 1 || job.state == 5)) {
                        org.json.JSONObject jSONObject = new org.json.JSONObject();
                        jSONObject.put("name", job.name);
                        jSONObject.put("thumb", job.thumb == null ? "" : job.thumb);
                        jSONObject.put("xa", job.extractAudio);
                        if (job.v != null) {
                            jSONObject.put("v", part(job.v));
                            str = "a";
                            part = part(job.a);
                        } else if (job.url != null) {
                            str = "main";
                            part = part(job);
                        }
                        jSONObject.put(str, part);
                        jSONArray.put(jSONObject);
                    }
                }
            }
            com.jo0sef.flow.S.sp.edit().putString("pending", jSONArray.toString()).apply();
        } catch (java.lang.Exception unused) {
        }
    }

    /* JADX INFO: Access modifiers changed from: package-private */
    public static void resumePending() {
        try {
            org.json.JSONArray jSONArray = new org.json.JSONArray(com.jo0sef.flow.S.sp.getString("pending", "[]"));
            com.jo0sef.flow.S.sp.edit().putString("pending", "[]").apply();
            for (int i = 0; i < jSONArray.length(); i++) {
                org.json.JSONObject jSONObject = jSONArray.getJSONObject(i);
                if (jSONObject.has("main")) {
                    com.jo0sef.flow.Job unpart = unpart(jSONObject.getJSONObject("main"));
                    unpart.name = jSONObject.optString("name", unpart.name);
                    unpart.thumb = jSONObject.optString("thumb");
                    unpart.extractAudio = jSONObject.optBoolean("xa");
                    java.util.List<com.jo0sef.flow.Job> list = jobs;
                    synchronized (list) {
                        list.add(0, unpart);
                    }
                    launch(unpart);
                } else if (jSONObject.has("v")) {
                    com.jo0sef.flow.Job job = new com.jo0sef.flow.Job();
                    job.name = jSONObject.optString("name");
                    job.thumb = jSONObject.optString("thumb");
                    job.state = 1;
                    job.date = java.lang.System.currentTimeMillis();
                    final com.jo0sef.flow.Job unpart2 = unpart(jSONObject.getJSONObject("v"));
                    unpart2.hidden = true;
                    unpart2.parent = job;
                    final com.jo0sef.flow.Job unpart3 = unpart(jSONObject.getJSONObject("a"));
                    unpart3.hidden = true;
                    unpart3.parent = job;
                    job.v = unpart2;
                    job.a = unpart3;
                    java.util.List<com.jo0sef.flow.Job> list2 = jobs;
                    synchronized (list2) {
                        list2.add(0, job);
                    }
                    java.util.concurrent.ExecutorService executorService = pool;
                    executorService.execute(new java.lang.Runnable() { // from class: com.jo0sef.flow.Mgr$$ExternalSyntheticLambda9
                        @Override // java.lang.Runnable
                        public final void run() {
                            com.jo0sef.flow.Mgr.run(com.jo0sef.flow.Job.this);
                        }
                    });
                    executorService.execute(new java.lang.Runnable() { // from class: com.jo0sef.flow.Mgr$$ExternalSyntheticLambda10
                        @Override // java.lang.Runnable
                        public final void run() {
                            com.jo0sef.flow.Mgr.run(com.jo0sef.flow.Job.this);
                        }
                    });
                    notifyChange();
                }
            }
        } catch (java.lang.Exception unused) {
        }
    }

    /* JADX INFO: Access modifiers changed from: package-private */
    public static void persist() {
        try {
            org.json.JSONArray jSONArray = new org.json.JSONArray();
            for (com.jo0sef.flow.Job job : jobs) {
                if (job.state == 2 && !job.hidden && job.path != null) {
                    org.json.JSONObject jSONObject = new org.json.JSONObject();
                    jSONObject.put("id", job.id);
                    jSONObject.put("name", job.name);
                    jSONObject.put("path", job.path);
                    jSONObject.put("total", job.total);
                    jSONObject.put("date", job.date);
                    jSONObject.put("note", job.note == null ? "" : job.note);
                    jSONArray.put(jSONObject);
                }
            }
            com.jo0sef.flow.S.sp.edit().putString("jobs", jSONArray.toString()).apply();
        } catch (java.lang.Exception unused) {
        }
    }

    /* JADX INFO: Access modifiers changed from: package-private */
    public static void notifyChange() {
        if (posted) {
            return;
        }
        posted = true;
        persistPending();
        main.postDelayed(new java.lang.Runnable() { // from class: com.jo0sef.flow.Mgr$$ExternalSyntheticLambda2
            @Override // java.lang.Runnable
            public final void run() {
                com.jo0sef.flow.Mgr.lambda$notifyChange$2();
            }
        }, 250L);
    }

    /* JADX INFO: Access modifiers changed from: package-private */
    public static /* synthetic */ void lambda$notifyChange$2() {
        posted = false;
        java.util.Iterator it = new java.util.ArrayList(listeners).iterator();
        while (it.hasNext()) {
            ((java.lang.Runnable) it.next()).run();
        }
        com.jo0sef.flow.FlowService.sync(com.jo0sef.flow.S.ctx);
    }

    /* JADX INFO: Access modifiers changed from: package-private */
    public static int activeCount() {
        int i = 0;
        for (com.jo0sef.flow.Job job : jobs) {
            if (!job.hidden && (job.state == 0 || job.state == 1 || job.state == 5)) {
                i++;
            }
        }
        return i;
    }

    static boolean onMobile() {
        try {
            return ((android.net.ConnectivityManager) com.jo0sef.flow.S.ctx.getSystemService("connectivity")).isActiveNetworkMetered();
        } catch (java.lang.Exception unused) {
            return false;
        }
    }

    /* JADX INFO: Access modifiers changed from: package-private */
    public static com.jo0sef.flow.Job add(java.lang.String str) {
        com.jo0sef.flow.Job job = new com.jo0sef.flow.Job();
        job.url = str;
        job.name = nameFromUrl(str);
        job.date = java.lang.System.currentTimeMillis();
        java.util.List<com.jo0sef.flow.Job> list = jobs;
        synchronized (list) {
            list.add(0, job);
        }
        return launch(job);
    }

    static java.lang.String nameFromUrl(java.lang.String str) {
        try {
            java.lang.String path = new java.net.URL(str).getPath();
            java.lang.String decode = java.net.URLDecoder.decode(path.substring(path.lastIndexOf(47) + 1), "UTF-8");
            return !decode.isEmpty() ? com.jo0sef.flow.S.safeName(decode) : "download";
        } catch (java.lang.Exception unused) {
            return "download";
        }
    }

    static java.util.Map<java.lang.String, java.lang.String> hdr(org.json.JSONObject jSONObject) {
        java.util.HashMap hashMap = new java.util.HashMap();
        org.json.JSONObject optJSONObject = jSONObject == null ? null : jSONObject.optJSONObject("headers");
        if (optJSONObject != null) {
            java.util.Iterator<java.lang.String> keys = optJSONObject.keys();
            while (keys.hasNext()) {
                java.lang.String next = keys.next();
                hashMap.put(next, java.lang.String.valueOf(optJSONObject.opt(next)));
            }
        }
        return hashMap;
    }

    /* JADX INFO: Access modifiers changed from: package-private */
    public static com.jo0sef.flow.Job addFormat(org.json.JSONObject jSONObject, java.lang.String str, java.lang.String str2) {
        java.lang.String optString = jSONObject.optString("ext", "mp4");
        java.lang.String safeName = com.jo0sef.flow.S.safeName((str == null || str.isEmpty()) ? "Flow" : "Flow");
        boolean optBoolean = jSONObject.optBoolean("extractAudio", false);
        java.lang.StringBuilder sb = new java.lang.StringBuilder();
        sb.append(safeName);
        sb.append(".");
        if (optBoolean) {
            optString = "mp4";
        }
        sb.append(optString);
        java.lang.String sb2 = sb.toString();
        org.json.JSONObject optJSONObject = jSONObject.optJSONObject("audio");
        if (optJSONObject == null) {
            com.jo0sef.flow.Job job = new com.jo0sef.flow.Job();
            job.url = jSONObject.optString("url");
            job.name = sb2;
            job.headers = hdr(jSONObject);
            job.chunk = jSONObject.optLong("chunk");
            job.knownSize = jSONObject.optLong("size");
            job.thumb = str2;
            job.extractAudio = optBoolean;
            job.date = java.lang.System.currentTimeMillis();
            java.util.List<com.jo0sef.flow.Job> list = jobs;
            synchronized (list) {
                list.add(0, job);
            }
            return launch(job);
        }
        com.jo0sef.flow.Job job2 = new com.jo0sef.flow.Job();
        job2.name = sb2;
        job2.thumb = str2;
        job2.state = 1;
        job2.date = java.lang.System.currentTimeMillis();
        final com.jo0sef.flow.Job job3 = new com.jo0sef.flow.Job();
        job3.url = jSONObject.optString("url");
        job3.name = "video.mp4";
        job3.hidden = true;
        job3.headers = hdr(jSONObject);
        job3.chunk = jSONObject.optLong("chunk");
        long optLong = jSONObject.optLong("size");
        long optLong2 = optJSONObject.optLong("size");
        job3.knownSize = (optLong <= optLong2 || optLong2 <= 0) ? 0L : optLong - optLong2;
        job3.parent = job2;
        final com.jo0sef.flow.Job job4 = new com.jo0sef.flow.Job();
        job4.url = optJSONObject.optString("url");
        job4.name = "audio.m4a";
        job4.hidden = true;
        job4.headers = hdr(optJSONObject);
        job4.chunk = optJSONObject.optLong("chunk");
        job4.knownSize = java.lang.Math.max(0L, optLong2);
        job4.parent = job2;
        job2.v = job3;
        job2.a = job4;
        java.util.List<com.jo0sef.flow.Job> list2 = jobs;
        synchronized (list2) {
            list2.add(0, job2);
        }
        if (com.jo0sef.flow.S.sp.getBoolean("wifionly", false) && onMobile()) {
            job2.state = 3;
            job2.err = com.jo0sef.flow.S.l("Wi-Fi only is on and you are on mobile data", "وضع الواي فاي بس شغال وإنت على داتا الموبايل");
            notifyChange();
            return job2;
        }
        java.util.concurrent.ExecutorService executorService = pool;
        executorService.execute(new java.lang.Runnable() { // from class: com.jo0sef.flow.Mgr$$ExternalSyntheticLambda4
            @Override // java.lang.Runnable
            public final void run() {
                com.jo0sef.flow.Mgr.run(com.jo0sef.flow.Job.this);
            }
        });
        executorService.execute(new java.lang.Runnable() { // from class: com.jo0sef.flow.Mgr$$ExternalSyntheticLambda5
            @Override // java.lang.Runnable
            public final void run() {
                com.jo0sef.flow.Mgr.run(com.jo0sef.flow.Job.this);
            }
        });
        notifyChange();
        return job2;
    }

    static com.jo0sef.flow.Job launch(final com.jo0sef.flow.Job job) {
        if (com.jo0sef.flow.S.sp.getBoolean("wifionly", false) && onMobile()) {
            job.state = 3;
            job.err = com.jo0sef.flow.S.l("Wi-Fi only is on and you are on mobile data", "وضع الواي فاي بس شغال وإنت على داتا الموبايل");
            notifyChange();
            return job;
        }
        job.state = 1;
        job.err = null;
        job.got = 0L;
        job.cancel = false;
        pool.execute(new java.lang.Runnable() { // from class: com.jo0sef.flow.Mgr$$ExternalSyntheticLambda3
            @Override // java.lang.Runnable
            public final void run() {
                com.jo0sef.flow.Mgr.run(com.jo0sef.flow.Job.this);
            }
        });
        notifyChange();
        return job;
    }

    /* JADX INFO: Access modifiers changed from: package-private */
    public static void retry(com.jo0sef.flow.Job job) {
        if (job.v != null) {
            job.err = null;
            job.state = 1;
            com.jo0sef.flow.Job[] jobArr = {job.v, job.a};
            for (int i = 0; i < 2; i++) {
                final com.jo0sef.flow.Job job2 = jobArr[i];
                if (job2.state != 2) {
                    job2.state = 1;
                    job2.err = null;
                    job2.got = 0L;
                    job2.cancel = false;
                    pool.execute(new java.lang.Runnable() { // from class: com.jo0sef.flow.Mgr$$ExternalSyntheticLambda1
                        @Override // java.lang.Runnable
                        public final void run() {
                            com.jo0sef.flow.Mgr.run(com.jo0sef.flow.Job.this);
                        }
                    });
                }
            }
            notifyChange();
            return;
        }
        launch(job);
    }

    /* JADX INFO: Access modifiers changed from: package-private */
    public static void cancel(com.jo0sef.flow.Job job) {
        job.cancel = true;
        if (job.v != null) {
            job.v.cancel = true;
            job.a.cancel = true;
        }
        job.state = 4;
        notifyChange();
    }

    /* JADX INFO: Access modifiers changed from: package-private */
    public static void remove(com.jo0sef.flow.Job job) {
        cancel(job);
        java.util.List<com.jo0sef.flow.Job> list = jobs;
        synchronized (list) {
            list.remove(job);
        }
        persist();
        notifyChange();
    }

    /* JADX INFO: Access modifiers changed from: package-private */
    public static void run(com.jo0sef.flow.Job job) {
        java.io.File unique;
        java.io.File tempDir = job.hidden ? com.jo0sef.flow.S.tempDir() : com.jo0sef.flow.S.downloadsDir();
        if (job.hidden) {
            java.io.File tempDir2 = com.jo0sef.flow.S.tempDir();
            unique = new java.io.File(tempDir2, job.parent.id + "-" + job.name);
        } else {
            unique = com.jo0sef.flow.S.unique(tempDir, job.name);
        }
        job.path = unique.getAbsolutePath();
        job.state = 1;
        try {
            transfer(job, unique);
            if (job.cancel) {
                unique.delete();
                job.state = 4;
                notifyChange();
                return;
            }
            job.total = unique.length();
            job.got = job.total;
            if (job.hidden) {
                job.state = 2;
                onPartDone(job.parent);
                return;
            }
            if (job.extractAudio) {
                job.state = 5;
                notifyChange();
                java.io.File unique2 = com.jo0sef.flow.S.unique(tempDir, com.jo0sef.flow.S.baseName(unique.getName()) + ".m4a");
                if (com.jo0sef.flow.Media.extractAudio(unique.getAbsolutePath(), unique2.getAbsolutePath())) {
                    unique.delete();
                    job.path = unique2.getAbsolutePath();
                    job.name = unique2.getName();
                    job.total = unique2.length();
                } else {
                    job.note = com.jo0sef.flow.S.l("Could not extract audio, saved as video", "معرفتش أطلّع الصوت، اتحفظ فيديو");
                }
            }
            job.name = new java.io.File(job.path).getName();
            job.state = 2;
            job.date = java.lang.System.currentTimeMillis();
            persist();
            notifyChange();
            saveCover(job);
        } catch (java.lang.Exception e) {
            unique.delete();
            if (job.cancel) {
                job.state = 4;
                notifyChange();
                return;
            }
            job.err = e.getMessage() == null ? e.toString() : e.getMessage();
            job.state = 3;
            if (job.parent != null) {
                job.parent.err = job.err;
                job.parent.state = 3;
            }
            notifyChange();
        }
    }

    static void saveCover(com.jo0sef.flow.Job job) {
        if (job.thumb == null || job.thumb.isEmpty() || job.path == null || com.jo0sef.flow.S.kind(new java.io.File(job.path)) != 3) {
            return;
        }
        final java.lang.String str = job.path;
        final java.lang.String str2 = job.thumb;
        pool.execute(new java.lang.Runnable() { // from class: com.jo0sef.flow.Mgr$$ExternalSyntheticLambda8
            @Override // java.lang.Runnable
            public final void run() {
                com.jo0sef.flow.Mgr.lambda$saveCover$7(str2, str);
            }
        });
    }

    /* JADX INFO: Access modifiers changed from: package-private */
    public static /* synthetic */ void lambda$saveCover$7(java.lang.String str, java.lang.String str2) {
        byte[] fetchJpeg = com.jo0sef.flow.Covers.fetchJpeg(str, 600);
        if (fetchJpeg != null) {
            com.jo0sef.flow.Covers.saveSidecar(str2, fetchJpeg);
            main.post(new java.lang.Runnable() { // from class: com.jo0sef.flow.Mgr$$ExternalSyntheticLambda6
                @Override // java.lang.Runnable
                public final void run() {
                    com.jo0sef.flow.Mgr.notifyChange();
                }
            });
        }
    }

    static void onPartDone(final com.jo0sef.flow.Job job) {
        if (job.v.state != 2 || job.a.state != 2) {
            notifyChange();
        } else if (job.state == 5 || job.state == 2) {
        } else {
            job.state = 5;
            notifyChange();
            pool.execute(new java.lang.Runnable() { // from class: com.jo0sef.flow.Mgr$$ExternalSyntheticLambda0
                @Override // java.lang.Runnable
                public final void run() {
                    com.jo0sef.flow.Mgr.lambda$onPartDone$8(com.jo0sef.flow.Job.this);
                }
            });
        }
    }

    /* JADX INFO: Access modifiers changed from: package-private */
    public static /* synthetic */ void lambda$onPartDone$8(com.jo0sef.flow.Job job) {
        java.io.File unique = com.jo0sef.flow.S.unique(com.jo0sef.flow.S.downloadsDir(), job.name);
        if (com.jo0sef.flow.Media.mux(job.v.path, job.a.path, unique.getAbsolutePath())) {
            new java.io.File(job.v.path).delete();
            new java.io.File(job.a.path).delete();
            job.path = unique.getAbsolutePath();
            job.name = unique.getName();
            job.total = unique.length();
            job.got = job.total;
        } else {
            unique.delete();
            java.lang.String baseName = com.jo0sef.flow.S.baseName(job.name);
            java.io.File downloadsDir = com.jo0sef.flow.S.downloadsDir();
            java.io.File unique2 = com.jo0sef.flow.S.unique(downloadsDir, baseName + " (video).mp4");
            java.io.File downloadsDir2 = com.jo0sef.flow.S.downloadsDir();
            java.io.File unique3 = com.jo0sef.flow.S.unique(downloadsDir2, baseName + " (audio).m4a");
            new java.io.File(job.v.path).renameTo(unique2);
            new java.io.File(job.a.path).renameTo(unique3);
            job.path = unique2.getAbsolutePath();
            job.name = unique2.getName();
            job.total = unique2.length();
            job.got = job.total;
            job.note = com.jo0sef.flow.S.l("Could not merge video and audio, saved as two files", "معرفتش أدمج الصوت مع الفيديو، اتحفظوا ملفين");
        }
        job.v = null;
        job.a = null;
        job.state = 2;
        job.date = java.lang.System.currentTimeMillis();
        persist();
        notifyChange();
    }

    static java.net.HttpURLConnection open(com.jo0sef.flow.Job job, java.lang.String str) throws java.io.IOException {
        java.net.HttpURLConnection httpURLConnection = (java.net.HttpURLConnection) new java.net.URL(job.url).openConnection();
        httpURLConnection.setConnectTimeout(15000);
        httpURLConnection.setReadTimeout(30000);
        httpURLConnection.setInstanceFollowRedirects(true);
        boolean z = false;
        for (java.util.Map.Entry<java.lang.String, java.lang.String> entry : job.headers.entrySet()) {
            httpURLConnection.setRequestProperty(entry.getKey(), entry.getValue());
            if (entry.getKey().equalsIgnoreCase("user-agent")) {
                z = true;
            }
        }
        if (!z) {
            httpURLConnection.setRequestProperty("User-Agent", "Mozilla/5.0 (Linux; Android 13; Pixel 7) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/120.0.0.0 Mobile Safari/537.36");
        }
        httpURLConnection.setRequestProperty("Accept-Encoding", "identity");
        if (str != null) {
            httpURLConnection.setRequestProperty("Range", str);
        }
        return httpURLConnection;
    }

    /* JADX WARN: Removed duplicated region for block: B:25:0x0079  */
    /* JADX WARN: Removed duplicated region for block: B:27:0x0089  */
    /*
        Code decompiled incorrectly, please refer to instructions dump.
        To view partially-correct add '--show-bad-code' argument
    */
    static void transfer(final com.jo0sef.flow.Job r27, java.io.File r28) throws java.lang.Exception {
        /*
            Method dump skipped, instructions count: 347
            To view this dump add '--comments-level debug' option
        */
        throw new UnsupportedOperationException("Method not decompiled: com.jo0sef.flow.Mgr.transfer(com.jo0sef.flow.Job, java.io.File):void");
    }

    /* JADX INFO: Access modifiers changed from: package-private */
    public static /* synthetic */ void lambda$transfer$9(com.jo0sef.flow.Job job, java.util.concurrent.atomic.AtomicInteger atomicInteger, java.util.concurrent.atomic.AtomicLong atomicLong, long j, long j2, java.nio.channels.FileChannel fileChannel, java.lang.Object obj, java.lang.Exception[] excArr, java.util.concurrent.atomic.AtomicInteger atomicInteger2) {
        java.net.HttpURLConnection open;
        loop0: while (!job.cancel && atomicInteger.get() == 0) {
            try {
                long andAdd = atomicLong.getAndAdd(j);
                if (andAdd >= j2) {
                    break;
                }
                long min = java.lang.Math.min(j2 - 1, (andAdd + j) - 1);
                java.lang.Exception e = null;
                boolean z = false;
                for (int i = 0; i < 3 && !z && !job.cancel; i++) {
                    try {
                        open = open(job, "bytes=" + andAdd + "-" + min);
                        int responseCode = open.getResponseCode();
                        if (responseCode != 206 && (responseCode != 200 || andAdd != 0)) {
                            open.disconnect();
                            throw new java.io.IOException("HTTP " + responseCode);
                            break loop0;
                        }
                    } catch (java.lang.Exception e2) {
                        e = e2;
                    }
                    try {
                        writeAt(job, open.getInputStream(), fileChannel, andAdd);
                        z = true;
                    } catch (java.lang.Exception e3) {
                        e = e3;
                        job.got = java.lang.Math.max(0L, job.got);
                        try {
                            java.lang.Thread.sleep(800L);
                        } catch (java.lang.Exception unused) {
                        }
                    }
                }
                if (!z && !job.cancel) {
                    synchronized (obj) {
                        excArr[0] = e;
                    }
                    atomicInteger.incrementAndGet();
                }
            } catch (java.lang.Throwable th) {
                synchronized (obj) {
                    if (atomicInteger2.decrementAndGet() == 0) {
                        obj.notifyAll();
                    }
                    throw th;
                }
            }
        }
        synchronized (obj) {
            if (atomicInteger2.decrementAndGet() == 0) {
                obj.notifyAll();
            }
        }
    }

    static void writeAt(com.jo0sef.flow.Job job, java.io.InputStream inputStream, java.nio.channels.FileChannel fileChannel, long j) throws java.lang.Exception {
        int read;
        byte[] bArr = new byte[65536];
        long j2 = 0;
        while (!job.cancel && (read = inputStream.read(bArr)) > 0) {
            try {
                try {
                    fileChannel.write(java.nio.ByteBuffer.wrap(bArr, 0, read), j);
                    long j3 = read;
                    j += j3;
                    j2 += j3;
                    synchronized (job) {
                        job.got += j3;
                    }
                } catch (java.lang.Exception e) {
                    synchronized (job) {
                        job.got -= j2;
                        throw e;
                    }
                }
            } finally {
                inputStream.close();
            }
        }
    }

    static void stream(com.jo0sef.flow.Job job, java.io.InputStream inputStream, java.io.File file, long j, boolean z, java.lang.Object obj) throws java.lang.Exception {
        java.io.RandomAccessFile randomAccessFile = new java.io.RandomAccessFile(file, "rw");
        try {
            writeAt(job, inputStream, randomAccessFile.getChannel(), j);
        } finally {
            randomAccessFile.close();
        }
    }

    /* JADX INFO: Access modifiers changed from: package-private */
    public static void tickSpeed() {
        java.util.List<com.jo0sef.flow.Job> list = jobs;
        synchronized (list) {
            for (com.jo0sef.flow.Job job : list) {
                long progress = job.progress();
                job.speed = java.lang.Math.max(0.0d, (progress - job.lastGot) / 0.5d);
                job.lastGot = progress;
            }
        }
    }
}
