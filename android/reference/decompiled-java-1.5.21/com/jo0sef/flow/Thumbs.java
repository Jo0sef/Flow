package com.jo0sef.flow;
/* loaded from: classes.dex */
final class Thumbs {
    static final android.util.LruCache<java.lang.String, android.graphics.Bitmap> cache = new android.util.LruCache<java.lang.String, android.graphics.Bitmap>(62914560) { // from class: com.jo0sef.flow.Thumbs.1
        /* JADX INFO: Access modifiers changed from: protected */
        @Override // android.util.LruCache
        public int sizeOf(java.lang.String str, android.graphics.Bitmap bitmap) {
            return bitmap.getByteCount();
        }
    };
    static final java.util.concurrent.ExecutorService pool = java.util.concurrent.Executors.newFixedThreadPool(2);
    static final android.os.Handler main = new android.os.Handler(android.os.Looper.getMainLooper());
    static final android.graphics.Bitmap NONE = android.graphics.Bitmap.createBitmap(1, 1, android.graphics.Bitmap.Config.ALPHA_8);

    static byte[] readHead(java.io.File file) {
        return null;
    }

    Thumbs() {
    }

    static java.lang.String key(java.io.File file) {
        java.io.File sidecar = com.jo0sef.flow.Covers.sidecar(file.getAbsolutePath());
        java.lang.StringBuilder sb = new java.lang.StringBuilder();
        sb.append(file.getAbsolutePath());
        sb.append("|");
        sb.append(file.lastModified());
        sb.append("|");
        sb.append(sidecar.exists() ? sidecar.lastModified() : 0L);
        return sb.toString();
    }

    /* JADX INFO: Access modifiers changed from: package-private */
    public static void clear() {
        cache.evictAll();
    }

    /* JADX INFO: Access modifiers changed from: package-private */
    public static void into(final android.widget.ImageView imageView, final java.io.File file, final int i) {
        imageView.setTag(file.getAbsolutePath());
        final java.lang.String key = key(file);
        android.graphics.Bitmap bitmap = cache.get(key);
        if (bitmap != null) {
            if (bitmap != NONE) {
                imageView.setImageBitmap(bitmap);
                return;
            } else {
                imageView.setImageDrawable(null);
                return;
            }
        }
        final java.lang.String absolutePath = file.getAbsolutePath();
        pool.execute(new java.lang.Runnable() { // from class: com.jo0sef.flow.Thumbs$$ExternalSyntheticLambda0
            @Override // java.lang.Runnable
            public final void run() {
                com.jo0sef.flow.Thumbs.lambda$into$1(i, file, absolutePath, key, imageView);
            }
        });
    }

