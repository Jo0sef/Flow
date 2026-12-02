package com.jo0sef.flow;

import android.media.MediaCodec;
import android.media.MediaExtractor;
import android.media.MediaFormat;
import android.media.MediaMuxer;

import java.io.File;
import java.nio.ByteBuffer;

/** Ringtone cut for any audio: stream copy when the audio is AAC, otherwise decode and re-encode to AAC (m4a). */
final class Clip {
    private MediaCodec enc;
    private MediaMuxer mux;
    private boolean muxStarted = false;
    private boolean encDone = false;
    private long framesIn = 0;
    private int sr = 44100, ch = 2;
    private final MediaCodec.BufferInfo ei = new MediaCodec.BufferInfo();

    /** Same signature as Media.clipAudio (start/end in seconds). */
    static boolean clipAudioAny(String in, String out, double s, double e) {
        try { if (Media.clipAudio(in, out, s, e)) return true; } catch (Throwable t) { }
        new File(out).delete();
        try {
            boolean ok = new Clip().reencode(in, out, s, e);
            if (!ok) new File(out).delete();
            return ok;
        } catch (Throwable t) {
            new File(out).delete();
            return false;
        }
    }

    private void startEnc() throws Exception {
        MediaFormat f = MediaFormat.createAudioFormat("audio/mp4a-latm", sr, ch);
        f.setInteger(MediaFormat.KEY_AAC_PROFILE, android.media.MediaCodecInfo.CodecProfileLevel.AACObjectLC);
        f.setInteger(MediaFormat.KEY_BIT_RATE, ch == 1 ? 96000 : 128000);
        f.setInteger(MediaFormat.KEY_MAX_INPUT_SIZE, 65536);
        enc = MediaCodec.createEncoderByType("audio/mp4a-latm");
        enc.configure(f, null, null, MediaCodec.CONFIGURE_FLAG_ENCODE);
        enc.start();
    }

    private void drain() {
        while (true) {
            int eo = enc.dequeueOutputBuffer(ei, 0);
            if (eo == MediaCodec.INFO_OUTPUT_FORMAT_CHANGED) {
                mux.addTrack(enc.getOutputFormat());
                mux.start();
                muxStarted = true;
            } else if (eo >= 0) {
                ByteBuffer b = enc.getOutputBuffer(eo);
                if ((ei.flags & MediaCodec.BUFFER_FLAG_CODEC_CONFIG) != 0) ei.size = 0;
                if (ei.size > 0 && muxStarted) {
                    b.position(ei.offset); b.limit(ei.offset + ei.size);
                    mux.writeSampleData(0, b, ei);
                }
                enc.releaseOutputBuffer(eo, false);
                if ((ei.flags & MediaCodec.BUFFER_FLAG_END_OF_STREAM) != 0) { encDone = true; return; }
            } else {
                return;
            }
        }
    }

    private void push(byte[] d, int off, int len) {
        while (len > 0) {
            int ib = enc.dequeueInputBuffer(10000);
            if (ib < 0) { drain(); continue; }
            ByteBuffer b = enc.getInputBuffer(ib);
            b.clear();
            int n = Math.min(len, b.capacity());
            n -= n % (2 * ch);
            if (n <= 0) n = Math.min(len, b.capacity());
            b.put(d, off, n);
            long pts = framesIn * 1000000L / sr;
            enc.queueInputBuffer(ib, 0, n, pts, 0);
            framesIn += n / (2 * ch);
            off += n; len -= n;
            drain();
        }
    }

