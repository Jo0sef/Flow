package org.tensorflow.lite.nnapi;
/* loaded from: classes.dex */
public class NnApiDelegate implements org.tensorflow.lite.Delegate, java.lang.AutoCloseable {
    private org.tensorflow.lite.nnapi.NnApiDelegate.PrivateInterface impl;
    private boolean initialized;
    private org.tensorflow.lite.nnapi.NnApiDelegate.Options options;

    /* loaded from: classes.dex */
    public interface PrivateInterface extends org.tensorflow.lite.Delegate, java.lang.AutoCloseable {
        @Override // java.lang.AutoCloseable
        void close();

        int getNnapiErrno();
    }

    /* loaded from: classes.dex */
    public static final class Options {
        public static final int EXECUTION_PREFERENCE_FAST_SINGLE_ANSWER = 1;
        public static final int EXECUTION_PREFERENCE_LOW_POWER = 0;
        public static final int EXECUTION_PREFERENCE_SUSTAINED_SPEED = 2;
        public static final int EXECUTION_PREFERENCE_UNDEFINED = -1;
        private int executionPreference = -1;
        private java.lang.String acceleratorName = null;
        private java.lang.String cacheDir = null;
        private java.lang.String modelToken = null;
        private java.lang.Integer maxDelegatedPartitions = null;
        private java.lang.Boolean useNnapiCpu = null;
        private java.lang.Boolean allowFp16 = null;
        private long nnApiSupportLibraryHandle = 0;

        public org.tensorflow.lite.nnapi.NnApiDelegate.Options setExecutionPreference(int preference) {
            this.executionPreference = preference;
            return this;
        }

        public org.tensorflow.lite.nnapi.NnApiDelegate.Options setAcceleratorName(java.lang.String name) {
            this.acceleratorName = name;
            return this;
        }

        public org.tensorflow.lite.nnapi.NnApiDelegate.Options setCacheDir(java.lang.String cacheDir) {
            this.cacheDir = cacheDir;
            return this;
        }

        public org.tensorflow.lite.nnapi.NnApiDelegate.Options setModelToken(java.lang.String modelToken) {
            this.modelToken = modelToken;
            return this;
        }

        public org.tensorflow.lite.nnapi.NnApiDelegate.Options setMaxNumberOfDelegatedPartitions(int limit) {
            this.maxDelegatedPartitions = java.lang.Integer.valueOf(limit);
            return this;
        }

        public org.tensorflow.lite.nnapi.NnApiDelegate.Options setUseNnapiCpu(boolean enable) {
            this.useNnapiCpu = java.lang.Boolean.valueOf(enable);
            return this;
        }

        public org.tensorflow.lite.nnapi.NnApiDelegate.Options setAllowFp16(boolean enable) {
            this.allowFp16 = java.lang.Boolean.valueOf(enable);
            return this;
        }

        public org.tensorflow.lite.nnapi.NnApiDelegate.Options setNnApiSupportLibraryHandle(long handle) {
            this.nnApiSupportLibraryHandle = handle;
            return this;
        }

        public int getExecutionPreference() {
            return this.executionPreference;
        }

        public java.lang.String getAcceleratorName() {
            return this.acceleratorName;
        }

        public java.lang.String getCacheDir() {
            return this.cacheDir;
        }

        public java.lang.String getModelToken() {
            return this.modelToken;
        }

        public int getMaxNumberOfDelegatedPartitions() {
            java.lang.Integer num = this.maxDelegatedPartitions;
            if (num == null) {
                return -1;
            }
            return num.intValue();
        }

        public java.lang.Boolean getUseNnapiCpu() {
            return this.useNnapiCpu;
        }

        public boolean getAllowFp16() {
            java.lang.Boolean bool = this.allowFp16;
            return bool != null && bool.booleanValue();
        }

        public long getNnApiSupportLibraryHandle() {
            return this.nnApiSupportLibraryHandle;
        }
    }

    public NnApiDelegate(org.tensorflow.lite.nnapi.NnApiDelegate.Options options) {
        org.tensorflow.lite.TensorFlowLite.init();
        this.options = options;
    }

    public NnApiDelegate() {
        this(new org.tensorflow.lite.nnapi.NnApiDelegate.Options());
    }

    public void initWithInterpreterFactoryApi(org.tensorflow.lite.InterpreterFactoryApi interpreterFactoryApi) {
        this.impl = interpreterFactoryApi.createNnApiDelegateImpl(this.options);
        this.initialized = true;
    }

    @Override // org.tensorflow.lite.Delegate
    public long getNativeHandle() {
        checkNotClosed();
        return this.impl.getNativeHandle();
    }

    @Override // java.lang.AutoCloseable
    public void close() {
        org.tensorflow.lite.nnapi.NnApiDelegate.PrivateInterface privateInterface = this.impl;
        if (privateInterface != null) {
            privateInterface.close();
            this.impl = null;
        }
    }

    public int getNnapiErrno() {
        if (this.initialized) {
            checkNotClosed();
            return this.impl.getNnapiErrno();
        }
        return 0;
    }

    public boolean hasErrors() {
        return getNnapiErrno() != 0;
    }

    private void checkNotClosed() {
        if (this.impl == null) {
            throw new java.lang.IllegalStateException(this.initialized ? "Should not access delegate after delegate has been closed." : "Should not access delegate before interpreter has been constructed.");
        }
    }
}
