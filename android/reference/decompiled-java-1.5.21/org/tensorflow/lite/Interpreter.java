package org.tensorflow.lite;
/* loaded from: classes.dex */
public final class Interpreter extends org.tensorflow.lite.InterpreterImpl implements org.tensorflow.lite.InterpreterApi {
    java.lang.String[] signatureKeyList;
    org.tensorflow.lite.NativeInterpreterWrapperExperimental wrapperExperimental;

    @Override // org.tensorflow.lite.InterpreterImpl, org.tensorflow.lite.InterpreterApi
    public /* bridge */ /* synthetic */ void allocateTensors() {
        super.allocateTensors();
    }

    @Override // org.tensorflow.lite.InterpreterImpl, org.tensorflow.lite.InterpreterApi, java.lang.AutoCloseable
    public /* bridge */ /* synthetic */ void close() {
        super.close();
    }

    @Override // org.tensorflow.lite.InterpreterImpl, org.tensorflow.lite.InterpreterApi
    public /* bridge */ /* synthetic */ int getInputIndex(java.lang.String opName) {
        return super.getInputIndex(opName);
    }

    @Override // org.tensorflow.lite.InterpreterImpl, org.tensorflow.lite.InterpreterApi
    public /* bridge */ /* synthetic */ org.tensorflow.lite.Tensor getInputTensor(int inputIndex) {
        return super.getInputTensor(inputIndex);
    }

    @Override // org.tensorflow.lite.InterpreterImpl, org.tensorflow.lite.InterpreterApi
    public /* bridge */ /* synthetic */ int getInputTensorCount() {
        return super.getInputTensorCount();
    }

    @Override // org.tensorflow.lite.InterpreterImpl, org.tensorflow.lite.InterpreterApi
    public /* bridge */ /* synthetic */ java.lang.Long getLastNativeInferenceDurationNanoseconds() {
        return super.getLastNativeInferenceDurationNanoseconds();
    }

    @Override // org.tensorflow.lite.InterpreterImpl, org.tensorflow.lite.InterpreterApi
    public /* bridge */ /* synthetic */ int getOutputIndex(java.lang.String opName) {
        return super.getOutputIndex(opName);
    }

    @Override // org.tensorflow.lite.InterpreterImpl, org.tensorflow.lite.InterpreterApi
    public /* bridge */ /* synthetic */ org.tensorflow.lite.Tensor getOutputTensor(int outputIndex) {
        return super.getOutputTensor(outputIndex);
    }

    @Override // org.tensorflow.lite.InterpreterImpl, org.tensorflow.lite.InterpreterApi
    public /* bridge */ /* synthetic */ int getOutputTensorCount() {
        return super.getOutputTensorCount();
    }

    @Override // org.tensorflow.lite.InterpreterImpl, org.tensorflow.lite.InterpreterApi
    public /* bridge */ /* synthetic */ void resizeInput(int idx, int[] dims) {
        super.resizeInput(idx, dims);
    }

    @Override // org.tensorflow.lite.InterpreterImpl, org.tensorflow.lite.InterpreterApi
    public /* bridge */ /* synthetic */ void resizeInput(int idx, int[] dims, boolean strict) {
        super.resizeInput(idx, dims, strict);
    }

    @Override // org.tensorflow.lite.InterpreterImpl, org.tensorflow.lite.InterpreterApi
    public /* bridge */ /* synthetic */ void run(java.lang.Object input, java.lang.Object output) {
        super.run(input, output);
    }

    @Override // org.tensorflow.lite.InterpreterImpl, org.tensorflow.lite.InterpreterApi
    public /* bridge */ /* synthetic */ void runForMultipleInputsOutputs(java.lang.Object[] inputs, java.util.Map outputs) {
        super.runForMultipleInputsOutputs(inputs, outputs);
    }

    /* loaded from: classes.dex */
    public static class Options extends org.tensorflow.lite.InterpreterImpl.Options {
        public Options() {
        }

        public Options(org.tensorflow.lite.InterpreterApi.Options options) {
            super(options);
        }

        Options(org.tensorflow.lite.InterpreterImpl.Options options) {
            super(options);
        }

        @Override // org.tensorflow.lite.InterpreterApi.Options
        public org.tensorflow.lite.Interpreter.Options setNumThreads(int numThreads) {
            super.setNumThreads(numThreads);
            return this;
        }

        @Override // org.tensorflow.lite.InterpreterApi.Options
        public org.tensorflow.lite.Interpreter.Options setUseNNAPI(boolean useNNAPI) {
            super.setUseNNAPI(useNNAPI);
            return this;
        }

        @java.lang.Deprecated
        public org.tensorflow.lite.Interpreter.Options setAllowFp16PrecisionForFp32(boolean allow) {
            this.allowFp16PrecisionForFp32 = java.lang.Boolean.valueOf(allow);
            return this;
        }

        @Override // org.tensorflow.lite.InterpreterApi.Options
        public org.tensorflow.lite.Interpreter.Options addDelegate(org.tensorflow.lite.Delegate delegate) {
            super.addDelegate(delegate);
            return this;
        }

