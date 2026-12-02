package com.jo0sef.flow;

import android.app.AlertDialog;
import android.media.MediaCodec;
import android.media.MediaExtractor;
import android.media.MediaFormat;

import java.io.File;
import java.io.FileOutputStream;
import java.nio.ByteBuffer;
import java.nio.ByteOrder;

/** Convert any media file's audio track to MP3: MediaCodec decodes to PCM, jump3r encodes. */
final class Mp3Tool {

    static void convertAsync(final MainActivity act, final File in) {
        final AlertDialog busy = Ui.busy(act, S.l("Converting...", "بحوّل..."));
        new Thread(new Runnable() {
            @Override public void run() {
                File out = null; String err = null;
                try {
                    String base = in.getName().replaceFirst("\\.[^.]+$", "");
                    out = S.unique(outDir(), base + ".mp3");
                    encode(in.getAbsolutePath(), out.getAbsolutePath());
                } catch (Throwable e) {
                    err = e.getClass().getSimpleName() + ": " + e.getMessage();
                    if (out != null) out.delete();
                    out = null;
                }
                final File fOut = out; final String fErr = err;
                act.runOnUiThread(new Runnable() {
                    @Override public void run() {
                        busy.dismiss();
                        if (fOut != null) {
                            Ui.alert(act, S.t("Tools"), S.l("Saved in the Tools folder in My Files:\n", "اتحفظ في فولدر Tools في ملفاتي:\n") + fOut.getName());
                            act.refreshFiles();
                        } else {
                            Ui.alert(act, S.t("Tools"), fErr != null ? fErr : S.l("Could not convert this file", "معرفتش أحوّل الملف ده"));
                        }
                    }
                });
            }
        }).start();
    }

    private static File outDir() {
        File d = new File(S.docs(), "Tools");
        d.mkdirs();
        return d;
    }

