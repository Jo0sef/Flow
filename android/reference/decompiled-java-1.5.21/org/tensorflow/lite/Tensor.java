package org.tensorflow.lite;
/* loaded from: classes.dex */
public interface Tensor {
    java.nio.ByteBuffer asReadOnlyBuffer();

    org.tensorflow.lite.DataType dataType();

    int index();

    java.lang.String name();

    int numBytes();

    int numDimensions();

    int numElements();

    org.tensorflow.lite.Tensor.QuantizationParams quantizationParams();

    int[] shape();

    int[] shapeSignature();

    /* loaded from: classes.dex */
    public static class QuantizationParams {
        private final float scale;
        private final int zeroPoint;

        public QuantizationParams(final float scale, final int zeroPoint) {
            this.scale = scale;
            this.zeroPoint = zeroPoint;
        }

        public float getScale() {
            return this.scale;
        }

        public int getZeroPoint() {
            return this.zeroPoint;
        }
    }
}
