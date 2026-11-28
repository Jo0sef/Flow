package org.tensorflow.lite;
@java.lang.Deprecated
/* loaded from: classes.dex */
public class InterpreterFactory {
    public org.tensorflow.lite.InterpreterApi create(java.io.File modelFile, org.tensorflow.lite.InterpreterApi.Options options) {
        return org.tensorflow.lite.InterpreterApi.create(modelFile, options);
    }

    public org.tensorflow.lite.InterpreterApi create(java.nio.ByteBuffer byteBuffer, org.tensorflow.lite.InterpreterApi.Options options) {
        return org.tensorflow.lite.InterpreterApi.create(byteBuffer, options);
    }
}
