package org.tensorflow.lite;
/* loaded from: classes.dex */
final class NativeInterpreterWrapperExperimental extends org.tensorflow.lite.NativeInterpreterWrapper {
    private static native void resetVariableTensors(long interpreterHandle, long errorHandle);

    NativeInterpreterWrapperExperimental(java.lang.String modelPath) {
        super(modelPath);
    }

    NativeInterpreterWrapperExperimental(java.nio.ByteBuffer byteBuffer) {
        super(byteBuffer);
    }

    /* JADX INFO: Access modifiers changed from: package-private */
    public NativeInterpreterWrapperExperimental(java.lang.String modelPath, org.tensorflow.lite.InterpreterImpl.Options options) {
        super(modelPath, options);
    }

    /* JADX INFO: Access modifiers changed from: package-private */
    public NativeInterpreterWrapperExperimental(java.nio.ByteBuffer buffer, org.tensorflow.lite.InterpreterImpl.Options options) {
        super(buffer, options);
    }

    /* JADX INFO: Access modifiers changed from: package-private */
    public void resetVariableTensors() {
        resetVariableTensors(this.interpreterHandle, this.errorHandle);
    }
}
