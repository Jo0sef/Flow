package org.tensorflow.lite.nnapi;
/* loaded from: classes.dex */
public class NnApiDelegateImpl implements org.tensorflow.lite.nnapi.NnApiDelegate.PrivateInterface, org.tensorflow.lite.Delegate, java.lang.AutoCloseable {
    private static final long INVALID_DELEGATE_HANDLE = 0;
    private long delegateHandle;

    private static native long createDelegate(int preference, java.lang.String deviceName, java.lang.String cacheDir, java.lang.String modelToken, int maxDelegatedPartitions, boolean overrideDisallowCpu, boolean disallowCpuValue, boolean allowFp16, long nnApiSupportLibraryHandle);

    private static native void deleteDelegate(long delegateHandle);

    private static native int getNnapiErrno(long delegateHandle);

    public NnApiDelegateImpl(org.tensorflow.lite.nnapi.NnApiDelegate.Options options) {
        org.tensorflow.lite.TensorFlowLite.init();
        boolean z = false;
        this.delegateHandle = createDelegate(options.getExecutionPreference(), options.getAcceleratorName(), options.getCacheDir(), options.getModelToken(), options.getMaxNumberOfDelegatedPartitions(), options.getUseNnapiCpu() != null, (options.getUseNnapiCpu() == null || !options.getUseNnapiCpu().booleanValue()) ? true : z, options.getAllowFp16(), options.getNnApiSupportLibraryHandle());
    }

    @Override // org.tensorflow.lite.Delegate
    public long getNativeHandle() {
        return this.delegateHandle;
    }

    @Override // org.tensorflow.lite.nnapi.NnApiDelegate.PrivateInterface, java.lang.AutoCloseable
    public void close() {
        long j = this.delegateHandle;
        if (j != 0) {
            deleteDelegate(j);
            this.delegateHandle = 0L;
        }
    }

    @Override // org.tensorflow.lite.nnapi.NnApiDelegate.PrivateInterface
    public int getNnapiErrno() {
        checkNotClosed();
        return getNnapiErrno(this.delegateHandle);
    }

    private void checkNotClosed() {
        if (this.delegateHandle == 0) {
            throw new java.lang.IllegalStateException("Should not access delegate after it has been closed.");
        }
    }
}