    /** Decode the first audio track to 16-bit PCM and encode it as MP3 (CBR 192k, or 96k below 32kHz). */
    private static void encode(String inPath, String outPath) throws Exception {
        int track = -1; MediaFormat fmt = null;
        String dump = "";
        MediaExtractor ex = new MediaExtractor();
        ex.setDataSource(inPath);
        StringBuilder seen = new StringBuilder();
        for (int i = 0; i < ex.getTrackCount(); i++) {
            MediaFormat f = ex.getTrackFormat(i);
            String m = f.getString(MediaFormat.KEY_MIME);
            if (seen.length() > 0) seen.append(", ");
            seen.append(m);
            if (m != null && m.startsWith("audio/")) { track = i; fmt = f; break; }
        }
        if (track < 0) {
            // Retry through a seekable file descriptor: some containers sniff better this way.
            ex.release();
            seen.setLength(0);
            ex = new MediaExtractor();
            java.io.FileInputStream fis = new java.io.FileInputStream(inPath);
            ex.setDataSource(fis.getFD());
            for (int i = 0; i < ex.getTrackCount(); i++) {
                MediaFormat f = ex.getTrackFormat(i);
                String m = f.getString(MediaFormat.KEY_MIME);
                if (seen.length() > 0) seen.append(", ");
                seen.append(m);
                if (m != null && m.startsWith("audio/")) { track = i; fmt = f; break; }
            }
        }
        if (track < 0) {
            int count = ex.getTrackCount();
            ex.release();
            File inF = new File(inPath);
            String name = inF.getName();
            String ext = name.contains(".") ? name.substring(name.lastIndexOf('.') + 1) : "?";
            String finfo = "size=" + inF.length() + " read=" + inF.canRead();
            String meta = "";
            try {
                android.media.MediaMetadataRetriever r = new android.media.MediaMetadataRetriever();
                r.setDataSource(inPath);
                String ha = r.extractMetadata(android.media.MediaMetadataRetriever.METADATA_KEY_HAS_AUDIO);
                String hv = r.extractMetadata(android.media.MediaMetadataRetriever.METADATA_KEY_HAS_VIDEO);
                String du = r.extractMetadata(android.media.MediaMetadataRetriever.METADATA_KEY_DURATION);
                r.release();
                meta = ", retriever audio=" + ha + " video=" + hv + " dur=" + du;
            } catch (Throwable t) { meta = ", retriever failed: " + t; }
            throw new Exception(S.l("This file has no audio", "الملف ده مفيهوش صوت")
                    + " [" + ext + ", " + finfo + ", " + count + " tracks: " + seen + meta + "]");
        }
                ex.selectTrack(track);
        MediaCodec dec = MediaCodec.createDecoderByType(fmt.getString(MediaFormat.KEY_MIME));
        dec.configure(fmt, null, null, 0);
        dec.start();

        Mp3Enc enc = null;
        FileOutputStream fos = new FileOutputStream(outPath);
        byte[] mp3 = new byte[16384];
        short[] pcm = new short[16384];
        MediaCodec.BufferInfo info = new MediaCodec.BufferInfo();
        boolean inDone = false, outDone = false;
        try {
            while (!outDone) {
                if (!inDone) {
                    int ib = dec.dequeueInputBuffer(10000);
                    if (ib >= 0) {
                        ByteBuffer buf = dec.getInputBuffer(ib);
                        int n = ex.readSampleData(buf, 0);
                        if (n < 0) {
                            dec.queueInputBuffer(ib, 0, 0, 0, MediaCodec.BUFFER_FLAG_END_OF_STREAM);
                            inDone = true;
                        } else {
                            dec.queueInputBuffer(ib, 0, n, ex.getSampleTime(), 0);
                            ex.advance();
                        }
                    }
                }
                int ob = dec.dequeueOutputBuffer(info, 10000);
                if (ob == MediaCodec.INFO_OUTPUT_FORMAT_CHANGED) {
                    MediaFormat of = dec.getOutputFormat();
                    int sr = of.containsKey(MediaFormat.KEY_SAMPLE_RATE) ? of.getInteger(MediaFormat.KEY_SAMPLE_RATE) : 44100;
                    int ch = of.containsKey(MediaFormat.KEY_CHANNEL_COUNT) ? of.getInteger(MediaFormat.KEY_CHANNEL_COUNT) : 2;
                    ch = Math.max(1, Math.min(2, ch));
                    enc = new Mp3Enc(ch, sr, sr >= 32000 ? 192 : 96, 4);
                } else if (ob >= 0) {
                    if (info.size > 0 && enc != null) {
                        ByteBuffer buf = dec.getOutputBuffer(ob);
                        buf.order(ByteOrder.LITTLE_ENDIAN);
                        buf.position(info.offset); buf.limit(info.offset + info.size);
                        int shorts = info.size / 2;
                        if (shorts > pcm.length) pcm = new short[shorts];
                        buf.asShortBuffer().get(pcm, 0, shorts);
                        MediaFormat of = dec.getOutputFormat();
                        int ch = of.containsKey(MediaFormat.KEY_CHANNEL_COUNT) ? Math.max(1, Math.min(2, of.getInteger(MediaFormat.KEY_CHANNEL_COUNT))) : 2;
                        int frames = shorts / ch;
                        int n = enc.encode(pcm, frames, mp3);
                        if (n > 0) fos.write(mp3, 0, n);
                    }
                    dec.releaseOutputBuffer(ob, false);
                    if ((info.flags & MediaCodec.BUFFER_FLAG_END_OF_STREAM) != 0) outDone = true;
                }
            }
            if (enc != null) {
                int n = enc.flush(mp3);
                if (n > 0) fos.write(mp3, 0, n);
            }
        } finally {
            fos.close();
            dec.stop(); dec.release();
            ex.release();
        }
        if (enc == null) throw new Exception(S.l("Could not read this file", "مقدرتش أقرأ الملف ده"));
    }
}
