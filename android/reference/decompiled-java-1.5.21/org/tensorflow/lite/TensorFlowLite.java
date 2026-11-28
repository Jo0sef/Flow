package org.tensorflow.lite;
/* loaded from: classes.dex */
public final class TensorFlowLite {
    private static final java.lang.Throwable LOAD_LIBRARY_EXCEPTION;
    private static final java.lang.String[][] TFLITE_RUNTIME_LIBNAMES;
    private static java.util.concurrent.atomic.AtomicBoolean[] haveLogged;
    private static final java.util.logging.Logger logger = java.util.logging.Logger.getLogger(org.tensorflow.lite.InterpreterApi.class.getName());
    private static volatile boolean isInit = false;

    private static native void nativeDoNothing();

    static {
        java.lang.String[][] strArr = {new java.lang.String[]{"tensorflowlite_jni", "tensorflowlite_jni_stable"}, new java.lang.String[]{"tensorflowlite_jni_gms_client"}};
        TFLITE_RUNTIME_LIBNAMES = strArr;
        java.lang.UnsatisfiedLinkError unsatisfiedLinkError = null;
        for (java.lang.String[] strArr2 : strArr) {
            for (java.lang.String str : strArr2) {
                try {
                    java.lang.System.loadLibrary(str);
                    logger.info("Loaded native library: " + str);
                    break;
                } catch (java.lang.UnsatisfiedLinkError e) {
                    logger.info("Didn't load native library: " + str);
                    if (unsatisfiedLinkError == null) {
                        unsatisfiedLinkError = e;
                    } else {
                        unsatisfiedLinkError.addSuppressed(e);
                    }
                }
            }
        }
        LOAD_LIBRARY_EXCEPTION = unsatisfiedLinkError;
        haveLogged = new java.util.concurrent.atomic.AtomicBoolean[org.tensorflow.lite.InterpreterApi.Options.TfLiteRuntime.values().length];
        for (int i = 0; i < org.tensorflow.lite.InterpreterApi.Options.TfLiteRuntime.values().length; i++) {
            haveLogged[i] = new java.util.concurrent.atomic.AtomicBoolean();
        }
    }

    private TensorFlowLite() {
    }

    @java.lang.Deprecated
    public static java.lang.String version() {
        return schemaVersion();
    }

    public static java.lang.String runtimeVersion(org.tensorflow.lite.InterpreterApi.Options.TfLiteRuntime runtime) {
        return getFactory(runtime, "org.tensorflow.lite.TensorFlowLite", "runtimeVersion").runtimeVersion();
    }

    public static java.lang.String runtimeVersion() {
        return runtimeVersion(null);
    }

    public static java.lang.String schemaVersion(org.tensorflow.lite.InterpreterApi.Options.TfLiteRuntime runtime) {
        return getFactory(runtime, "org.tensorflow.lite.TensorFlowLite", "schemaVersion").schemaVersion();
    }

    public static java.lang.String schemaVersion() {
        return schemaVersion(null);
    }

