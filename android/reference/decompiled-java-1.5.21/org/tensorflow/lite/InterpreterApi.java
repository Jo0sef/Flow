package org.tensorflow.lite;
/* loaded from: classes.dex */
public interface InterpreterApi extends java.lang.AutoCloseable {
    void allocateTensors();

    @Override // java.lang.AutoCloseable
    void close();

    int getInputIndex(java.lang.String opName);

    org.tensorflow.lite.Tensor getInputTensor(int inputIndex);

    int getInputTensorCount();

    java.lang.Long getLastNativeInferenceDurationNanoseconds();

    int getOutputIndex(java.lang.String opName);

    org.tensorflow.lite.Tensor getOutputTensor(int outputIndex);

    int getOutputTensorCount();

    void resizeInput(int idx, int[] dims);

    void resizeInput(int idx, int[] dims, boolean strict);

    void run(java.lang.Object input, java.lang.Object output);

    void runForMultipleInputsOutputs(java.lang.Object[] inputs, java.util.Map<java.lang.Integer, java.lang.Object> outputs);

    /* loaded from: classes.dex */
    public static class Options {
        java.lang.Boolean allowCancellation;
        final java.util.List<org.tensorflow.lite.Delegate> delegates;
        int numThreads;
        org.tensorflow.lite.InterpreterApi.Options.TfLiteRuntime runtime;
        java.lang.Boolean useNNAPI;

        /* loaded from: classes.dex */
        public enum TfLiteRuntime {
            FROM_APPLICATION_ONLY,
            FROM_SYSTEM_ONLY,
            PREFER_SYSTEM_OVER_APPLICATION
        }

        public Options() {
            this.runtime = org.tensorflow.lite.InterpreterApi.Options.TfLiteRuntime.FROM_APPLICATION_ONLY;
            this.numThreads = -1;
            this.delegates = new java.util.ArrayList();
        }

        public Options(org.tensorflow.lite.InterpreterApi.Options other) {
            this.runtime = org.tensorflow.lite.InterpreterApi.Options.TfLiteRuntime.FROM_APPLICATION_ONLY;
            this.numThreads = -1;
            this.numThreads = other.numThreads;
            this.useNNAPI = other.useNNAPI;
            this.allowCancellation = other.allowCancellation;
            this.delegates = new java.util.ArrayList(other.delegates);
            this.runtime = other.runtime;
        }

        public org.tensorflow.lite.InterpreterApi.Options setNumThreads(int numThreads) {
            this.numThreads = numThreads;
            return this;
        }

        public int getNumThreads() {
            return this.numThreads;
        }

        public org.tensorflow.lite.InterpreterApi.Options setUseNNAPI(boolean useNNAPI) {
            this.useNNAPI = java.lang.Boolean.valueOf(useNNAPI);
            return this;
        }

        public boolean getUseNNAPI() {
            java.lang.Boolean bool = this.useNNAPI;
            return bool != null && bool.booleanValue();
        }

        public org.tensorflow.lite.InterpreterApi.Options setCancellable(boolean allow) {
            this.allowCancellation = java.lang.Boolean.valueOf(allow);
            return this;
        }

        public boolean isCancellable() {
            java.lang.Boolean bool = this.allowCancellation;
            return bool != null && bool.booleanValue();
        }

        public org.tensorflow.lite.InterpreterApi.Options addDelegate(org.tensorflow.lite.Delegate delegate) {
            this.delegates.add(delegate);
            return this;
        }

        public java.util.List<org.tensorflow.lite.Delegate> getDelegates() {
            return java.util.Collections.unmodifiableList(this.delegates);
        }

        public org.tensorflow.lite.InterpreterApi.Options setRuntime(org.tensorflow.lite.InterpreterApi.Options.TfLiteRuntime runtime) {
            this.runtime = runtime;
            return this;
        }

        public org.tensorflow.lite.InterpreterApi.Options.TfLiteRuntime getRuntime() {
            return this.runtime;
        }
    }

    static org.tensorflow.lite.InterpreterApi create(java.io.File modelFile, org.tensorflow.lite.InterpreterApi.Options options) {
        return org.tensorflow.lite.TensorFlowLite.getFactory(options == null ? null : options.getRuntime()).create(modelFile, options);
    }

    static org.tensorflow.lite.InterpreterApi create(java.nio.ByteBuffer byteBuffer, org.tensorflow.lite.InterpreterApi.Options options) {
        return org.tensorflow.lite.TensorFlowLite.getFactory(options == null ? null : options.getRuntime()).create(byteBuffer, options);
    }
}
