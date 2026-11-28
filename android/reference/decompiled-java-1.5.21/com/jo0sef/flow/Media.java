package com.jo0sef.flow;
/* JADX INFO: Access modifiers changed from: package-private */
/* loaded from: classes.dex */
public final class Media {
    Media() {
    }

    /* JADX INFO: Access modifiers changed from: package-private */
    public static int findTrack(android.media.MediaExtractor mediaExtractor, java.lang.String str) {
        for (int i = 0; i < mediaExtractor.getTrackCount(); i++) {
            java.lang.String string = mediaExtractor.getTrackFormat(i).getString("mime");
            if (string != null && string.startsWith(str)) {
                return i;
            }
        }
        return -1;
    }

    /* JADX INFO: Access modifiers changed from: package-private */
    public static void copy(android.media.MediaExtractor mediaExtractor, android.media.MediaMuxer mediaMuxer, int i, int i2, long j, long j2) {
        mediaExtractor.selectTrack(i);
        int i3 = (j > 0L ? 1 : (j == 0L ? 0 : -1));
        if (i3 > 0) {
            mediaExtractor.seekTo(j, 0);
        }
        java.nio.ByteBuffer allocate = java.nio.ByteBuffer.allocate(2097152);
        android.media.MediaCodec.BufferInfo bufferInfo = new android.media.MediaCodec.BufferInfo();
        long j3 = -1;
        while (true) {
            int readSampleData = mediaExtractor.readSampleData(allocate, 0);
            if (readSampleData >= 0) {
                long sampleTime = mediaExtractor.getSampleTime();
                if (j2 > 0 && sampleTime > j2) {
                    break;
                } else if (i3 > 0 && sampleTime < j) {
                    mediaExtractor.advance();
                } else {
                    if (j3 < 0) {
                        j3 = i3 > 0 ? j : 0L;
                    }
                    bufferInfo.offset = 0;
                    bufferInfo.size = readSampleData;
                    bufferInfo.presentationTimeUs = java.lang.Math.max(0L, sampleTime - j3);
                    bufferInfo.flags = (mediaExtractor.getSampleFlags() & 1) == 0 ? 0 : 1;
                    mediaMuxer.writeSampleData(i2, allocate, bufferInfo);
                    mediaExtractor.advance();
                }
            } else {
                break;
            }
        }
        mediaExtractor.unselectTrack(i);
    }

    /* JADX INFO: Access modifiers changed from: package-private */
    /* JADX WARN: Removed duplicated region for block: B:48:0x0084 A[EXC_TOP_SPLITTER, SYNTHETIC] */
    /*
        Code decompiled incorrectly, please refer to instructions dump.
        To view partially-correct add '--show-bad-code' argument
    */
    public static boolean mux(java.lang.String r12, java.lang.String r13, java.lang.String r14) {
        /*
            android.media.MediaExtractor r8 = new android.media.MediaExtractor
            r8.<init>()
            android.media.MediaExtractor r9 = new android.media.MediaExtractor
            r9.<init>()
            r0 = 0
            r10 = 0
            r8.setDataSource(r12)     // Catch: java.lang.Throwable -> L6b java.lang.Exception -> L6d
            r9.setDataSource(r13)     // Catch: java.lang.Throwable -> L6b java.lang.Exception -> L6d
            java.lang.String r12 = "video/"
            int r2 = findTrack(r8, r12)     // Catch: java.lang.Throwable -> L6b java.lang.Exception -> L6d
            java.lang.String r12 = "audio/"
            int r12 = findTrack(r9, r12)     // Catch: java.lang.Throwable -> L6b java.lang.Exception -> L6d
            if (r2 < 0) goto L64
            if (r12 >= 0) goto L23
            goto L64
        L23:
            android.media.MediaMuxer r13 = new android.media.MediaMuxer     // Catch: java.lang.Throwable -> L6b java.lang.Exception -> L6d
            r13.<init>(r14, r10)     // Catch: java.lang.Throwable -> L6b java.lang.Exception -> L6d
            android.media.MediaFormat r14 = r8.getTrackFormat(r2)     // Catch: java.lang.Throwable -> L5f java.lang.Exception -> L62
            int r3 = r13.addTrack(r14)     // Catch: java.lang.Throwable -> L5f java.lang.Exception -> L62
            android.media.MediaFormat r14 = r9.getTrackFormat(r12)     // Catch: java.lang.Throwable -> L5f java.lang.Exception -> L62
            int r14 = r13.addTrack(r14)     // Catch: java.lang.Throwable -> L5f java.lang.Exception -> L62
            r13.start()     // Catch: java.lang.Throwable -> L5f java.lang.Exception -> L62
            r4 = 0
            r6 = 0
            r11 = 1
            r0 = r8
            r1 = r13
            copy(r0, r1, r2, r3, r4, r6)     // Catch: java.lang.Exception -> L5d java.lang.Throwable -> L5f
            r4 = 0
            r6 = 0
            r0 = r9
            r1 = r13
            r2 = r12
            r3 = r14
            copy(r0, r1, r2, r3, r4, r6)     // Catch: java.lang.Exception -> L5d java.lang.Throwable -> L5f
            r13.stop()     // Catch: java.lang.Exception -> L5d java.lang.Throwable -> L5f
            r13.release()     // Catch: java.lang.Exception -> L56
        L56:
            r8.release()
            r9.release()
            return r11
        L5d:
            r0 = r13
            goto L6e
        L5f:
            r12 = move-exception
            r0 = r13
            goto L76
        L62:
            r0 = r13
            goto L6d
        L64:
            r8.release()
            r9.release()
            return r10
        L6b:
            r12 = move-exception
            goto L76
        L6d:
            r11 = r10
        L6e:
            if (r0 == 0) goto L82
            if (r11 == 0) goto L82
            r0.stop()     // Catch: java.lang.Throwable -> L6b java.lang.Exception -> L82
            goto L82
        L76:
            if (r0 == 0) goto L7b
            r0.release()     // Catch: java.lang.Exception -> L7b
        L7b:
            r8.release()
            r9.release()
            throw r12
        L82:
            if (r0 == 0) goto L64
            r0.release()     // Catch: java.lang.Exception -> L64
            goto L64
        */
        throw new UnsupportedOperationException("Method not decompiled: com.jo0sef.flow.Media.mux(java.lang.String, java.lang.String, java.lang.String):boolean");
    }