    /* JADX INFO: Access modifiers changed from: package-private */
    /* JADX WARN: Removed duplicated region for block: B:28:0x0059  */
    /* JADX WARN: Removed duplicated region for block: B:29:0x005c  */
    /* JADX WARN: Removed duplicated region for block: B:32:0x0062  */
    /* JADX WARN: Removed duplicated region for block: B:36:? A[RETURN, SYNTHETIC] */
    /*
        Code decompiled incorrectly, please refer to instructions dump.
        To view partially-correct add '--show-bad-code' argument
    */
    public static /* synthetic */ void lambda$into$1(int r5, java.io.File r6, final java.lang.String r7, java.lang.String r8, final android.widget.ImageView r9) {
        /*
            r0 = 1
            r1 = 160(0xa0, float:2.24E-43)
            r2 = 0
            if (r5 != r0) goto L17
            byte[] r5 = readHead(r6)     // Catch: java.lang.Throwable -> L55
            android.graphics.Bitmap r2 = com.jo0sef.flow.Covers.decode(r5, r1)     // Catch: java.lang.Throwable -> L55
            if (r2 == 0) goto L11
            goto L55
        L11:
            android.graphics.Bitmap r5 = decodeFile(r6, r1)     // Catch: java.lang.Throwable -> L55
        L15:
            r2 = r5
            goto L55
        L17:
            r6 = 200(0xc8, float:2.8E-43)
            r0 = 2
            if (r5 != r0) goto L4e
            java.io.File r5 = com.jo0sef.flow.Covers.sidecar(r7)     // Catch: java.lang.Throwable -> L55
            boolean r3 = r5.exists()     // Catch: java.lang.Throwable -> L55
            if (r3 == 0) goto L2e
            byte[] r5 = readFile(r5)     // Catch: java.lang.Throwable -> L55
            android.graphics.Bitmap r2 = com.jo0sef.flow.Covers.decode(r5, r1)     // Catch: java.lang.Throwable -> L55
        L2e:
            if (r2 != 0) goto L55
            android.media.MediaMetadataRetriever r5 = new android.media.MediaMetadataRetriever     // Catch: java.lang.Throwable -> L55
            r5.<init>()     // Catch: java.lang.Throwable -> L55
            r5.setDataSource(r7)     // Catch: java.lang.Throwable -> L49
            r3 = 1000000(0xf4240, double:4.940656E-318)
            android.graphics.Bitmap r2 = r5.getFrameAtTime(r3, r0)     // Catch: java.lang.Throwable -> L49
            r5.release()     // Catch: java.lang.Throwable -> L55
            if (r2 == 0) goto L55
            android.graphics.Bitmap r5 = scale(r2, r6)     // Catch: java.lang.Throwable -> L55
            goto L15
        L49:
            r6 = move-exception
            r5.release()     // Catch: java.lang.Throwable -> L55
            throw r6     // Catch: java.lang.Throwable -> L55
        L4e:
            r0 = 3
            if (r5 != r0) goto L55
            android.graphics.Bitmap r2 = com.jo0sef.flow.Covers.load(r7, r6)     // Catch: java.lang.Throwable -> L55
        L55:
            android.util.LruCache<java.lang.String, android.graphics.Bitmap> r5 = com.jo0sef.flow.Thumbs.cache
            if (r2 != 0) goto L5c
            android.graphics.Bitmap r6 = com.jo0sef.flow.Thumbs.NONE
            goto L5d
        L5c:
            r6 = r2
        L5d:
            r5.put(r8, r6)
            if (r2 == 0) goto L6c
            android.os.Handler r5 = com.jo0sef.flow.Thumbs.main
            com.jo0sef.flow.Thumbs$$ExternalSyntheticLambda1 r6 = new com.jo0sef.flow.Thumbs$$ExternalSyntheticLambda1
            r6.<init>()
            r5.post(r6)
        L6c:
            return
        */
        throw new UnsupportedOperationException("Method not decompiled: com.jo0sef.flow.Thumbs.lambda$into$1(int, java.io.File, java.lang.String, java.lang.String, android.widget.ImageView):void");
    }

    /* JADX INFO: Access modifiers changed from: package-private */
    public static /* synthetic */ void lambda$into$0(java.lang.String str, android.widget.ImageView imageView, android.graphics.Bitmap bitmap) {
        if (str.equals(imageView.getTag())) {
            imageView.setImageBitmap(bitmap);
        }
    }

    static android.graphics.Bitmap scale(android.graphics.Bitmap bitmap, int i) {
        int width = bitmap.getWidth();
        int height = bitmap.getHeight();
        int max = java.lang.Math.max(width, height);
        return max <= i ? bitmap : android.graphics.Bitmap.createScaledBitmap(bitmap, (width * i) / max, (height * i) / max, true);
    }

    /* JADX INFO: Access modifiers changed from: package-private */
    public static android.graphics.Bitmap decodeFile(java.io.File file, int i) {
        android.graphics.BitmapFactory.Options options = new android.graphics.BitmapFactory.Options();
        int i2 = 1;
        options.inJustDecodeBounds = true;
        android.graphics.BitmapFactory.decodeFile(file.getAbsolutePath(), options);
        while (true) {
            int i3 = i2 * 2;
            if (options.outWidth / i3 < i || options.outHeight / i3 < i) {
                break;
            }
            i2 = i3;
        }
        android.graphics.BitmapFactory.Options options2 = new android.graphics.BitmapFactory.Options();
        options2.inSampleSize = i2;
        return android.graphics.BitmapFactory.decodeFile(file.getAbsolutePath(), options2);
    }

    static byte[] readFile(java.io.File file) {
        try {
            java.io.FileInputStream fileInputStream = new java.io.FileInputStream(file);
            int length = (int) file.length();
            byte[] bArr = new byte[length];
            int i = 0;
            while (i < length) {
                int read = fileInputStream.read(bArr, i, length - i);
                if (read < 0) {
                    break;
                }
                i += read;
            }
            fileInputStream.close();
            return bArr;
        } catch (java.lang.Exception unused) {
            return null;
        }
    }
}
