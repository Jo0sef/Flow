package org.tensorflow.lite;
/* loaded from: classes.dex */
class InterpreterImpl implements org.tensorflow.lite.InterpreterApi {
    org.tensorflow.lite.NativeInterpreterWrapper wrapper;

    /* loaded from: classes.dex */
    static class Options extends org.tensorflow.lite.InterpreterApi.Options {
        java.lang.Boolean allowBufferHandleOutput;
        java.lang.Boolean allowFp16PrecisionForFp32;
        java.lang.Boolean useXNNPACK;

        public Options() {
        }

        public Options(org.tensorflow.lite.InterpreterApi.Options options) {
            super(options);
        }

        public Options(org.tensorflow.lite.InterpreterImpl.Options other) {
            super(other);
            this.allowFp16PrecisionForFp32 = other.allowFp16PrecisionForFp32;
            this.allowBufferHandleOutput = other.allowBufferHandleOutput;
            this.useXNNPACK = other.useXNNPACK;
        }
    }

    public InterpreterImpl(java.io.File modelFile) {
        this(modelFile, (org.tensorflow.lite.InterpreterImpl.Options) null);
    }

    public InterpreterImpl(java.io.File modelFile, org.tensorflow.lite.InterpreterImpl.Options options) {
        this.wrapper = new org.tensorflow.lite.NativeInterpreterWrapper(modelFile.getAbsolutePath(), options);
    }

    public InterpreterImpl(java.nio.ByteBuffer byteBuffer) {
        this(byteBuffer, (org.tensorflow.lite.InterpreterImpl.Options) null);
    }

    public InterpreterImpl(java.nio.ByteBuffer byteBuffer, org.tensorflow.lite.InterpreterImpl.Options options) {
        this.wrapper = new org.tensorflow.lite.NativeInterpreterWrapper(byteBuffer, options);
    }

    /* JADX INFO: Access modifiers changed from: package-private */
    public InterpreterImpl(org.tensorflow.lite.NativeInterpreterWrapper wrapper) {
        this.wrapper = wrapper;
    }

    @Override // org.tensorflow.lite.InterpreterApi
    public void run(java.lang.Object input, java.lang.Object output) {
        java.util.HashMap hashMap = new java.util.HashMap();
        hashMap.put(0, output);
        runForMultipleInputsOutputs(new java.lang.Object[]{input}, hashMap);
    }

    @Override // org.tensorflow.lite.InterpreterApi
    public void runForMultipleInputsOutputs(java.lang.Object[] inputs, java.util.Map<java.lang.Integer, java.lang.Object> outputs) {
        checkNotClosed();
        this.wrapper.run(inputs, outputs);
    }

    @Override // org.tensorflow.lite.InterpreterApi
    public void allocateTensors() {
        checkNotClosed();
        this.wrapper.allocateTensors();
    }

    @Override // org.tensorflow.lite.InterpreterApi
    public void resizeInput(int idx, int[] dims) {
        checkNotClosed();
        this.wrapper.resizeInput(idx, dims, false);
    }

    @Override // org.tensorflow.lite.InterpreterApi
    public void resizeInput(int idx, int[] dims, boolean strict) {
        checkNotClosed();
        this.wrapper.resizeInput(idx, dims, strict);
    }

    @Override // org.tensorflow.lite.InterpreterApi
    public int getInputTensorCount() {
        checkNotClosed();
        return this.wrapper.getInputTensorCount();
    }

    @Override // org.tensorflow.lite.InterpreterApi
    public int getInputIndex(java.lang.String opName) {
        checkNotClosed();
        return this.wrapper.getInputIndex(opName);
    }

    @Override // org.tensorflow.lite.InterpreterApi
    public org.tensorflow.lite.Tensor getInputTensor(int inputIndex) {
        checkNotClosed();
        return this.wrapper.getInputTensor(inputIndex);
    }

    @Override // org.tensorflow.lite.InterpreterApi
    public int getOutputTensorCount() {
        checkNotClosed();
        return this.wrapper.getOutputTensorCount();
    }

    @Override // org.tensorflow.lite.InterpreterApi
    public int getOutputIndex(java.lang.String opName) {
        checkNotClosed();
        return this.wrapper.getOutputIndex(opName);
    }

    @Override // org.tensorflow.lite.InterpreterApi
    public org.tensorflow.lite.Tensor getOutputTensor(int outputIndex) {
        checkNotClosed();
        return this.wrapper.getOutputTensor(outputIndex);
    }

    @Override // org.tensorflow.lite.InterpreterApi
    public java.lang.Long getLastNativeInferenceDurationNanoseconds() {
        checkNotClosed();
        return this.wrapper.getLastNativeInferenceDurationNanoseconds();
    }

    int getExecutionPlanLength() {
        checkNotClosed();
        return this.wrapper.getExecutionPlanLength();
    }

    @Override // org.tensorflow.lite.InterpreterApi, java.lang.AutoCloseable
    public void close() {
        org.tensorflow.lite.NativeInterpreterWrapper nativeInterpreterWrapper = this.wrapper;
        if (nativeInterpreterWrapper != null) {
            nativeInterpreterWrapper.close();
            this.wrapper = null;
        }
    }

    protected void finalize() throws java.lang.Throwable {
        try {
            close();
        } finally {
            super.finalize();
        }
    }

    /* JADX INFO: Access modifiers changed from: package-private */
    public void checkNotClosed() {
        if (this.wrapper == null) {
            throw new java.lang.IllegalStateException("Internal error: The Interpreter has already been closed.");
        }
    }
}
