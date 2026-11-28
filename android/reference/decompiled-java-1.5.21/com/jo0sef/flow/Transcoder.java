package com.jo0sef.flow;
/* loaded from: classes.dex */
final class Transcoder {
    static final long TMO = 10000;
    static boolean muxStarted;

    Transcoder() {
    }

    /* JADX INFO: Access modifiers changed from: package-private */
    /* JADX WARN: Removed duplicated region for block: B:116:0x0292 A[ADDED_TO_REGION] */
    /* JADX WARN: Removed duplicated region for block: B:143:0x0299 A[EXC_TOP_SPLITTER, SYNTHETIC] */
    /* JADX WARN: Removed duplicated region for block: B:51:0x017d A[Catch: all -> 0x024b, TryCatch #6 {all -> 0x024b, blocks: (B:37:0x0131, B:41:0x013d, B:43:0x0145, B:45:0x0152, B:51:0x017d, B:53:0x0187, B:57:0x0190, B:46:0x0162), top: B:139:0x0131 }] */
    /* JADX WARN: Removed duplicated region for block: B:66:0x01b9  */
    /* JADX WARN: Removed duplicated region for block: B:70:0x01c7 A[Catch: all -> 0x0259, TryCatch #5 {all -> 0x0259, blocks: (B:60:0x0197, B:63:0x01aa, B:68:0x01c0, B:70:0x01c7, B:72:0x01d1, B:73:0x01d9, B:90:0x0224, B:93:0x022d, B:94:0x0234, B:75:0x01e6, B:77:0x01f2, B:78:0x01f5, B:81:0x01fb, B:82:0x020b, B:61:0x01a1, B:97:0x0240, B:98:0x024a, B:101:0x0252, B:104:0x025d, B:105:0x0263, B:108:0x026a, B:109:0x027a), top: B:138:0x0197 }] */
    /* JADX WARN: Removed duplicated region for block: B:74:0x01e4  */
    /* JADX WARN: Removed duplicated region for block: B:90:0x0224 A[Catch: all -> 0x0259, TryCatch #5 {all -> 0x0259, blocks: (B:60:0x0197, B:63:0x01aa, B:68:0x01c0, B:70:0x01c7, B:72:0x01d1, B:73:0x01d9, B:90:0x0224, B:93:0x022d, B:94:0x0234, B:75:0x01e6, B:77:0x01f2, B:78:0x01f5, B:81:0x01fb, B:82:0x020b, B:61:0x01a1, B:97:0x0240, B:98:0x024a, B:101:0x0252, B:104:0x025d, B:105:0x0263, B:108:0x026a, B:109:0x027a), top: B:138:0x0197 }] */
    /* JADX WARN: Removed duplicated region for block: B:95:0x0235  */
    /*
        Code decompiled incorrectly, please refer to instructions dump.
        To view partially-correct add '--show-bad-code' argument
    */
    public static boolean toMp4(java.lang.String r30, java.lang.String r31, java.io.File r32) {
        /*
            Method dump skipped, instructions count: 684
            To view this dump add '--comments-level debug' option
        */
        throw new UnsupportedOperationException("Method not decompiled: com.jo0sef.flow.Transcoder.toMp4(java.lang.String, java.lang.String, java.io.File):boolean");
    }

    /* JADX WARN: Removed duplicated region for block: B:101:0x0249  */
    /* JADX WARN: Removed duplicated region for block: B:105:0x0256 A[Catch: all -> 0x0251, TryCatch #19 {all -> 0x0251, blocks: (B:71:0x01a4, B:73:0x01aa, B:74:0x01b1, B:79:0x01cc, B:82:0x01dd, B:84:0x01e3, B:85:0x01ee, B:92:0x022f, B:95:0x023f, B:105:0x0256, B:108:0x0260, B:109:0x0267), top: B:197:0x01a4 }] */
    /* JADX WARN: Removed duplicated region for block: B:110:0x0268  */
    /* JADX WARN: Removed duplicated region for block: B:173:0x02ba A[EXC_TOP_SPLITTER, SYNTHETIC] */
    /* JADX WARN: Removed duplicated region for block: B:181:0x02c2 A[EXC_TOP_SPLITTER, SYNTHETIC] */
    /* JADX WARN: Removed duplicated region for block: B:187:0x011c A[EXC_TOP_SPLITTER, SYNTHETIC] */
    /* JADX WARN: Removed duplicated region for block: B:193:0x02ca A[EXC_TOP_SPLITTER, SYNTHETIC] */
    /* JADX WARN: Removed duplicated region for block: B:205:0x00c0 A[EXC_TOP_SPLITTER, SYNTHETIC] */
    /* JADX WARN: Removed duplicated region for block: B:88:0x020e  */
    /* JADX WARN: Removed duplicated region for block: B:90:0x0222  */
    /* JADX WARN: Removed duplicated region for block: B:92:0x022f A[Catch: all -> 0x0251, TryCatch #19 {all -> 0x0251, blocks: (B:71:0x01a4, B:73:0x01aa, B:74:0x01b1, B:79:0x01cc, B:82:0x01dd, B:84:0x01e3, B:85:0x01ee, B:92:0x022f, B:95:0x023f, B:105:0x0256, B:108:0x0260, B:109:0x0267), top: B:197:0x01a4 }] */
    /* JADX WARN: Type inference failed for: r4v21 */
    /* JADX WARN: Type inference failed for: r4v26 */
    /* JADX WARN: Type inference failed for: r4v6, types: [android.view.Surface, android.media.MediaCrypto] */
    /*
        Code decompiled incorrectly, please refer to instructions dump.
        To view partially-correct add '--show-bad-code' argument
    */
    static boolean audioToAac(java.lang.String r38, java.lang.String r39) {
        /*
            Method dump skipped, instructions count: 753
            To view this dump add '--comments-level debug' option
        */
        throw new UnsupportedOperationException("Method not decompiled: com.jo0sef.flow.Transcoder.audioToAac(java.lang.String, java.lang.String):boolean");
    }

    static boolean drainAudio(android.media.MediaCodec mediaCodec, android.media.MediaMuxer mediaMuxer, android.media.MediaCodec.BufferInfo bufferInfo, int[] iArr, boolean z) {
        boolean z2;
        while (true) {
            int dequeueOutputBuffer = mediaCodec.dequeueOutputBuffer(bufferInfo, 0L);
            z2 = true;
            if (dequeueOutputBuffer != -2) {
                if (dequeueOutputBuffer < 0) {
                    z2 = false;
                    break;
                }
                java.nio.ByteBuffer outputBuffer = mediaCodec.getOutputBuffer(dequeueOutputBuffer);
                if ((bufferInfo.flags & 2) != 0) {
                    bufferInfo.size = 0;
                }
                if (bufferInfo.size > 0 && muxStarted) {
                    outputBuffer.position(bufferInfo.offset);
                    outputBuffer.limit(bufferInfo.offset + bufferInfo.size);
                    mediaMuxer.writeSampleData(iArr[0], outputBuffer, bufferInfo);
                }
                mediaCodec.releaseOutputBuffer(dequeueOutputBuffer, false);
                if ((bufferInfo.flags & 4) != 0) {
                    break;
                }
            } else {
                iArr[0] = mediaMuxer.addTrack(mediaCodec.getOutputFormat());
                mediaMuxer.start();
                muxStarted = true;
            }
        }
        return z ? z2 : muxStarted;
    }
}