    /* JADX INFO: Access modifiers changed from: package-private */
    public static boolean extractAudio(java.lang.String str, java.lang.String str2) {
        return clipAudio(str, str2, 0.0d, 0.0d);
    }

    /* JADX INFO: Access modifiers changed from: package-private */
    public static boolean clipAudio(java.lang.String str, java.lang.String str2, double d, double d2) {
        boolean z;
        android.media.MediaExtractor mediaExtractor = new android.media.MediaExtractor();
        android.media.MediaMuxer mediaMuxer = null;
        try {
            try {
                mediaExtractor.setDataSource(str);
                int findTrack = findTrack(mediaExtractor, "audio/");
                if (findTrack < 0) {
                    mediaExtractor.release();
                    return false;
                }
                android.media.MediaFormat trackFormat = mediaExtractor.getTrackFormat(findTrack);
                if (!"audio/mp4a-latm".equals(trackFormat.getString("mime"))) {
                    mediaExtractor.release();
                    return false;
                }
                android.media.MediaMuxer mediaMuxer2 = new android.media.MediaMuxer(str2, 0);
                try {
                    try {
                        int addTrack = mediaMuxer2.addTrack(trackFormat);
                        mediaMuxer2.start();
                        z = true;
                        try {
                            copy(mediaExtractor, mediaMuxer2, findTrack, addTrack, (long) (d * 1000000.0d), d2 > 0.0d ? (long) (1000000.0d * d2) : 0L);
                            mediaMuxer2.stop();
                            try {
                                mediaMuxer2.release();
                            } catch (java.lang.Exception unused) {
                            }
                            mediaExtractor.release();
                            return true;
                        } catch (java.lang.Exception unused2) {
                            mediaMuxer = mediaMuxer2;
                            if (mediaMuxer != null && z) {
                                try {
                                    mediaMuxer.stop();
                                } catch (java.lang.Exception unused3) {
                                }
                            }
                            new java.io.File(str2).delete();
                            if (mediaMuxer != null) {
                                try {
                                    mediaMuxer.release();
                                } catch (java.lang.Exception unused4) {
                                }
                            }
                            mediaExtractor.release();
                            return false;
                        }
                    } catch (java.lang.Exception unused5) {
                        z = false;
                    }
                } catch (java.lang.Throwable th) {
                    th = th;
                    mediaMuxer = mediaMuxer2;
                    if (mediaMuxer != null) {
                        try {
                            mediaMuxer.release();
                        } catch (java.lang.Exception unused6) {
                        }
                    }
                    mediaExtractor.release();
                    throw th;
                }
            } catch (java.lang.Throwable th2) {
                th = th2;
            }
        } catch (java.lang.Exception unused7) {
            z = false;
        }
    }