        public org.tensorflow.lite.Interpreter.Options setAllowBufferHandleOutput(boolean allow) {
            this.allowBufferHandleOutput = java.lang.Boolean.valueOf(allow);
            return this;
        }

        @Override // org.tensorflow.lite.InterpreterApi.Options
        public org.tensorflow.lite.Interpreter.Options setCancellable(boolean allow) {
            super.setCancellable(allow);
            return this;
        }

        public org.tensorflow.lite.Interpreter.Options setUseXNNPACK(boolean useXNNPACK) {
            this.useXNNPACK = java.lang.Boolean.valueOf(useXNNPACK);
            return this;
        }

        @Override // org.tensorflow.lite.InterpreterApi.Options
        public org.tensorflow.lite.Interpreter.Options setRuntime(org.tensorflow.lite.InterpreterApi.Options.TfLiteRuntime runtime) {
            super.setRuntime(runtime);
            return this;
        }
    }

    public Interpreter(java.io.File modelFile) {
        this(modelFile, (org.tensorflow.lite.Interpreter.Options) null);
    }

    public Interpreter(java.io.File modelFile, org.tensorflow.lite.Interpreter.Options options) {
        this(new org.tensorflow.lite.NativeInterpreterWrapperExperimental(modelFile.getAbsolutePath(), options));
    }

    public Interpreter(java.nio.ByteBuffer byteBuffer) {
        this(byteBuffer, (org.tensorflow.lite.Interpreter.Options) null);
    }

    public Interpreter(java.nio.ByteBuffer byteBuffer, org.tensorflow.lite.Interpreter.Options options) {
        this(new org.tensorflow.lite.NativeInterpreterWrapperExperimental(byteBuffer, options));
    }

    private Interpreter(org.tensorflow.lite.NativeInterpreterWrapperExperimental wrapper) {
        super(wrapper);
        this.wrapperExperimental = wrapper;
        this.signatureKeyList = getSignatureKeys();
    }

    public void runSignature(java.util.Map<java.lang.String, java.lang.Object> inputs, java.util.Map<java.lang.String, java.lang.Object> outputs, java.lang.String signatureKey) {
        checkNotClosed();
        if (signatureKey == null) {
            java.lang.String[] strArr = this.signatureKeyList;
            if (strArr.length == 1) {
                signatureKey = strArr[0];
            }
        }
        if (signatureKey == null) {
            throw new java.lang.IllegalArgumentException("Input error: SignatureDef signatureKey should not be null. null is only allowed if the model has a single Signature. Available Signatures: " + java.util.Arrays.toString(this.signatureKeyList));
        }
        this.wrapper.runSignature(inputs, outputs, signatureKey);
    }

    public void runSignature(java.util.Map<java.lang.String, java.lang.Object> inputs, java.util.Map<java.lang.String, java.lang.Object> outputs) {
        checkNotClosed();
        runSignature(inputs, outputs, null);
    }

    public org.tensorflow.lite.Tensor getInputTensorFromSignature(java.lang.String inputName, java.lang.String signatureKey) {
        checkNotClosed();
        if (signatureKey == null) {
            java.lang.String[] strArr = this.signatureKeyList;
            if (strArr.length == 1) {
                signatureKey = strArr[0];
            }
        }
        if (signatureKey == null) {
            throw new java.lang.IllegalArgumentException("Input error: SignatureDef signatureKey should not be null. null is only allowed if the model has a single Signature. Available Signatures: " + java.util.Arrays.toString(this.signatureKeyList));
        }
        return this.wrapper.getInputTensor(inputName, signatureKey);
    }

    public java.lang.String[] getSignatureKeys() {
        checkNotClosed();
        return this.wrapper.getSignatureKeys();
    }

    public java.lang.String[] getSignatureInputs(java.lang.String signatureKey) {
        checkNotClosed();
        return this.wrapper.getSignatureInputs(signatureKey);
    }

    public java.lang.String[] getSignatureOutputs(java.lang.String signatureKey) {
        checkNotClosed();
        return this.wrapper.getSignatureOutputs(signatureKey);
    }

    public org.tensorflow.lite.Tensor getOutputTensorFromSignature(java.lang.String outputName, java.lang.String signatureKey) {
        checkNotClosed();
        if (signatureKey == null) {
            java.lang.String[] strArr = this.signatureKeyList;
            if (strArr.length == 1) {
                signatureKey = strArr[0];
            }
        }
        if (signatureKey == null) {
            throw new java.lang.IllegalArgumentException("Input error: SignatureDef signatureKey should not be null. null is only allowed if the model has a single Signature. Available Signatures: " + java.util.Arrays.toString(this.signatureKeyList));
        }
        return this.wrapper.getOutputTensor(outputName, signatureKey);
    }

    public void resetVariableTensors() {
        checkNotClosed();
        this.wrapperExperimental.resetVariableTensors();
    }

    public void setCancelled(boolean cancelled) {
        this.wrapper.setCancelled(cancelled);
    }
}
