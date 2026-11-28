package org.tensorflow.lite;
/* JADX INFO: Access modifiers changed from: package-private */
/* loaded from: classes.dex */
public class InterpreterFactoryImpl implements org.tensorflow.lite.InterpreterFactoryApi {
    private static native java.lang.String nativeRuntimeVersion();

    private static native java.lang.String nativeSchemaVersion();

    @Override // org.tensorflow.lite.InterpreterFactoryApi
    public org.tensorflow.lite.InterpreterApi create(java.io.File modelFile, org.tensorflow.lite.InterpreterApi.Options options) {
        return new org.tensorflow.lite.InterpreterImpl(modelFile, options == null ? null : new org.tensorflow.lite.InterpreterImpl.Options(options));
    }

    @Override // org.tensorflow.lite.InterpreterFactoryApi
    public org.tensorflow.lite.InterpreterApi create(java.nio.ByteBuffer byteBuffer, org.tensorflow.lite.InterpreterApi.Options options) {
        return new org.tensorflow.lite.InterpreterImpl(byteBuffer, options == null ? null : new org.tensorflow.lite.InterpreterImpl.Options(options));
    }

    @Override // org.tensorflow.lite.InterpreterFactoryApi
    public java.lang.String runtimeVersion() {
        org.tensorflow.lite.TensorFlowLite.init();
        return nativeRuntimeVersion();
    }

    @Override // org.tensorflow.lite.InterpreterFactoryApi
    public java.lang.String schemaVersion() {
        org.tensorflow.lite.TensorFlowLite.init();
        return nativeSchemaVersion();
    }

    @Override // org.tensorflow.lite.InterpreterFactoryApi
    public org.tensorflow.lite.nnapi.NnApiDelegate.PrivateInterface createNnApiDelegateImpl(org.tensorflow.lite.nnapi.NnApiDelegate.Options options) {
        return new org.tensorflow.lite.nnapi.NnApiDelegateImpl(options);
    }
}
