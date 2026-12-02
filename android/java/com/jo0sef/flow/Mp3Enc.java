package com.jo0sef.flow;

import ru.wowa.jump3r.mp3.BitStream;
import ru.wowa.jump3r.mp3.GainAnalysis;
import ru.wowa.jump3r.mp3.ID3Tag;
import ru.wowa.jump3r.mp3.Lame;
import ru.wowa.jump3r.mp3.LameGlobalFlags;
import ru.wowa.jump3r.mp3.Presets;
import ru.wowa.jump3r.mp3.Quantize;
import ru.wowa.jump3r.mp3.QuantizePVT;
import ru.wowa.jump3r.mp3.Reservoir;
import ru.wowa.jump3r.mp3.Takehiro;
import ru.wowa.jump3r.mp3.VBRTag;
import ru.wowa.jump3r.mp3.Version;
import ru.wowa.jump3r.mpg.Common;
import ru.wowa.jump3r.mpg.Interface;
import ru.wowa.jump3r.mpg.MPGLib;

/** Minimal CBR MP3 encoder wrapper around the vendored jump3r (Java port of LAME). */
final class Mp3Enc {
    private final Lame lame;
    private final LameGlobalFlags gfp;
    private final int channels;

    Mp3Enc(int channels, int sampleRate, int bitrate, int quality) {
        Version ver = new Version();
        GainAnalysis ga = new GainAnalysis();
        VBRTag vbr = new VBRTag();
        Takehiro tak = new Takehiro();
        Common common = new Common();
        Interface intf = new Interface(common);
        MPGLib mpg = new MPGLib(intf, common);
        BitStream bs = new BitStream(ga, mpg, ver, vbr);
        ID3Tag id3 = new ID3Tag(bs, ver);
        Presets presets = new Presets();
        QuantizePVT qupvt = new QuantizePVT(tak);
        Reservoir rv = new Reservoir(bs);
        Quantize qu = new Quantize(bs, rv, qupvt, tak);
        lame = new Lame(ga, bs, presets, qupvt, qu, vbr, ver, id3, mpg);
        id3.setModules(bs, ver);
        tak.setModules(qupvt);
        vbr.setModules(lame, bs, ver);

        gfp = Lame.lame_init();
        this.channels = channels;
        gfp.num_channels = channels;
        gfp.in_samplerate = sampleRate;
        gfp.brate = bitrate;
        gfp.quality = quality;
        gfp.findReplayGain = false;
        gfp.write_id3tag_automatic = false;
        ID3Tag.id3tag_init(gfp);
        if (lame.lame_init_params(gfp) < 0) throw new IllegalArgumentException("lame init failed");
    }

    /** pcm = interleaved s16; frames = samples per channel; returns mp3 bytes written into out. */
    int encode(short[] pcm, int frames, byte[] out) {
        int[] l = new int[frames];
        int[] r = channels == 2 ? new int[frames] : l;
        if (channels == 2) {
            for (int i = 0, j = 0; i < frames; i++) { l[i] = pcm[j++] << 16; r[i] = pcm[j++] << 16; }
        } else {
            for (int i = 0; i < frames; i++) l[i] = pcm[i] << 16;
        }
        int n = lame.lame_encode_buffer_int(gfp, l, r, frames, out, 0, out.length);
        if (n < 0) throw new RuntimeException("mp3 encode failed");
        return n;
    }

    int flush(byte[] out) {
        int n = lame.lame_encode_flush(gfp, out, 0, out.length);
        return Math.max(n, 0);
    }
}
