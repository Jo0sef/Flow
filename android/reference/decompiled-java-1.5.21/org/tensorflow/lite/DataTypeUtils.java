package org.tensorflow.lite;
/* loaded from: classes.dex */
class DataTypeUtils {
    private DataTypeUtils() {
    }

    /* renamed from: org.tensorflow.lite.DataTypeUtils$1  reason: invalid class name */
    /* loaded from: classes.dex */
    static /* synthetic */ class AnonymousClass1 {
        static final /* synthetic */ int[] $SwitchMap$org$tensorflow$lite$DataType;

        static {
            int[] iArr = new int[org.tensorflow.lite.DataType.values().length];
            $SwitchMap$org$tensorflow$lite$DataType = iArr;
            try {
                iArr[org.tensorflow.lite.DataType.FLOAT32.ordinal()] = 1;
            } catch (java.lang.NoSuchFieldError unused) {
            }
            try {
                $SwitchMap$org$tensorflow$lite$DataType[org.tensorflow.lite.DataType.INT32.ordinal()] = 2;
            } catch (java.lang.NoSuchFieldError unused2) {
            }
            try {
                $SwitchMap$org$tensorflow$lite$DataType[org.tensorflow.lite.DataType.INT16.ordinal()] = 3;
            } catch (java.lang.NoSuchFieldError unused3) {
            }
            try {
                $SwitchMap$org$tensorflow$lite$DataType[org.tensorflow.lite.DataType.INT8.ordinal()] = 4;
            } catch (java.lang.NoSuchFieldError unused4) {
            }
            try {
                $SwitchMap$org$tensorflow$lite$DataType[org.tensorflow.lite.DataType.UINT8.ordinal()] = 5;
            } catch (java.lang.NoSuchFieldError unused5) {
            }
            try {
                $SwitchMap$org$tensorflow$lite$DataType[org.tensorflow.lite.DataType.INT64.ordinal()] = 6;
            } catch (java.lang.NoSuchFieldError unused6) {
            }
            try {
                $SwitchMap$org$tensorflow$lite$DataType[org.tensorflow.lite.DataType.BOOL.ordinal()] = 7;
            } catch (java.lang.NoSuchFieldError unused7) {
            }
            try {
                $SwitchMap$org$tensorflow$lite$DataType[org.tensorflow.lite.DataType.STRING.ordinal()] = 8;
            } catch (java.lang.NoSuchFieldError unused8) {
            }
        }
    }

    /* JADX INFO: Access modifiers changed from: package-private */
    public static java.lang.String toStringName(org.tensorflow.lite.DataType dataType) {
        switch (org.tensorflow.lite.DataTypeUtils.AnonymousClass1.$SwitchMap$org$tensorflow$lite$DataType[dataType.ordinal()]) {
            case org.tensorflow.lite.nnapi.NnApiDelegate.Options.EXECUTION_PREFERENCE_FAST_SINGLE_ANSWER /* 1 */:
                return "float";
            case org.tensorflow.lite.nnapi.NnApiDelegate.Options.EXECUTION_PREFERENCE_SUSTAINED_SPEED /* 2 */:
                return "int";
            case 3:
                return "short";
            case 4:
            case 5:
                return "byte";
            case 6:
                return "long";
            case 7:
                return "bool";
            case 8:
                return "string";
            default:
                throw new java.lang.IllegalArgumentException("DataType error: DataType " + dataType + " is not supported yet");
        }
    }

    /* JADX INFO: Access modifiers changed from: package-private */
    public static org.tensorflow.lite.DataType fromC(int c) {
        switch (c) {
            case org.tensorflow.lite.nnapi.NnApiDelegate.Options.EXECUTION_PREFERENCE_FAST_SINGLE_ANSWER /* 1 */:
                return org.tensorflow.lite.DataType.FLOAT32;
            case org.tensorflow.lite.nnapi.NnApiDelegate.Options.EXECUTION_PREFERENCE_SUSTAINED_SPEED /* 2 */:
                return org.tensorflow.lite.DataType.INT32;
            case 3:
                return org.tensorflow.lite.DataType.UINT8;
            case 4:
                return org.tensorflow.lite.DataType.INT64;
            case 5:
                return org.tensorflow.lite.DataType.STRING;
            case 6:
                return org.tensorflow.lite.DataType.BOOL;
            case 7:
                return org.tensorflow.lite.DataType.INT16;
            case 8:
            default:
                throw new java.lang.IllegalArgumentException("DataType error: DataType " + c + " is not recognized in Java.");
            case 9:
                return org.tensorflow.lite.DataType.INT8;
        }
    }
}
