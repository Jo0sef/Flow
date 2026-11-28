package com.jo0sef.flow;
/* JADX INFO: Access modifiers changed from: package-private */
/* loaded from: classes.dex */
public final class Player {
    static android.media.AudioManager am = null;
    static boolean audio = false;
    static android.graphics.Bitmap cover = null;
    static boolean error = false;
    static int generation = 0;
    static boolean loop = false;
    static android.media.MediaPlayer mp = null;
    static java.lang.Runnable onSize = null;
    static java.lang.String path = "";
    static boolean prepared = false;
    static float speed = 1.0f;
    static android.view.Surface surface = null;
    static boolean switching = false;
    static java.lang.String title = "";
    static int vh;
    static int vw;
    static final java.util.List<java.lang.Runnable> listeners = new java.util.ArrayList();
    static final android.os.Handler main = new android.os.Handler(android.os.Looper.getMainLooper());
    static final android.media.AudioManager.OnAudioFocusChangeListener focus = new android.media.AudioManager.OnAudioFocusChangeListener() { // from class: com.jo0sef.flow.Player$$ExternalSyntheticLambda6
        @Override // android.media.AudioManager.OnAudioFocusChangeListener
        public final void onAudioFocusChange(int i) {
            com.jo0sef.flow.Player.lambda$static$8(i);
        }
    };

    Player() {
    }

    /* JADX INFO: Access modifiers changed from: package-private */
    public static boolean active() {
        return mp != null;
    }

    /* JADX INFO: Access modifiers changed from: package-private */
    public static boolean playing() {
        try {
            android.media.MediaPlayer mediaPlayer = mp;
            if (mediaPlayer == null || !prepared) {
                return false;
            }
            return mediaPlayer.isPlaying();
        } catch (java.lang.Exception unused) {
            return false;
        }
    }

    /* JADX INFO: Access modifiers changed from: package-private */
    public static int pos() {
        try {
            android.media.MediaPlayer mediaPlayer = mp;
            if (mediaPlayer == null || !prepared) {
                return 0;
            }
            return mediaPlayer.getCurrentPosition();
        } catch (java.lang.Exception unused) {
            return 0;
        }
    }

    /* JADX INFO: Access modifiers changed from: package-private */
    public static int dur() {
        try {
            android.media.MediaPlayer mediaPlayer = mp;
            if (mediaPlayer == null || !prepared) {
                return 0;
            }
            return mediaPlayer.getDuration();
        } catch (java.lang.Exception unused) {
            return 0;
        }
    }

    static void changed() {
        java.util.Iterator it = new java.util.ArrayList(listeners).iterator();
        while (it.hasNext()) {
            ((java.lang.Runnable) it.next()).run();
        }
        com.jo0sef.flow.PlayService.sync(com.jo0sef.flow.S.ctx);
    }