    public static void init() {
        if (isInit) {
            return;
        }
        try {
            nativeDoNothing();
            isInit = true;
        } catch (java.lang.UnsatisfiedLinkError e) {
            java.lang.Throwable th = LOAD_LIBRARY_EXCEPTION;
            if (th == null) {
                th = e;
            }
            java.lang.UnsatisfiedLinkError unsatisfiedLinkError = new java.lang.UnsatisfiedLinkError("Failed to load native TensorFlow Lite methods. Check that the correct native libraries are present, and, if using a custom native library, have been properly loaded via System.loadLibrary():\n  " + th);
            unsatisfiedLinkError.initCause(e);
            throw unsatisfiedLinkError;
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    /* loaded from: classes.dex */
    public static class PossiblyAvailableRuntime {
        private final java.lang.Exception exception;
        private final org.tensorflow.lite.InterpreterFactoryApi factory;

        public PossiblyAvailableRuntime(java.lang.String namespace, java.lang.String category) {
            org.tensorflow.lite.InterpreterFactoryApi interpreterFactoryApi;
            java.lang.Exception e = null;
            try {
                java.lang.reflect.Constructor<?> declaredConstructor = java.lang.Class.forName(namespace + ".InterpreterFactoryImpl").getDeclaredConstructor(new java.lang.Class[0]);
                declaredConstructor.setAccessible(true);
                interpreterFactoryApi = (org.tensorflow.lite.InterpreterFactoryApi) declaredConstructor.newInstance(new java.lang.Object[0]);
            } catch (java.lang.Exception e2) {
                interpreterFactoryApi = null;
                e = e2;
            }
            try {
                if (interpreterFactoryApi != null) {
                    org.tensorflow.lite.TensorFlowLite.logger.info(java.lang.String.format("Found %s TF Lite runtime client in %s", category, namespace));
                } else {
                    org.tensorflow.lite.TensorFlowLite.logger.warning(java.lang.String.format("Failed to construct TF Lite runtime client from %s", namespace));
                }
            } catch (java.lang.Exception e3) {
                e = e3;
                org.tensorflow.lite.TensorFlowLite.logger.info(java.lang.String.format("Didn't find %s TF Lite runtime client in %s", category, namespace));
                this.exception = e;
                this.factory = interpreterFactoryApi;
            }
            this.exception = e;
            this.factory = interpreterFactoryApi;
        }

        public org.tensorflow.lite.InterpreterFactoryApi getFactory() {
            return this.factory;
        }

        public java.lang.Exception getException() {
            return this.exception;
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    /* loaded from: classes.dex */
    public static class RuntimeFromSystem {
        static final org.tensorflow.lite.TensorFlowLite.PossiblyAvailableRuntime TFLITE = new org.tensorflow.lite.TensorFlowLite.PossiblyAvailableRuntime("com.google.android.gms.tflite", "system");

        private RuntimeFromSystem() {
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    /* loaded from: classes.dex */
    public static class RuntimeFromApplication {
        static final org.tensorflow.lite.TensorFlowLite.PossiblyAvailableRuntime TFLITE = new org.tensorflow.lite.TensorFlowLite.PossiblyAvailableRuntime("org.tensorflow.lite", "application");

        private RuntimeFromApplication() {
        }
    }

    /* JADX INFO: Access modifiers changed from: package-private */
    public static org.tensorflow.lite.InterpreterFactoryApi getFactory(org.tensorflow.lite.InterpreterApi.Options.TfLiteRuntime runtime) {
        return getFactory(runtime, "org.tensorflow.lite.InterpreterApi.Options", "setRuntime");
    }

    static org.tensorflow.lite.InterpreterFactoryApi getFactory(org.tensorflow.lite.InterpreterApi.Options.TfLiteRuntime runtime, java.lang.String className, java.lang.String methodName) {
        java.lang.Exception exception;
        java.lang.String format;
        if (runtime == null) {
            runtime = org.tensorflow.lite.InterpreterApi.Options.TfLiteRuntime.FROM_APPLICATION_ONLY;
        }
        if (runtime != org.tensorflow.lite.InterpreterApi.Options.TfLiteRuntime.PREFER_SYSTEM_OVER_APPLICATION && runtime != org.tensorflow.lite.InterpreterApi.Options.TfLiteRuntime.FROM_SYSTEM_ONLY) {
            exception = null;
        } else if (org.tensorflow.lite.TensorFlowLite.RuntimeFromSystem.TFLITE.getFactory() != null) {
            if (!haveLogged[runtime.ordinal()].getAndSet(true)) {
                logger.info(java.lang.String.format("TfLiteRuntime.%s: Using system TF Lite runtime client from com.google.android.gms", runtime.name()));
            }
            return org.tensorflow.lite.TensorFlowLite.RuntimeFromSystem.TFLITE.getFactory();
        } else {
            exception = org.tensorflow.lite.TensorFlowLite.RuntimeFromSystem.TFLITE.getException();
        }
        if (runtime == org.tensorflow.lite.InterpreterApi.Options.TfLiteRuntime.PREFER_SYSTEM_OVER_APPLICATION || runtime == org.tensorflow.lite.InterpreterApi.Options.TfLiteRuntime.FROM_APPLICATION_ONLY) {
            if (org.tensorflow.lite.TensorFlowLite.RuntimeFromApplication.TFLITE.getFactory() != null) {
                if (!haveLogged[runtime.ordinal()].getAndSet(true)) {
                    logger.info(java.lang.String.format("TfLiteRuntime.%s: Using application TF Lite runtime client from org.tensorflow.lite", runtime.name()));
                }
                return org.tensorflow.lite.TensorFlowLite.RuntimeFromApplication.TFLITE.getFactory();
            } else if (exception == null) {
                exception = org.tensorflow.lite.TensorFlowLite.RuntimeFromApplication.TFLITE.getException();
            } else if (exception.getSuppressed().length == 0) {
                exception.addSuppressed(org.tensorflow.lite.TensorFlowLite.RuntimeFromApplication.TFLITE.getException());
            }
        }
        if (runtime == org.tensorflow.lite.InterpreterApi.Options.TfLiteRuntime.FROM_APPLICATION_ONLY) {
            format = java.lang.String.format("You should declare a build dependency on org.tensorflow.lite:tensorflow-lite, or call .%s with a value other than TfLiteRuntime.FROM_APPLICATION_ONLY (see docs for %s#%s(TfLiteRuntime)).", methodName, className, methodName);
        } else {
            format = runtime == org.tensorflow.lite.InterpreterApi.Options.TfLiteRuntime.FROM_SYSTEM_ONLY ? java.lang.String.format("You should declare a build dependency on com.google.android.gms:play-services-tflite-java, or call .%s with a value other than TfLiteRuntime.FROM_SYSTEM_ONLY  (see docs for %s#%s).", methodName, className, methodName) : "You should declare a build dependency on org.tensorflow.lite:tensorflow-lite or com.google.android.gms:play-services-tflite-java";
        }
        throw new java.lang.IllegalStateException("Couldn't find TensorFlow Lite runtime's InterpreterFactoryImpl class -- make sure your app links in the right TensorFlow Lite runtime. " + format, exception);
    }
}