    private boolean reencode(String in, String out, double s, double e) throws Exception {
        MediaExtractor ex = new MediaExtractor();
        ex.setDataSource(in);
        int track = -1; MediaFormat fmt = null;
        for (int i = 0; i < ex.getTrackCount(); i++) {
            MediaFormat f = ex.getTrackFormat(i);
            String m = f.getString(MediaFormat.KEY_MIME);
            if (m != null && m.startsWith("audio/")) { track = i; fmt = f; break; }
        }
        if (track < 0) { ex.release(); return false; }
        ex.selectTrack(track);
        long startUs = (long) (s * 1000000d), endUs = (long) (e * 1000000d);
        ex.seekTo(startUs, MediaExtractor.SEEK_TO_PREVIOUS_SYNC);
        MediaCodec dec = MediaCodec.createDecoderByType(fmt.getString(MediaFormat.KEY_MIME));
        dec.configure(fmt, null, null, 0);
        dec.start();
        mux = new MediaMuxer(out, MediaMuxer.OutputFormat.MUXER_OUTPUT_MPEG_4);
        MediaCodec.BufferInfo di = new MediaCodec.BufferInfo();
        boolean inDone = false, decDone = false, gotAny = false;
        long limitFrames = -1;
        byte[] tmp = new byte[65536];
        long t0 = System.currentTimeMillis();
        try {
            if (fmt.containsKey(MediaFormat.KEY_SAMPLE_RATE)) sr = fmt.getInteger(MediaFormat.KEY_SAMPLE_RATE);
            if (fmt.containsKey(MediaFormat.KEY_CHANNEL_COUNT)) ch = fmt.getInteger(MediaFormat.KEY_CHANNEL_COUNT);
            while (!decDone && System.currentTimeMillis() - t0 < 120000) {
                if (!inDone) {
                    int ib = dec.dequeueInputBuffer(0);
                    if (ib >= 0) {
                        ByteBuffer buf = dec.getInputBuffer(ib);
                        int n = ex.readSampleData(buf, 0);
                        long st = ex.getSampleTime();
                        if (n < 0 || st > endUs + 200000L) {
                            dec.queueInputBuffer(ib, 0, 0, 0, MediaCodec.BUFFER_FLAG_END_OF_STREAM);
                            inDone = true;
                        } else {
                            dec.queueInputBuffer(ib, 0, n, st, 0);
                            ex.advance();
                        }
                    }
                }
                int ob = dec.dequeueOutputBuffer(di, 10000);
                if (ob == MediaCodec.INFO_OUTPUT_FORMAT_CHANGED) {
                    MediaFormat of = dec.getOutputFormat();
                    if (of.containsKey(MediaFormat.KEY_SAMPLE_RATE)) sr = of.getInteger(MediaFormat.KEY_SAMPLE_RATE);
                    if (of.containsKey(MediaFormat.KEY_CHANNEL_COUNT)) ch = of.getInteger(MediaFormat.KEY_CHANNEL_COUNT);
                } else if (ob >= 0) {
                    if (ch < 1 || ch > 2) throw new Exception("unsupported channel count " + ch);
                    if (enc == null) { startEnc(); limitFrames = (long) ((e - s) * sr); }
                    if (di.size > 0) {
                        ByteBuffer b = dec.getOutputBuffer(ob);
                        b.position(di.offset); b.limit(di.offset + di.size);
                        int skipFrames = 0;
                        if (di.presentationTimeUs < startUs) skipFrames = (int) ((startUs - di.presentationTimeUs) * sr / 1000000L);
                        int skipBytes = skipFrames * 2 * ch;
                        if (skipBytes >= di.size) {
                            // entire buffer is before the cut start
                        } else {
                            b.position(di.offset + skipBytes);
                            int remain = di.size - skipBytes;
                            while (remain > 0) {
                                long left = (limitFrames - framesIn) * 2 * ch;
                                if (left <= 0) { decDone = true; break; }
                                int n = (int) Math.min(Math.min(remain, tmp.length), left);
                                b.get(tmp, 0, n);
                                push(tmp, 0, n);
                                gotAny = true;
                                remain -= n;
                            }
                        }
                    }
                    dec.releaseOutputBuffer(ob, false);
                    if ((di.flags & MediaCodec.BUFFER_FLAG_END_OF_STREAM) != 0) decDone = true;
                    if (limitFrames > 0 && framesIn >= limitFrames) decDone = true;
                }
            }
            if (enc == null || !gotAny) return false;
            // end of stream for the encoder
            int ib;
            while ((ib = enc.dequeueInputBuffer(10000)) < 0) drain();
            enc.queueInputBuffer(ib, 0, 0, framesIn * 1000000L / sr, MediaCodec.BUFFER_FLAG_END_OF_STREAM);
            long t1 = System.currentTimeMillis();
            while (!encDone && System.currentTimeMillis() - t1 < 20000) { drain(); if (!encDone) Thread.sleep(5); }
            return encDone && muxStarted;
        } finally {
            try { dec.stop(); dec.release(); } catch (Throwable t) { }
            try { if (enc != null) { enc.stop(); enc.release(); } } catch (Throwable t) { }
            try { if (muxStarted) mux.stop(); mux.release(); } catch (Throwable t) { }
            try { ex.release(); } catch (Throwable t) { }
        }
    }
}