    /* JADX INFO: Access modifiers changed from: package-private */
    public static void start(android.content.Context context, java.io.File file) {
        stop();
        com.jo0sef.flow.S.init(context);
        path = file.getAbsolutePath();
        audio = com.jo0sef.flow.S.kind(file) == 3;
        title = com.jo0sef.flow.S.cleanTitle(com.jo0sef.flow.S.baseName(file.getName()));
        prepared = false;
        error = false;
        cover = null;
        speed = com.jo0sef.flow.S.sp.getFloat("playspeed", 1.0f);
        loop = com.jo0sef.flow.S.sp.getBoolean("loop", false);
        vw = 0;
        vh = 0;
        final int i = generation + 1;
        generation = i;
        android.media.AudioManager audioManager = (android.media.AudioManager) com.jo0sef.flow.S.ctx.getSystemService("audio");
        am = audioManager;
        try {
            audioManager.requestAudioFocus(focus, 3, 1);
        } catch (java.lang.Exception unused) {
        }
        android.media.MediaPlayer mediaPlayer = new android.media.MediaPlayer();
        mp = mediaPlayer;
        try {
            mediaPlayer.setAudioAttributes(new android.media.AudioAttributes.Builder().setContentType(2).setUsage(1).build());
            mp.setWakeMode(com.jo0sef.flow.S.ctx, 1);
            mp.setDataSource(path);
            android.view.Surface surface2 = surface;
            if (surface2 != null) {
                mp.setSurface(surface2);
            }
            mp.setOnVideoSizeChangedListener(new android.media.MediaPlayer.OnVideoSizeChangedListener() { // from class: com.jo0sef.flow.Player$$ExternalSyntheticLambda1
                @Override // android.media.MediaPlayer.OnVideoSizeChangedListener
                public final void onVideoSizeChanged(android.media.MediaPlayer mediaPlayer2, int i2, int i3) {
                    com.jo0sef.flow.Player.lambda$start$0(mediaPlayer2, i2, i3);
                }
            });
            mp.setOnPreparedListener(new android.media.MediaPlayer.OnPreparedListener() { // from class: com.jo0sef.flow.Player$$ExternalSyntheticLambda2
                @Override // android.media.MediaPlayer.OnPreparedListener
                public final void onPrepared(android.media.MediaPlayer mediaPlayer2) {
                    com.jo0sef.flow.Player.lambda$start$1(i, mediaPlayer2);
                }
            });
            mp.setOnCompletionListener(new android.media.MediaPlayer.OnCompletionListener() { // from class: com.jo0sef.flow.Player$$ExternalSyntheticLambda3
                @Override // android.media.MediaPlayer.OnCompletionListener
                public final void onCompletion(android.media.MediaPlayer mediaPlayer2) {
                    com.jo0sef.flow.Player.lambda$start$3(i, mediaPlayer2);
                }
            });
            mp.setOnErrorListener(new android.media.MediaPlayer.OnErrorListener() { // from class: com.jo0sef.flow.Player$$ExternalSyntheticLambda4
                @Override // android.media.MediaPlayer.OnErrorListener
                public final boolean onError(android.media.MediaPlayer mediaPlayer2, int i2, int i3) {
                    return com.jo0sef.flow.Player.lambda$start$4(i, mediaPlayer2, i2, i3);
                }
            });
            mp.prepareAsync();
        } catch (java.lang.Exception unused2) {
            error = true;
        }
        new java.lang.Thread(new java.lang.Runnable() { // from class: com.jo0sef.flow.Player$$ExternalSyntheticLambda5
            @Override // java.lang.Runnable
            public final void run() {
                com.jo0sef.flow.Player.lambda$start$6(i);
            }
        }).start();
        changed();
    }

    /* JADX INFO: Access modifiers changed from: package-private */
    public static /* synthetic */ void lambda$start$0(android.media.MediaPlayer mediaPlayer, int i, int i2) {
        vw = i;
        vh = i2;
        java.lang.Runnable runnable = onSize;
        if (runnable != null) {
            main.post(runnable);
        }
    }

    /* JADX INFO: Access modifiers changed from: package-private */
    public static /* synthetic */ void lambda$start$1(int i, android.media.MediaPlayer mediaPlayer) {
        if (i != generation) {
            return;
        }
        prepared = true;
        if (com.jo0sef.flow.S.sp.getBoolean("autoplay", true)) {
            mediaPlayer.start();
        }
        float f = speed;
        if (f != 1.0f) {
            setSpeed(f);
        }
        changed();
    }

    /* JADX INFO: Access modifiers changed from: package-private */
    public static /* synthetic */ void lambda$start$2(int i, java.io.File file) {
        if (i != generation) {
            return;
        }
        switching = true;
        try {
            start(com.jo0sef.flow.S.ctx, file);
        } finally {
            switching = false;
        }
    }

    /* JADX INFO: Access modifiers changed from: package-private */
    public static /* synthetic */ void lambda$start$3(final int i, android.media.MediaPlayer mediaPlayer) {
        if (i != generation) {
            return;
        }
        if (loop) {
            mediaPlayer.seekTo(0);
            mediaPlayer.start();
        } else {
            final java.io.File nextOf = nextOf(path);
            if (nextOf != null) {
                main.post(new java.lang.Runnable() { // from class: com.jo0sef.flow.Player$$ExternalSyntheticLambda8
                    @Override // java.lang.Runnable
                    public final void run() {
                        com.jo0sef.flow.Player.lambda$start$2(i, nextOf);
                    }
                });
                return;
            }
        }
        changed();
    }

    /* JADX INFO: Access modifiers changed from: package-private */
    public static /* synthetic */ boolean lambda$start$4(int i, android.media.MediaPlayer mediaPlayer, int i2, int i3) {
        if (i != generation) {
            return true;
        }
        error = true;
        prepared = false;
        changed();
        return true;
    }

    /* JADX INFO: Access modifiers changed from: package-private */
    public static /* synthetic */ void lambda$start$5(int i, android.graphics.Bitmap bitmap) {
        if (i == generation) {
            cover = bitmap;
            changed();
        }
    }