    /* JADX INFO: Access modifiers changed from: package-private */
    /* JADX WARN: Removed duplicated region for block: B:71:0x00be A[EXC_TOP_SPLITTER, SYNTHETIC] */
    /*
        Code decompiled incorrectly, please refer to instructions dump.
        To view partially-correct add '--show-bad-code' argument
    */
    public static boolean remuxAll(java.lang.String r12, java.lang.String r13) {
        /*
            java.lang.String r0 = "mime"
            android.media.MediaExtractor r9 = new android.media.MediaExtractor
            r9.<init>()
            r1 = 0
            r10 = 0
            r9.setDataSource(r12)     // Catch: java.lang.Throwable -> La8 java.lang.Exception -> Laa
            java.lang.String r12 = "video/"
            int r3 = findTrack(r9, r12)     // Catch: java.lang.Throwable -> La8 java.lang.Exception -> Laa
            if (r3 >= 0) goto L18
            r9.release()
            return r10
        L18:
            android.media.MediaFormat r12 = r9.getTrackFormat(r3)     // Catch: java.lang.Throwable -> La8 java.lang.Exception -> Laa
            java.lang.String r12 = r12.getString(r0)     // Catch: java.lang.Throwable -> La8 java.lang.Exception -> Laa
            java.lang.String r2 = "video/avc"
            boolean r2 = r2.equals(r12)     // Catch: java.lang.Throwable -> La8 java.lang.Exception -> Laa
            if (r2 != 0) goto L44
            java.lang.String r2 = "video/hevc"
            boolean r2 = r2.equals(r12)     // Catch: java.lang.Throwable -> La8 java.lang.Exception -> Laa
            if (r2 != 0) goto L44
            java.lang.String r2 = "video/mp4v-es"
            boolean r2 = r2.equals(r12)     // Catch: java.lang.Throwable -> La8 java.lang.Exception -> Laa
            if (r2 != 0) goto L44
            java.lang.String r2 = "video/3gpp"
            boolean r12 = r2.equals(r12)     // Catch: java.lang.Throwable -> La8 java.lang.Exception -> Laa
            if (r12 != 0) goto L44
            r9.release()
            return r10
        L44:
            java.lang.String r12 = "audio/"
            int r12 = findTrack(r9, r12)     // Catch: java.lang.Throwable -> La8 java.lang.Exception -> Laa
            r2 = -1
            if (r12 < 0) goto L5e
            java.lang.String r4 = "audio/mp4a-latm"
            android.media.MediaFormat r5 = r9.getTrackFormat(r12)     // Catch: java.lang.Throwable -> La8 java.lang.Exception -> Laa
            java.lang.String r0 = r5.getString(r0)     // Catch: java.lang.Throwable -> La8 java.lang.Exception -> Laa
            boolean r0 = r4.equals(r0)     // Catch: java.lang.Throwable -> La8 java.lang.Exception -> Laa
            if (r0 != 0) goto L5e
            r12 = r2
        L5e:
            android.media.MediaMuxer r0 = new android.media.MediaMuxer     // Catch: java.lang.Throwable -> La8 java.lang.Exception -> Laa
            r0.<init>(r13, r10)     // Catch: java.lang.Throwable -> La8 java.lang.Exception -> Laa
            android.media.MediaFormat r13 = r9.getTrackFormat(r3)     // Catch: java.lang.Throwable -> La3 java.lang.Exception -> La6
            int r4 = r0.addTrack(r13)     // Catch: java.lang.Throwable -> La3 java.lang.Exception -> La6
            if (r12 < 0) goto L76
            android.media.MediaFormat r13 = r9.getTrackFormat(r12)     // Catch: java.lang.Throwable -> La3 java.lang.Exception -> La6
            int r13 = r0.addTrack(r13)     // Catch: java.lang.Throwable -> La3 java.lang.Exception -> La6
            goto L77
        L76:
            r13 = r2
        L77:
            r0.start()     // Catch: java.lang.Throwable -> La3 java.lang.Exception -> La6
            r5 = 0
            r7 = 0
            r11 = 1
            r1 = r9
            r2 = r0
            copy(r1, r2, r3, r4, r5, r7)     // Catch: java.lang.Exception -> La1 java.lang.Throwable -> La3
            if (r12 < 0) goto L97
            r1 = 0
            r3 = 2
            r9.seekTo(r1, r3)     // Catch: java.lang.Exception -> La1 java.lang.Throwable -> La3
            r5 = 0
            r7 = 0
            r1 = r9
            r2 = r0
            r3 = r12
            r4 = r13
            copy(r1, r2, r3, r4, r5, r7)     // Catch: java.lang.Exception -> La1 java.lang.Throwable -> La3
        L97:
            r0.stop()     // Catch: java.lang.Exception -> La1 java.lang.Throwable -> La3
            r0.release()     // Catch: java.lang.Exception -> L9d
        L9d:
            r9.release()
            return r11
        La1:
            r1 = r0
            goto Lab
        La3:
            r12 = move-exception
            r1 = r0
            goto Lb3
        La6:
            r1 = r0
            goto Laa
        La8:
            r12 = move-exception
            goto Lb3
        Laa:
            r11 = r10
        Lab:
            if (r1 == 0) goto Lbc
            if (r11 == 0) goto Lbc
            r1.stop()     // Catch: java.lang.Throwable -> La8 java.lang.Exception -> Lbc
            goto Lbc
        Lb3:
            if (r1 == 0) goto Lb8
            r1.release()     // Catch: java.lang.Exception -> Lb8
        Lb8:
            r9.release()
            throw r12
        Lbc:
            if (r1 == 0) goto Lc1
            r1.release()     // Catch: java.lang.Exception -> Lc1
        Lc1:
            r9.release()
            return r10
        */
        throw new UnsupportedOperationException("Method not decompiled: com.jo0sef.flow.Media.remuxAll(java.lang.String, java.lang.String):boolean");
    }
}
