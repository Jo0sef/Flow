package org.tensorflow.lite;
/* loaded from: classes.dex */
final class TensorImpl implements org.tensorflow.lite.Tensor {
    private final org.tensorflow.lite.DataType dtype;
    private long nativeHandle;
    private final org.tensorflow.lite.Tensor.QuantizationParams quantizationParamsCopy;
    private int[] shapeCopy;
    private final int[] shapeSignatureCopy;

    private static native java.nio.ByteBuffer buffer(long handle);

    private static native long create(long interpreterHandle, int tensorIndex, int subgraphIndex);

    private static native long createSignatureInputTensor(long signatureRunnerHandle, java.lang.String inputName);

    private static native long createSignatureOutputTensor(long signatureRunnerHandle, java.lang.String outputName);

    private static native void delete(long handle);

    private static native int dtype(long handle);

    private static native boolean hasDelegateBufferHandle(long handle);

    private static native int index(long handle);

    private static native java.lang.String name(long handle);

    private static native int numBytes(long handle);

    private static native float quantizationScale(long handle);

    private static native int quantizationZeroPoint(long handle);

    private static native void readMultiDimensionalArray(long handle, java.lang.Object dst);

    private static native int[] shape(long handle);

    private static native int[] shapeSignature(long handle);

    private static native void writeDirectBuffer(long handle, java.nio.Buffer src);

    private static native void writeMultiDimensionalArray(long handle, java.lang.Object src);

    private static native void writeScalar(long handle, java.lang.Object src);

    /* JADX INFO: Access modifiers changed from: package-private */
    public static org.tensorflow.lite.TensorImpl fromIndex(long nativeInterpreterHandle, int tensorIndex) {
        return new org.tensorflow.lite.TensorImpl(create(nativeInterpreterHandle, tensorIndex, 0));
    }

    /* JADX INFO: Access modifiers changed from: package-private */
    public static org.tensorflow.lite.TensorImpl fromSignatureInput(long signatureRunnerHandle, java.lang.String inputName) {
        return new org.tensorflow.lite.TensorImpl(createSignatureInputTensor(signatureRunnerHandle, inputName));
    }

    /* JADX INFO: Access modifiers changed from: package-private */
    public static org.tensorflow.lite.TensorImpl fromSignatureOutput(long signatureRunnerHandle, java.lang.String outputName) {
        return new org.tensorflow.lite.TensorImpl(createSignatureOutputTensor(signatureRunnerHandle, outputName));
    }

    /* JADX INFO: Access modifiers changed from: package-private */
    public void close() {
        delete(this.nativeHandle);
        this.nativeHandle = 0L;
    }

    @Override // org.tensorflow.lite.Tensor
    public org.tensorflow.lite.DataType dataType() {
        return this.dtype;
    }

    @Override // org.tensorflow.lite.Tensor
    public int numDimensions() {
        return this.shapeCopy.length;
    }

    @Override // org.tensorflow.lite.Tensor
    public int numBytes() {
        return numBytes(this.nativeHandle);
    }

    @Override // org.tensorflow.lite.Tensor
    public int numElements() {
        return computeNumElements(this.shapeCopy);
    }

    @Override // org.tensorflow.lite.Tensor
    public int[] shape() {
        return this.shapeCopy;
    }

    @Override // org.tensorflow.lite.Tensor
    public int[] shapeSignature() {
        return this.shapeSignatureCopy;
    }

    @Override // org.tensorflow.lite.Tensor
    public int index() {
        return index(this.nativeHandle);
    }

    @Override // org.tensorflow.lite.Tensor
    public java.lang.String name() {
        return name(this.nativeHandle);
    }

    @Override // org.tensorflow.lite.Tensor
    public org.tensorflow.lite.Tensor.QuantizationParams quantizationParams() {
        return this.quantizationParamsCopy;
    }

    @Override // org.tensorflow.lite.Tensor
    public java.nio.ByteBuffer asReadOnlyBuffer() {
        return buffer().asReadOnlyBuffer().order(java.nio.ByteOrder.nativeOrder());
    }