    /* JADX INFO: Access modifiers changed from: package-private */
    public static /* synthetic */ void lambda$start$6(final int i) {
        final android.graphics.Bitmap load = audio ? com.jo0sef.flow.Covers.load(path, 600) : null;
        main.post(new java.lang.Runnable() { // from class: com.jo0sef.flow.Player$$ExternalSyntheticLambda0
            @Override // java.lang.Runnable
            public final void run() {
                com.jo0sef.flow.Player.lambda$start$5(i, load);
            }
        });
    }

    /* JADX INFO: Access modifiers changed from: package-private */
    public static /* synthetic */ void lambda$static$8(int i) {
        if (i == -1 || i == -2) {
            main.post(new java.lang.Runnable() { // from class: com.jo0sef.flow.Player$$ExternalSyntheticLambda9
                @Override // java.lang.Runnable
                public final void run() {
                    com.jo0sef.flow.Player.pause();
                }
            });
        }
    }

    /* JADX INFO: Access modifiers changed from: package-private */
    public static void toggle() {
        android.media.MediaPlayer mediaPlayer = mp;
        if (mediaPlayer == null || !prepared) {
            return;
        }
        try {
            if (mediaPlayer.isPlaying()) {
                mp.pause();
            } else {
                mp.start();
            }
        } catch (java.lang.Exception unused) {
        }
        changed();
    }

    /* JADX INFO: Access modifiers changed from: package-private */
    public static void pause() {
        try {
            android.media.MediaPlayer mediaPlayer = mp;
            if (mediaPlayer != null && prepared && mediaPlayer.isPlaying()) {
                mp.pause();
            }
        } catch (java.lang.Exception unused) {
        }
        changed();
    }

    /* JADX INFO: Access modifiers changed from: package-private */
    public static void seek(int i) {
        try {
            android.media.MediaPlayer mediaPlayer = mp;
            if (mediaPlayer != null && prepared) {
                mediaPlayer.seekTo(java.lang.Math.max(0, java.lang.Math.min(i, dur())));
            }
        } catch (java.lang.Exception unused) {
        }
        changed();
    }

    /* JADX INFO: Access modifiers changed from: package-private */
    public static void skip(int i) {
        seek(pos() + i);
    }

    /* JADX INFO: Access modifiers changed from: package-private */
    public static void setSpeed(float f) {
        speed = f;
        android.media.MediaPlayer mediaPlayer = mp;
        if (mediaPlayer != null && prepared) {
            try {
                boolean isPlaying = mediaPlayer.isPlaying();
                android.media.PlaybackParams playbackParams = new android.media.PlaybackParams();
                playbackParams.setSpeed(f);
                mp.setPlaybackParams(playbackParams);
                if (!isPlaying) {
                    mp.pause();
                }
            } catch (java.lang.Exception unused) {
            }
        }
        changed();
    }

    /* JADX INFO: Access modifiers changed from: package-private */
    public static void setSurface(android.view.Surface surface2) {
        surface = surface2;
        try {
            android.media.MediaPlayer mediaPlayer = mp;
            if (mediaPlayer != null) {
                mediaPlayer.setSurface(surface2);
            }
        } catch (java.lang.Exception unused) {
        }
    }

    static java.io.File nextOf(java.lang.String str) {
        java.io.File file;
        java.io.File parentFile;
        try {
            file = new java.io.File(str);
            parentFile = file.getParentFile();
        } catch (java.lang.Exception unused) {
        }
        if (parentFile == null) {
            return null;
        }
        int kind = com.jo0sef.flow.S.kind(file);
        java.io.File[] listFiles = parentFile.listFiles();
        if (listFiles == null) {
            return null;
        }
        final java.util.Set<java.lang.String> pins = com.jo0sef.flow.FilesScreen.pins();
        final int sortFor = com.jo0sef.flow.FilesScreen.sortFor(parentFile);
        java.util.ArrayList<java.io.File> arrayList = new java.util.ArrayList();
        for (java.io.File file2 : listFiles) {
            if (file2.isFile() && !file2.getName().startsWith(".") && com.jo0sef.flow.S.kind(file2) == kind) {
                arrayList.add(file2);
            }
        }
        final java.util.HashMap hashMap = new java.util.HashMap();
        for (java.io.File file3 : arrayList) {
            hashMap.put(file3, new long[]{file3.lastModified(), file3.length()});
        }
        java.util.Collections.sort(arrayList, new java.util.Comparator() { // from class: com.jo0sef.flow.Player$$ExternalSyntheticLambda7
            @Override // java.util.Comparator
            public final int compare(java.lang.Object obj, java.lang.Object obj2) {
                return com.jo0sef.flow.Player.lambda$nextOf$9(pins, sortFor, hashMap, (java.io.File) obj, (java.io.File) obj2);
            }
        });
        for (int i = 0; i < arrayList.size() - 1; i++) {
            if (((java.io.File) arrayList.get(i)).getAbsolutePath().equals(file.getAbsolutePath())) {
                return (java.io.File) arrayList.get(i + 1);
            }
        }
        return null;
    }

