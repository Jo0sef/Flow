package com.jo0sef.flow;

import android.content.Context;
import android.media.MediaPlayer;
import android.media.PlaybackParams;
import android.net.Uri;
import android.os.Handler;
import android.os.Looper;
import android.view.Surface;

import androidx.media3.common.C;
import androidx.media3.common.MediaItem;
import androidx.media3.common.PlaybackException;
import androidx.media3.common.PlaybackParameters;
import androidx.media3.common.VideoSize;
import androidx.media3.exoplayer.ExoPlayer;

import java.io.File;

/**
 * A MediaPlayer that plays through Media3 ExoPlayer. Player.smali keeps calling the MediaPlayer methods it always
 * called; they land here. The reason: MediaPlayer.setPlaybackParams (speed) is ignored on many devices, ExoPlayer's speed is not.
 */
public class ExoMP extends MediaPlayer {
    private static final Handler MAIN = new Handler(Looper.getMainLooper());
    private ExoPlayer exo;
    private volatile int cachePos = 0;
    private volatile int cacheDur = 0;
    private volatile boolean cachePlaying = false;
    private volatile boolean released = false;
    private volatile float speed = 1.0f;
    private boolean preparedFired = false;
    private OnPreparedListener onPrepared;
    private OnCompletionListener onCompletion;
    private OnErrorListener onError;
    private OnVideoSizeChangedListener onSize;
    private final Context ctx;

    public ExoMP() {
        super();
        this.ctx = S.ctx;
        onMain(new Runnable() {
            public void run() {
                try {
                    exo = new ExoPlayer.Builder(ctx).setLooper(Looper.getMainLooper()).build();
                    exo.addListener(new androidx.media3.common.Player.Listener() {
                        @Override
                        public void onPlaybackStateChanged(int state) {
                            if (released) return;
                            if (state == androidx.media3.common.Player.STATE_READY && !preparedFired) {
                                preparedFired = true;
                                if (onPrepared != null) onPrepared.onPrepared(ExoMP.this);
                            } else if (state == androidx.media3.common.Player.STATE_ENDED) {
                                if (onCompletion != null) onCompletion.onCompletion(ExoMP.this);
                            }
                            snap();
                        }

                        @Override
                        public void onIsPlayingChanged(boolean playing) {
                            snap();
                        }

                        @Override
                        public void onVideoSizeChanged(VideoSize v) {
                            if (released || onSize == null) return;
                            onSize.onVideoSizeChanged(ExoMP.this, v.width, v.height);
                        }

                        @Override
                        public void onPlayerError(PlaybackException e) {
                            if (released || onError == null) return;
                            onError.onError(ExoMP.this, MediaPlayer.MEDIA_ERROR_UNKNOWN, e.errorCode);
                        }
                    });
                    tick();
                } catch (Throwable t) {
                    exo = null;
                }
            }
        });
    }

    private void onMain(Runnable r) {
        if (Looper.myLooper() == Looper.getMainLooper()) r.run();
        else MAIN.post(r);
    }

    private void snap() {
        try {
            ExoPlayer e = exo;
            if (e == null || released) return;
            cachePos = (int) Math.max(0, Math.min(Integer.MAX_VALUE, e.getCurrentPosition()));
            long d = e.getDuration();
            cacheDur = d == C.TIME_UNSET ? 0 : (int) Math.min(Integer.MAX_VALUE, d);
            int st = e.getPlaybackState();
            cachePlaying = e.getPlayWhenReady() && st != androidx.media3.common.Player.STATE_ENDED && st != androidx.media3.common.Player.STATE_IDLE;
        } catch (Throwable t) { }
    }

    private void tick() {
        if (released) return;
        snap();
        MAIN.postDelayed(new Runnable() {
            public void run() { tick(); }
        }, 250);
    }

    private boolean isMain() {
        return Looper.myLooper() == Looper.getMainLooper();
    }

    @Override public void setDataSource(final String path) {
        onMain(new Runnable() { public void run() {
            try { if (exo != null) exo.setMediaItem(MediaItem.fromUri(Uri.fromFile(new File(path)))); } catch (Throwable t) { }
        }});
    }

    @Override public void prepareAsync() {
        onMain(new Runnable() { public void run() {
            try { if (exo != null) exo.prepare(); else if (onError != null) onError.onError(ExoMP.this, MediaPlayer.MEDIA_ERROR_UNKNOWN, 0); } catch (Throwable t) { }
        }});
    }

    @Override public void start() {
        onMain(new Runnable() { public void run() {
            try { if (exo != null) { exo.setPlayWhenReady(true); snap(); } } catch (Throwable t) { }
        }});
        cachePlaying = true;
    }

    @Override public void pause() {
        onMain(new Runnable() { public void run() {
            try { if (exo != null) { exo.setPlayWhenReady(false); snap(); } } catch (Throwable t) { }
        }});
        cachePlaying = false;
    }

    @Override public void stop() {
        onMain(new Runnable() { public void run() {
            try { if (exo != null) exo.stop(); } catch (Throwable t) { }
        }});
        cachePlaying = false;
    }

    @Override public void release() {
        released = true;
        onMain(new Runnable() { public void run() {
            try { if (exo != null) { exo.clearVideoSurface(); exo.release(); } } catch (Throwable t) { }
            exo = null;
        }});
        try { super.release(); } catch (Throwable t) { }
    }

    @Override public boolean isPlaying() {
        if (released) return false;
        if (isMain()) snap();
        return cachePlaying;
    }

    @Override public int getCurrentPosition() {
        if (isMain()) snap();
        return cachePos;
    }

    @Override public int getDuration() {
        if (isMain()) snap();
        return cacheDur;
    }

    @Override public void seekTo(final int ms) {
        cachePos = ms;
        onMain(new Runnable() { public void run() {
            try { if (exo != null) { exo.seekTo(ms); snap(); } } catch (Throwable t) { }
        }});
    }

    @Override public void setPlaybackParams(PlaybackParams p) {
        final float sp = p.getSpeed();
        speed = sp;
        onMain(new Runnable() { public void run() {
            try { if (exo != null) exo.setPlaybackParameters(new PlaybackParameters(sp, 1.0f)); } catch (Throwable t) { }
        }});
    }

    @Override public PlaybackParams getPlaybackParams() {
        PlaybackParams p = new PlaybackParams();
        p.setSpeed(speed);
        return p;
    }

    @Override public void setSurface(final Surface s) {
        onMain(new Runnable() { public void run() {
            try {
                if (exo == null) return;
                if (s == null) exo.clearVideoSurface(); else exo.setVideoSurface(s);
            } catch (Throwable t) { }
        }});
    }

    @Override public void setAudioAttributes(final android.media.AudioAttributes a) {
        onMain(new Runnable() { public void run() {
            try {
                if (exo == null) return;
                exo.setAudioAttributes(new androidx.media3.common.AudioAttributes.Builder()
                        .setUsage(a.getUsage()).setContentType(a.getContentType()).build(), false);
            } catch (Throwable t) { }
        }});
    }

    @Override public void setWakeMode(Context c, int mode) {
        onMain(new Runnable() { public void run() {
            try { if (exo != null) exo.setWakeMode(C.WAKE_MODE_LOCAL); } catch (Throwable t) { }
        }});
    }

    @Override public void setOnPreparedListener(OnPreparedListener l) { onPrepared = l; }
    @Override public void setOnCompletionListener(OnCompletionListener l) { onCompletion = l; }
    @Override public void setOnErrorListener(OnErrorListener l) { onError = l; }
    @Override public void setOnVideoSizeChangedListener(OnVideoSizeChangedListener l) { onSize = l; }
}