    /* JADX INFO: Access modifiers changed from: package-private */
    public void setTo(java.lang.Object src) {
        if (src == null) {
            if (!hasDelegateBufferHandle(this.nativeHandle)) {
                throw new java.lang.IllegalArgumentException("Null inputs are allowed only if the Tensor is bound to a buffer handle.");
            }
            return;
        }
        throwIfTypeIsIncompatible(src);
        throwIfSrcShapeIsIncompatible(src);
        if (isBuffer(src)) {
            setTo((java.nio.Buffer) src);
        } else if (this.dtype == org.tensorflow.lite.DataType.STRING && this.shapeCopy.length == 0) {
            writeScalar(this.nativeHandle, src);
        } else if (src.getClass().isArray()) {
            writeMultiDimensionalArray(this.nativeHandle, src);
        } else {
            writeScalar(this.nativeHandle, src);
        }
    }

    private void setTo(java.nio.Buffer src) {
        if (src instanceof java.nio.ByteBuffer) {
            java.nio.ByteBuffer byteBuffer = (java.nio.ByteBuffer) src;
            if (byteBuffer.isDirect() && byteBuffer.order() == java.nio.ByteOrder.nativeOrder()) {
                writeDirectBuffer(this.nativeHandle, src);
            } else {
                buffer().put(byteBuffer);
            }
        } else if (src instanceof java.nio.LongBuffer) {
            java.nio.LongBuffer longBuffer = (java.nio.LongBuffer) src;
            if (longBuffer.isDirect() && longBuffer.order() == java.nio.ByteOrder.nativeOrder()) {
                writeDirectBuffer(this.nativeHandle, src);
            } else {
                buffer().asLongBuffer().put(longBuffer);
            }
        } else if (src instanceof java.nio.FloatBuffer) {
            java.nio.FloatBuffer floatBuffer = (java.nio.FloatBuffer) src;
            if (floatBuffer.isDirect() && floatBuffer.order() == java.nio.ByteOrder.nativeOrder()) {
                writeDirectBuffer(this.nativeHandle, src);
            } else {
                buffer().asFloatBuffer().put(floatBuffer);
            }
        } else if (src instanceof java.nio.IntBuffer) {
            java.nio.IntBuffer intBuffer = (java.nio.IntBuffer) src;
            if (intBuffer.isDirect() && intBuffer.order() == java.nio.ByteOrder.nativeOrder()) {
                writeDirectBuffer(this.nativeHandle, src);
            } else {
                buffer().asIntBuffer().put(intBuffer);
            }
        } else if (src instanceof java.nio.ShortBuffer) {
            java.nio.ShortBuffer shortBuffer = (java.nio.ShortBuffer) src;
            if (shortBuffer.isDirect() && shortBuffer.order() == java.nio.ByteOrder.nativeOrder()) {
                writeDirectBuffer(this.nativeHandle, src);
            } else {
                buffer().asShortBuffer().put(shortBuffer);
            }
        } else {
            throw new java.lang.IllegalArgumentException("Unexpected input buffer type: " + src);
        }
    }

    /* JADX INFO: Access modifiers changed from: package-private */
    public java.lang.Object copyTo(java.lang.Object dst) {
        if (dst == null) {
            if (hasDelegateBufferHandle(this.nativeHandle)) {
                return dst;
            }
            throw new java.lang.IllegalArgumentException("Null outputs are allowed only if the Tensor is bound to a buffer handle.");
        }
        throwIfTypeIsIncompatible(dst);
        throwIfDstShapeIsIncompatible(dst);
        if (isBuffer(dst)) {
            copyTo((java.nio.Buffer) dst);
        } else {
            readMultiDimensionalArray(this.nativeHandle, dst);
        }
        return dst;
    }

    private void copyTo(java.nio.Buffer dst) {
        if (dst instanceof java.nio.ByteBuffer) {
            ((java.nio.ByteBuffer) dst).put(buffer());
        } else if (dst instanceof java.nio.FloatBuffer) {
            ((java.nio.FloatBuffer) dst).put(buffer().asFloatBuffer());
        } else if (dst instanceof java.nio.LongBuffer) {
            ((java.nio.LongBuffer) dst).put(buffer().asLongBuffer());
        } else if (dst instanceof java.nio.IntBuffer) {
            ((java.nio.IntBuffer) dst).put(buffer().asIntBuffer());
        } else if (dst instanceof java.nio.ShortBuffer) {
            ((java.nio.ShortBuffer) dst).put(buffer().asShortBuffer());
        } else {
            throw new java.lang.IllegalArgumentException("Unexpected output buffer type: " + dst);
        }
    }

