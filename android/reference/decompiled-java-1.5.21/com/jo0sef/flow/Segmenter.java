package com.jo0sef.flow;
/* loaded from: classes.dex */
final class Segmenter {
    static final int N = 257;
    static final int PERSON = 15;

    Segmenter() {
    }

    /* JADX INFO: Access modifiers changed from: package-private */
    public static int cutPerson(android.content.Context context, java.io.File file, java.io.File file2) {
        int i;
        int i2;
        org.tensorflow.lite.Interpreter interpreter = null;
        try {
            java.io.InputStream open = context.getAssets().open("deeplab.tflite");
            java.io.ByteArrayOutputStream byteArrayOutputStream = new java.io.ByteArrayOutputStream();
            byte[] bArr = new byte[65536];
            while (true) {
                int read = open.read(bArr);
                i = 0;
                if (read <= 0) {
                    break;
                }
                byteArrayOutputStream.write(bArr, 0, read);
            }
            byte[] byteArray = byteArrayOutputStream.toByteArray();
            if (open != null) {
                open.close();
            }
            java.nio.ByteBuffer order = java.nio.ByteBuffer.allocateDirect(byteArray.length).order(java.nio.ByteOrder.nativeOrder());
            order.put(byteArray);
            order.rewind();
            org.tensorflow.lite.Interpreter.Options options = new org.tensorflow.lite.Interpreter.Options();
            options.setNumThreads(2);
            org.tensorflow.lite.Interpreter interpreter2 = new org.tensorflow.lite.Interpreter(order, options);
            try {
                android.graphics.Bitmap decodeFile = com.jo0sef.flow.Thumbs.decodeFile(file, 1600);
                if (decodeFile == null) {
                    try {
                        interpreter2.close();
                    } catch (java.lang.Throwable unused) {
                    }
                    return -1;
                }
                int i3 = 1;
                android.graphics.Bitmap copy = decodeFile.copy(android.graphics.Bitmap.Config.ARGB_8888, true);
                int width = copy.getWidth();
                int height = copy.getHeight();
                int[] iArr = new int[66049];
                android.graphics.Bitmap.createScaledBitmap(copy, N, N, true).getPixels(iArr, 0, N, 0, 0, N, N);
                java.nio.ByteBuffer order2 = java.nio.ByteBuffer.allocateDirect(792588).order(java.nio.ByteOrder.nativeOrder());
                for (int i4 = 0; i4 < 66049; i4++) {
                    int i5 = iArr[i4];
                    order2.putFloat((((i5 >> 16) & 255) / 127.5f) - 1.0f);
                    order2.putFloat((((i5 >> 8) & 255) / 127.5f) - 1.0f);
                    order2.putFloat(((i5 & 255) / 127.5f) - 1.0f);
                }
                order2.rewind();
                int i6 = 21;
                float[][][][] fArr = (float[][][][]) java.lang.reflect.Array.newInstance(java.lang.Float.TYPE, 1, N, N, 21);
                interpreter2.run(order2, fArr);
                float[] fArr2 = new float[66049];
                int i7 = 0;
                int i8 = 0;
                float f = 0.0f;
                while (i7 < N) {
                    int i9 = 0;
                    while (i9 < N) {
                        float[] fArr3 = fArr[0][i7][i9];
                        float f2 = fArr3[0];
                        while (i3 < i6) {
                            float f3 = fArr3[i3];
                            if (f3 > f2) {
                                f2 = f3;
                            }
                            i3++;
                        }
                        int i10 = 0;
                        float f4 = 0.0f;
                        float f5 = 0.0f;
                        while (i10 < i6) {
                            float exp = (float) java.lang.Math.exp(fArr3[i10] - f2);
                            f5 += exp;
                            if (i10 == PERSON) {
                                f4 = exp;
                            }
                            i10++;
                            i6 = 21;
                        }
                        float f6 = f4 / f5;
                        fArr2[(i7 * N) + i9] = f6;
                        if (f6 > f) {
                            f = f6;
                        }
                        if (f6 > 0.5f) {
                            i8++;
                        }
                        i9++;
                        i3 = 1;
                        i6 = 21;
                    }
                    i7++;
                    i3 = 1;
                    i6 = 21;
                }
                if (i8 < 264.196f) {
                    try {
                        interpreter2.close();
                    } catch (java.lang.Throwable unused2) {
                    }
                    return 0;
                }
                int[] iArr2 = new int[width * height];
                copy.getPixels(iArr2, 0, width, 0, 0, width, height);
                int i11 = 0;
                while (i11 < height) {
                    float f7 = 257.0f;
                    float f8 = (((i11 + 0.5f) * 257.0f) / height) - 0.5f;
                    int i12 = 256;
                    int max = java.lang.Math.max(i, java.lang.Math.min(256, (int) java.lang.Math.floor(f8)));
                    int min = java.lang.Math.min(256, max + 1);
                    float max2 = java.lang.Math.max(0.0f, java.lang.Math.min(1.0f, f8 - max));
                    int i13 = i;
                    while (i13 < width) {
                        float f9 = (((i13 + 0.5f) * f7) / width) - 0.5f;
                        int i14 = i11;
                        int max3 = java.lang.Math.max(0, java.lang.Math.min(i12, (int) java.lang.Math.floor(f9)));
                        int min2 = java.lang.Math.min(i12, max3 + 1);
                        float max4 = java.lang.Math.max(0.0f, java.lang.Math.min(1.0f, f9 - max3));
                        int i15 = max * N;
                        float f10 = 1.0f - max4;
                        int i16 = min * N;
                        float max5 = java.lang.Math.max(0.0f, java.lang.Math.min(1.0f, (((((fArr2[i15 + max3] * f10) + (fArr2[i15 + min2] * max4)) * (1.0f - max2)) + (((fArr2[max3 + i16] * f10) + (fArr2[i16 + min2] * max4)) * max2)) - 0.35f) / 0.3f));
                        float f11 = max5 * max5 * (3.0f - (max5 * 2.0f));
                        int i17 = (i14 * width) + i13;
                        iArr2[i17] = (((int) ((((i2 >>> 24) / 255.0f) * f11) * 255.0f)) << 24) | (16777215 & iArr2[i17]);
                        i13++;
                        i11 = i14;
                        f7 = 257.0f;
                        i12 = 256;
                    }
                    i11++;
                    i = 0;
                }
                copy.setPixels(iArr2, 0, width, 0, 0, width, height);
                java.io.FileOutputStream fileOutputStream = new java.io.FileOutputStream(file2);
                int i18 = copy.compress(android.graphics.Bitmap.CompressFormat.PNG, 100, fileOutputStream) ? 1 : -1;
                fileOutputStream.close();
                try {
                    interpreter2.close();
                } catch (java.lang.Throwable unused3) {
                }
                return i18;
            } catch (java.lang.Throwable unused4) {
                interpreter = interpreter2;
                if (interpreter != null) {
                    try {
                        interpreter.close();
                        return -1;
                    } catch (java.lang.Throwable unused5) {
                        return -1;
                    }
                }
                return -1;
            }
        } catch (java.lang.Throwable unused6) {
        }
    }
}