    /* JADX INFO: Access modifiers changed from: package-private */
    /* JADX WARN: Removed duplicated region for block: B:28:0x008a  */
    /* JADX WARN: Removed duplicated region for block: B:31:? A[RETURN, SYNTHETIC] */
    /*
        Code decompiled incorrectly, please refer to instructions dump.
        To view partially-correct add '--show-bad-code' argument
    */
    public static /* synthetic */ int lambda$nextOf$9(java.util.Set r4, int r5, java.util.Map r6, java.io.File r7, java.io.File r8) {
        /*
            java.lang.String r0 = com.jo0sef.flow.FilesScreen.rel(r7)
            boolean r0 = r4.contains(r0)
            java.lang.String r1 = com.jo0sef.flow.FilesScreen.rel(r8)
            boolean r4 = r4.contains(r1)
            r1 = 1
            if (r0 == r4) goto L17
            if (r0 == 0) goto L16
            r1 = -1
        L16:
            return r1
        L17:
            r4 = 0
            if (r5 == r1) goto L73
            r0 = 2
            if (r5 == r0) goto L5e
            r0 = 3
            if (r5 == r0) goto L4d
            r4 = 4
            if (r5 == r4) goto L40
            r4 = 5
            if (r5 == r4) goto L2f
            java.lang.String r4 = r7.getName()
            java.lang.String r5 = r8.getName()
            goto L48
        L2f:
            java.lang.Object r4 = r6.get(r7)
            long[] r4 = (long[]) r4
            r2 = r4[r1]
            java.lang.Object r4 = r6.get(r8)
            long[] r4 = (long[]) r4
            r5 = r4[r1]
            goto L6e
        L40:
            java.lang.String r4 = r8.getName()
            java.lang.String r5 = r7.getName()
        L48:
            int r4 = r4.compareToIgnoreCase(r5)
            goto L87
        L4d:
            java.lang.Object r5 = r6.get(r7)
            long[] r5 = (long[]) r5
            r0 = r5[r4]
            java.lang.Object r5 = r6.get(r8)
            long[] r5 = (long[]) r5
            r4 = r5[r4]
            goto L83
        L5e:
            java.lang.Object r4 = r6.get(r8)
            long[] r4 = (long[]) r4
            r2 = r4[r1]
            java.lang.Object r4 = r6.get(r7)
            long[] r4 = (long[]) r4
            r5 = r4[r1]
        L6e:
            int r4 = java.lang.Long.compare(r2, r5)
            goto L87
        L73:
            java.lang.Object r5 = r6.get(r8)
            long[] r5 = (long[]) r5
            r0 = r5[r4]
            java.lang.Object r5 = r6.get(r7)
            long[] r5 = (long[]) r5
            r4 = r5[r4]
        L83:
            int r4 = java.lang.Long.compare(r0, r4)
        L87:
            if (r4 == 0) goto L8a
            goto L96
        L8a:
            java.lang.String r4 = r7.getName()
            java.lang.String r5 = r8.getName()
            int r4 = r4.compareToIgnoreCase(r5)
        L96:
            return r4
        */
        throw new UnsupportedOperationException("Method not decompiled: com.jo0sef.flow.Player.lambda$nextOf$9(java.util.Set, int, java.util.Map, java.io.File, java.io.File):int");
    }

    /* JADX INFO: Access modifiers changed from: package-private */
    public static void stop() {
        generation++;
        android.media.MediaPlayer mediaPlayer = mp;
        if (mediaPlayer != null) {
            try {
                mediaPlayer.setSurface(null);
                mp.stop();
            } catch (java.lang.Exception unused) {
            }
            try {
                mp.release();
            } catch (java.lang.Exception unused2) {
            }
        }
        mp = null;
        prepared = false;
        path = "";
        cover = null;
        try {
            android.media.AudioManager audioManager = am;
            if (audioManager != null) {
                audioManager.abandonAudioFocus(focus);
            }
        } catch (java.lang.Exception unused3) {
        }
        if (switching) {
            return;
        }
        changed();
    }
}