    /* JADX INFO: Access modifiers changed from: package-private */
    public int[] getInputShapeIfDifferent(java.lang.Object input) {
        if (input == null || isBuffer(input)) {
            return null;
        }
        throwIfTypeIsIncompatible(input);
        int[] computeShapeOf = computeShapeOf(input);
        if (java.util.Arrays.equals(this.shapeCopy, computeShapeOf)) {
            return null;
        }
        return computeShapeOf;
    }

    /* JADX INFO: Access modifiers changed from: package-private */
    public void refreshShape() {
        this.shapeCopy = shape(this.nativeHandle);
    }

    org.tensorflow.lite.DataType dataTypeOf(java.lang.Object o) {
        if (o != null) {
            java.lang.Class<?> cls = o.getClass();
            if (cls.isArray()) {
                while (cls.isArray()) {
                    cls = cls.getComponentType();
                }
                if (java.lang.Float.TYPE.equals(cls)) {
                    return org.tensorflow.lite.DataType.FLOAT32;
                }
                if (java.lang.Integer.TYPE.equals(cls)) {
                    return org.tensorflow.lite.DataType.INT32;
                }
                if (java.lang.Short.TYPE.equals(cls)) {
                    return org.tensorflow.lite.DataType.INT16;
                }
                if (java.lang.Byte.TYPE.equals(cls)) {
                    if (this.dtype == org.tensorflow.lite.DataType.STRING) {
                        return org.tensorflow.lite.DataType.STRING;
                    }
                    return org.tensorflow.lite.DataType.UINT8;
                } else if (java.lang.Long.TYPE.equals(cls)) {
                    return org.tensorflow.lite.DataType.INT64;
                } else {
                    if (java.lang.Boolean.TYPE.equals(cls)) {
                        return org.tensorflow.lite.DataType.BOOL;
                    }
                    if (java.lang.String.class.equals(cls)) {
                        return org.tensorflow.lite.DataType.STRING;
                    }
                }
            } else if (java.lang.Float.class.equals(cls) || (o instanceof java.nio.FloatBuffer)) {
                return org.tensorflow.lite.DataType.FLOAT32;
            } else {
                if (java.lang.Integer.class.equals(cls) || (o instanceof java.nio.IntBuffer)) {
                    return org.tensorflow.lite.DataType.INT32;
                }
                if (java.lang.Short.class.equals(cls) || (o instanceof java.nio.ShortBuffer)) {
                    return org.tensorflow.lite.DataType.INT16;
                }
                if (java.lang.Byte.class.equals(cls)) {
                    return org.tensorflow.lite.DataType.UINT8;
                }
                if (java.lang.Long.class.equals(cls) || (o instanceof java.nio.LongBuffer)) {
                    return org.tensorflow.lite.DataType.INT64;
                }
                if (java.lang.Boolean.class.equals(cls)) {
                    return org.tensorflow.lite.DataType.BOOL;
                }
                if (java.lang.String.class.equals(cls)) {
                    return org.tensorflow.lite.DataType.STRING;
                }
            }
        }
        throw new java.lang.IllegalArgumentException("DataType error: cannot resolve DataType of " + o.getClass().getName());
    }

    int[] computeShapeOf(java.lang.Object o) {
        int computeNumDimensions = computeNumDimensions(o);
        if (this.dtype == org.tensorflow.lite.DataType.STRING) {
            java.lang.Class<?> cls = o.getClass();
            if (cls.isArray()) {
                while (cls.isArray()) {
                    cls = cls.getComponentType();
                }
                if (java.lang.Byte.TYPE.equals(cls)) {
                    computeNumDimensions--;
                }
            }
        }
        int[] iArr = new int[computeNumDimensions];
        fillShape(o, 0, iArr);
        return iArr;
    }

    static int computeNumElements(int[] shape) {
        int i = 1;
        for (int i2 : shape) {
            i *= i2;
        }
        return i;
    }

    static int computeNumDimensions(java.lang.Object o) {
        if (o == null || !o.getClass().isArray()) {
            return 0;
        }
        if (java.lang.reflect.Array.getLength(o) == 0) {
            throw new java.lang.IllegalArgumentException("Array lengths cannot be 0.");
        }
        return computeNumDimensions(java.lang.reflect.Array.get(o, 0)) + 1;
    }

