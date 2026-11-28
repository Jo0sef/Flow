package org.tensorflow.lite;
/* loaded from: classes.dex */
final class NativeSignatureRunnerWrapper {
    private final long errorHandle;
    private boolean isMemoryAllocated = false;
    private final long signatureRunnerHandle;

    private static native void nativeAllocateTensors(long signatureRunnerHandle, long errorHandle);

    private static native int nativeGetInputIndex(long signatureRunnerHandle, java.lang.String inputName);

    private static native int nativeGetOutputIndex(long signatureRunnerHandle, java.lang.String outputName);

    private static native long nativeGetSignatureRunner(long interpreterHandle, java.lang.String signatureKey);

    private static native int nativeGetSubgraphIndex(long signatureRunnerHandle);

    private static native java.lang.String[] nativeInputNames(long signatureRunnerHandle);

    private static native void nativeInvoke(long signatureRunnerHandle, long errorHandle);

    private static native java.lang.String[] nativeOutputNames(long signatureRunnerHandle);

    private static native boolean nativeResizeInput(long signatureRunnerHandle, long errorHandle, java.lang.String inputName, int[] dims);

    /* JADX INFO: Access modifiers changed from: package-private */
    public NativeSignatureRunnerWrapper(long interpreterHandle, long errorHandle, java.lang.String signatureKey) {
        this.errorHandle = errorHandle;
        long nativeGetSignatureRunner = nativeGetSignatureRunner(interpreterHandle, signatureKey);
        this.signatureRunnerHandle = nativeGetSignatureRunner;
        if (nativeGetSignatureRunner != -1) {
            return;
        }
        throw new java.lang.IllegalArgumentException("Input error: Signature " + signatureKey + " not found.");
    }

    public int getSubgraphIndex() {
        return nativeGetSubgraphIndex(this.signatureRunnerHandle);
    }

    public java.lang.String[] inputNames() {
        return nativeInputNames(this.signatureRunnerHandle);
    }

    public java.lang.String[] outputNames() {
        return nativeOutputNames(this.signatureRunnerHandle);
    }

    public org.tensorflow.lite.TensorImpl getInputTensor(java.lang.String inputName) {
        return org.tensorflow.lite.TensorImpl.fromSignatureInput(this.signatureRunnerHandle, inputName);
    }

    public org.tensorflow.lite.TensorImpl getOutputTensor(java.lang.String outputName) {
        return org.tensorflow.lite.TensorImpl.fromSignatureOutput(this.signatureRunnerHandle, outputName);
    }

    public int getInputIndex(java.lang.String inputName) {
        int nativeGetInputIndex = nativeGetInputIndex(this.signatureRunnerHandle, inputName);
        if (nativeGetInputIndex != -1) {
            return nativeGetInputIndex;
        }
        throw new java.lang.IllegalArgumentException("Input error: input " + inputName + " not found.");
    }

    public int getOutputIndex(java.lang.String outputName) {
        int nativeGetOutputIndex = nativeGetOutputIndex(this.signatureRunnerHandle, outputName);
        if (nativeGetOutputIndex != -1) {
            return nativeGetOutputIndex;
        }
        throw new java.lang.IllegalArgumentException("Input error: output " + outputName + " not found.");
    }

    public boolean resizeInput(java.lang.String inputName, int[] dims) {
        this.isMemoryAllocated = false;
        return nativeResizeInput(this.signatureRunnerHandle, this.errorHandle, inputName, dims);
    }

    public void allocateTensorsIfNeeded() {
        if (this.isMemoryAllocated) {
            return;
        }
        nativeAllocateTensors(this.signatureRunnerHandle, this.errorHandle);
        this.isMemoryAllocated = true;
    }

    public void invoke() {
        nativeInvoke(this.signatureRunnerHandle, this.errorHandle);
    }
}