    static void fillShape(java.lang.Object o, int dim, int[] shape) {
        if (shape == null || dim == shape.length) {
            return;
        }
        int length = java.lang.reflect.Array.getLength(o);
        int i = shape[dim];
        if (i == 0) {
            shape[dim] = length;
        } else if (i != length) {
            throw new java.lang.IllegalArgumentException(java.lang.String.format("Mismatched lengths (%d and %d) in dimension %d", java.lang.Integer.valueOf(shape[dim]), java.lang.Integer.valueOf(length), java.lang.Integer.valueOf(dim)));
        }
        int i2 = dim + 1;
        if (i2 == shape.length) {
            return;
        }
        for (int i3 = 0; i3 < length; i3++) {
            fillShape(java.lang.reflect.Array.get(o, i3), i2, shape);
        }
    }

    private void throwIfTypeIsIncompatible(java.lang.Object o) {
        org.tensorflow.lite.DataType dataTypeOf;
        if (!isByteBuffer(o) && (dataTypeOf = dataTypeOf(o)) != this.dtype && !org.tensorflow.lite.DataTypeUtils.toStringName(dataTypeOf).equals(org.tensorflow.lite.DataTypeUtils.toStringName(this.dtype))) {
            throw new java.lang.IllegalArgumentException(java.lang.String.format("Cannot convert between a TensorFlowLite tensor with type %s and a Java object of type %s (which is compatible with the TensorFlowLite type %s).", this.dtype, o.getClass().getName(), dataTypeOf));
        }
    }

    private void throwIfSrcShapeIsIncompatible(java.lang.Object src) {
        if (isBuffer(src)) {
            java.nio.Buffer buffer = (java.nio.Buffer) src;
            int numBytes = numBytes();
            int capacity = isByteBuffer(src) ? buffer.capacity() : buffer.capacity() * this.dtype.byteSize();
            if (numBytes != capacity) {
                throw new java.lang.IllegalArgumentException(java.lang.String.format("Cannot copy to a TensorFlowLite tensor (%s) with %d bytes from a Java Buffer with %d bytes.", name(), java.lang.Integer.valueOf(numBytes), java.lang.Integer.valueOf(capacity)));
            }
            return;
        }
        int[] computeShapeOf = computeShapeOf(src);
        if (!java.util.Arrays.equals(computeShapeOf, this.shapeCopy)) {
            throw new java.lang.IllegalArgumentException(java.lang.String.format("Cannot copy to a TensorFlowLite tensor (%s) with shape %s from a Java object with shape %s.", name(), java.util.Arrays.toString(this.shapeCopy), java.util.Arrays.toString(computeShapeOf)));
        }
    }

    private void throwIfDstShapeIsIncompatible(java.lang.Object dst) {
        if (isBuffer(dst)) {
            java.nio.Buffer buffer = (java.nio.Buffer) dst;
            int numBytes = numBytes();
            int capacity = isByteBuffer(dst) ? buffer.capacity() : buffer.capacity() * this.dtype.byteSize();
            if (numBytes > capacity) {
                throw new java.lang.IllegalArgumentException(java.lang.String.format("Cannot copy from a TensorFlowLite tensor (%s) with %d bytes to a Java Buffer with %d bytes.", name(), java.lang.Integer.valueOf(numBytes), java.lang.Integer.valueOf(capacity)));
            }
            return;
        }
        int[] computeShapeOf = computeShapeOf(dst);
        if (!java.util.Arrays.equals(computeShapeOf, this.shapeCopy)) {
            throw new java.lang.IllegalArgumentException(java.lang.String.format("Cannot copy from a TensorFlowLite tensor (%s) with shape %s to a Java object with shape %s.", name(), java.util.Arrays.toString(this.shapeCopy), java.util.Arrays.toString(computeShapeOf)));
        }
    }

    private static boolean isBuffer(java.lang.Object o) {
        return o instanceof java.nio.Buffer;
    }

    private static boolean isByteBuffer(java.lang.Object o) {
        return o instanceof java.nio.ByteBuffer;
    }

    private TensorImpl(long nativeHandle) {
        this.nativeHandle = nativeHandle;
        this.dtype = org.tensorflow.lite.DataTypeUtils.fromC(dtype(nativeHandle));
        this.shapeCopy = shape(nativeHandle);
        this.shapeSignatureCopy = shapeSignature(nativeHandle);
        this.quantizationParamsCopy = new org.tensorflow.lite.Tensor.QuantizationParams(quantizationScale(nativeHandle), quantizationZeroPoint(nativeHandle));
    }

    private java.nio.ByteBuffer buffer() {
        return buffer(this.nativeHandle).order(java.nio.ByteOrder.nativeOrder());
    }
}
