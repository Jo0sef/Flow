package org.tensorflow.lite;
/* JADX INFO: Access modifiers changed from: package-private */
/* loaded from: classes.dex */
public class NativeInterpreterWrapper implements java.lang.AutoCloseable {
    private static final int ERROR_BUFFER_SIZE = 512;
    private long cancellationFlagHandle;
    private final java.util.List<org.tensorflow.lite.Delegate> delegates;
    long errorHandle;
    private long inferenceDurationNanoseconds;
    private org.tensorflow.lite.TensorImpl[] inputTensors;
    private java.util.Map<java.lang.String, java.lang.Integer> inputsIndexes;
    long interpreterHandle;
    private boolean isMemoryAllocated;
    private java.nio.ByteBuffer modelByteBuffer;
    private long modelHandle;
    private boolean originalGraphHasUnresolvedFlexOp;
    private org.tensorflow.lite.TensorImpl[] outputTensors;
    private java.util.Map<java.lang.String, java.lang.Integer> outputsIndexes;
    private final java.util.List<java.lang.AutoCloseable> ownedDelegates;
    private java.util.Map<java.lang.String, org.tensorflow.lite.NativeSignatureRunnerWrapper> signatureRunnerMap;
    private java.util.Map<java.lang.Integer, java.lang.Integer> tensorToInputsIndexes;
    private java.util.Map<java.lang.Integer, java.lang.Integer> tensorToOutputsIndexes;

    private static native long allocateTensors(long interpreterHandle, long errorHandle);

    private static native void allowBufferHandleOutput(long interpreterHandle, boolean allow);

    private static native void allowFp16PrecisionForFp32(long interpreterHandle, boolean allow);

    private static native long createCancellationFlag(long interpreterHandle);

    private static native long createErrorReporter(int size);

    private static native long createInterpreter(long modelHandle, long errorHandle, int numThreads, boolean useXnnpack, java.util.List<java.lang.Long> delegateHandles);

    private static native long createModel(java.lang.String modelPathOrBuffer, long errorHandle);

    private static native long createModelWithBuffer(java.nio.ByteBuffer modelBuffer, long errorHandle);

    private static native void delete(long errorHandle, long modelHandle, long interpreterHandle);

    private static native long deleteCancellationFlag(long cancellationFlagHandle);

    private static native int getExecutionPlanLength(long interpreterHandle);

    private static native int getInputCount(long interpreterHandle);

    private static native java.lang.String[] getInputNames(long interpreterHandle);

    private static native int getInputTensorIndex(long interpreterHandle, int inputIdx);

    private static native int getOutputCount(long interpreterHandle);

    private static native int getOutputDataType(long interpreterHandle, int outputIdx);

    private static native java.lang.String[] getOutputNames(long interpreterHandle);

    private static native int getOutputTensorIndex(long interpreterHandle, int outputIdx);

    private static native java.lang.String[] getSignatureKeys(long interpreterHandle);

    private static native boolean hasUnresolvedFlexOp(long interpreterHandle);

    private static native void resetVariableTensors(long interpreterHandle, long errorHandle);

    private static native boolean resizeInput(long interpreterHandle, long errorHandle, int inputIdx, int[] dims, boolean strict);

    private static native void run(long interpreterHandle, long errorHandle);

    private static native void setCancelled(long interpreterHandle, long cancellationFlagHandle, boolean value);

    /* JADX INFO: Access modifiers changed from: package-private */
    public NativeInterpreterWrapper(java.lang.String modelPath) {
        this(modelPath, (org.tensorflow.lite.InterpreterImpl.Options) null);
    }

    /* JADX INFO: Access modifiers changed from: package-private */
    public NativeInterpreterWrapper(java.nio.ByteBuffer byteBuffer) {
        this(byteBuffer, (org.tensorflow.lite.InterpreterImpl.Options) null);
    }

    /* JADX INFO: Access modifiers changed from: package-private */
    public NativeInterpreterWrapper(java.lang.String modelPath, org.tensorflow.lite.InterpreterImpl.Options options) {
        this.cancellationFlagHandle = 0L;
        this.inferenceDurationNanoseconds = -1L;
        this.isMemoryAllocated = false;
        this.originalGraphHasUnresolvedFlexOp = false;
        this.delegates = new java.util.ArrayList();
        this.ownedDelegates = new java.util.ArrayList();
        org.tensorflow.lite.TensorFlowLite.init();
        long createErrorReporter = createErrorReporter(ERROR_BUFFER_SIZE);
        init(createErrorReporter, createModel(modelPath, createErrorReporter), options);
    }

    /* JADX INFO: Access modifiers changed from: package-private */
    public NativeInterpreterWrapper(java.nio.ByteBuffer buffer, org.tensorflow.lite.InterpreterImpl.Options options) {
        this.cancellationFlagHandle = 0L;
        this.inferenceDurationNanoseconds = -1L;
        this.isMemoryAllocated = false;
        this.originalGraphHasUnresolvedFlexOp = false;
        this.delegates = new java.util.ArrayList();
        this.ownedDelegates = new java.util.ArrayList();
        org.tensorflow.lite.TensorFlowLite.init();
        if (buffer == null || (!(buffer instanceof java.nio.MappedByteBuffer) && (!buffer.isDirect() || buffer.order() != java.nio.ByteOrder.nativeOrder()))) {
            throw new java.lang.IllegalArgumentException("Model ByteBuffer should be either a MappedByteBuffer of the model file, or a direct ByteBuffer using ByteOrder.nativeOrder() which contains bytes of model content.");
        }
        this.modelByteBuffer = buffer;
        long createErrorReporter = createErrorReporter(ERROR_BUFFER_SIZE);
        init(createErrorReporter, createModelWithBuffer(this.modelByteBuffer, createErrorReporter), options);
    }

    private void init(long errorHandle, long modelHandle, org.tensorflow.lite.InterpreterImpl.Options options) {
        if (options == null) {
            options = new org.tensorflow.lite.InterpreterImpl.Options();
        }
        this.errorHandle = errorHandle;
        this.modelHandle = modelHandle;
        java.util.ArrayList arrayList = new java.util.ArrayList();
        boolean booleanValue = options.useXNNPACK != null ? options.useXNNPACK.booleanValue() : true;
        long createInterpreter = createInterpreter(modelHandle, errorHandle, options.getNumThreads(), booleanValue, arrayList);
        this.interpreterHandle = createInterpreter;
        this.originalGraphHasUnresolvedFlexOp = hasUnresolvedFlexOp(createInterpreter);
        addDelegates(options);
        initDelegatesWithInterpreterFactory();
        arrayList.ensureCapacity(this.delegates.size());
        for (org.tensorflow.lite.Delegate delegate : this.delegates) {
            arrayList.add(java.lang.Long.valueOf(delegate.getNativeHandle()));
        }
        if (!arrayList.isEmpty()) {
            delete(0L, 0L, this.interpreterHandle);
            this.interpreterHandle = createInterpreter(modelHandle, errorHandle, options.getNumThreads(), booleanValue, arrayList);
        }
        if (options.allowFp16PrecisionForFp32 != null) {
            allowFp16PrecisionForFp32(this.interpreterHandle, options.allowFp16PrecisionForFp32.booleanValue());
        }
        if (options.allowBufferHandleOutput != null) {
            allowBufferHandleOutput(this.interpreterHandle, options.allowBufferHandleOutput.booleanValue());
        }
        if (options.isCancellable()) {
            this.cancellationFlagHandle = createCancellationFlag(this.interpreterHandle);
        }
        this.inputTensors = new org.tensorflow.lite.TensorImpl[getInputCount(this.interpreterHandle)];
        this.outputTensors = new org.tensorflow.lite.TensorImpl[getOutputCount(this.interpreterHandle)];
        if (options.allowFp16PrecisionForFp32 != null) {
            allowFp16PrecisionForFp32(this.interpreterHandle, options.allowFp16PrecisionForFp32.booleanValue());
        }
        if (options.allowBufferHandleOutput != null) {
            allowBufferHandleOutput(this.interpreterHandle, options.allowBufferHandleOutput.booleanValue());
        }
        allocateTensors(this.interpreterHandle, errorHandle);
        this.isMemoryAllocated = true;
    }

    @Override // java.lang.AutoCloseable
    public void close() {
        int i = 0;
        while (true) {
            org.tensorflow.lite.TensorImpl[] tensorImplArr = this.inputTensors;
            if (i >= tensorImplArr.length) {
                break;
            }
            org.tensorflow.lite.TensorImpl tensorImpl = tensorImplArr[i];
            if (tensorImpl != null) {
                tensorImpl.close();
                this.inputTensors[i] = null;
            }
            i++;
        }
        int i2 = 0;
        while (true) {
            org.tensorflow.lite.TensorImpl[] tensorImplArr2 = this.outputTensors;
            if (i2 >= tensorImplArr2.length) {
                break;
            }
            org.tensorflow.lite.TensorImpl tensorImpl2 = tensorImplArr2[i2];
            if (tensorImpl2 != null) {
                tensorImpl2.close();
                this.outputTensors[i2] = null;
            }
            i2++;
        }
        delete(this.errorHandle, this.modelHandle, this.interpreterHandle);
        deleteCancellationFlag(this.cancellationFlagHandle);
        this.errorHandle = 0L;
        this.modelHandle = 0L;
        this.interpreterHandle = 0L;
        this.cancellationFlagHandle = 0L;
        this.modelByteBuffer = null;
        this.inputsIndexes = null;
        this.outputsIndexes = null;
        this.isMemoryAllocated = false;
        this.delegates.clear();
        for (java.lang.AutoCloseable autoCloseable : this.ownedDelegates) {
            try {
                autoCloseable.close();
            } catch (java.lang.Exception e) {
                java.lang.System.err.println("Failed to close flex delegate: " + e);
            }
        }
        this.ownedDelegates.clear();
    }

    public void runSignature(java.util.Map<java.lang.String, java.lang.Object> inputs, java.util.Map<java.lang.String, java.lang.Object> outputs, java.lang.String signatureKey) {
        this.inferenceDurationNanoseconds = -1L;
        if (inputs == null || inputs.isEmpty()) {
            throw new java.lang.IllegalArgumentException("Input error: Inputs should not be null or empty.");
        }
        if (outputs == null) {
            throw new java.lang.IllegalArgumentException("Input error: Outputs should not be null.");
        }
        org.tensorflow.lite.NativeSignatureRunnerWrapper signatureRunnerWrapper = getSignatureRunnerWrapper(signatureKey);
        if (signatureRunnerWrapper.getSubgraphIndex() == 0) {
            initTensorIndexesMaps();
            java.lang.Object[] objArr = new java.lang.Object[inputs.size()];
            for (java.util.Map.Entry<java.lang.String, java.lang.Object> entry : inputs.entrySet()) {
                objArr[signatureRunnerWrapper.getInputIndex(entry.getKey())] = entry.getValue();
            }
            java.util.TreeMap treeMap = new java.util.TreeMap();
            for (java.util.Map.Entry<java.lang.String, java.lang.Object> entry2 : outputs.entrySet()) {
                treeMap.put(java.lang.Integer.valueOf(signatureRunnerWrapper.getOutputIndex(entry2.getKey())), entry2.getValue());
            }
            run(objArr, treeMap);
            return;
        }
        for (java.util.Map.Entry<java.lang.String, java.lang.Object> entry3 : inputs.entrySet()) {
            int[] inputShapeIfDifferent = getInputTensor(entry3.getKey(), signatureKey).getInputShapeIfDifferent(entry3.getValue());
            if (inputShapeIfDifferent != null) {
                signatureRunnerWrapper.resizeInput(entry3.getKey(), inputShapeIfDifferent);
            }
        }
        signatureRunnerWrapper.allocateTensorsIfNeeded();
        for (java.util.Map.Entry<java.lang.String, java.lang.Object> entry4 : inputs.entrySet()) {
            signatureRunnerWrapper.getInputTensor(entry4.getKey()).setTo(entry4.getValue());
        }
        long nanoTime = java.lang.System.nanoTime();
        signatureRunnerWrapper.invoke();
        long nanoTime2 = java.lang.System.nanoTime() - nanoTime;
        for (java.util.Map.Entry<java.lang.String, java.lang.Object> entry5 : outputs.entrySet()) {
            if (entry5.getValue() != null) {
                signatureRunnerWrapper.getOutputTensor(entry5.getKey()).copyTo(entry5.getValue());
            }
        }
        this.inferenceDurationNanoseconds = nanoTime2;
    }

    /* JADX INFO: Access modifiers changed from: package-private */
    public void run(java.lang.Object[] inputs, java.util.Map<java.lang.Integer, java.lang.Object> outputs) {
        this.inferenceDurationNanoseconds = -1L;
        if (inputs == null || inputs.length == 0) {
            throw new java.lang.IllegalArgumentException("Input error: Inputs should not be null or empty.");
        }
        if (outputs == null) {
            throw new java.lang.IllegalArgumentException("Input error: Outputs should not be null.");
        }
        int i = 0;
        for (int i2 = 0; i2 < inputs.length; i2++) {
            int[] inputShapeIfDifferent = getInputTensor(i2).getInputShapeIfDifferent(inputs[i2]);
            if (inputShapeIfDifferent != null) {
                resizeInput(i2, inputShapeIfDifferent);
            }
        }
        boolean allocateTensorsIfNeeded = allocateTensorsIfNeeded();
        for (int i3 = 0; i3 < inputs.length; i3++) {
            getInputTensor(i3).setTo(inputs[i3]);
        }
        long nanoTime = java.lang.System.nanoTime();
        run(this.interpreterHandle, this.errorHandle);
        long nanoTime2 = java.lang.System.nanoTime() - nanoTime;
        if (allocateTensorsIfNeeded) {
            while (true) {
                org.tensorflow.lite.TensorImpl[] tensorImplArr = this.outputTensors;
                if (i >= tensorImplArr.length) {
                    break;
                }
                org.tensorflow.lite.TensorImpl tensorImpl = tensorImplArr[i];
                if (tensorImpl != null) {
                    tensorImpl.refreshShape();
                }
                i++;
            }
        }
        for (java.util.Map.Entry<java.lang.Integer, java.lang.Object> entry : outputs.entrySet()) {
            if (entry.getValue() != null) {
                getOutputTensor(entry.getKey().intValue()).copyTo(entry.getValue());
            }
        }
        this.inferenceDurationNanoseconds = nanoTime2;
    }

    void resizeInput(int idx, int[] dims) {
        resizeInput(idx, dims, false);
    }

    /* JADX INFO: Access modifiers changed from: package-private */
    public void resizeInput(int idx, int[] dims, boolean strict) {
        if (resizeInput(this.interpreterHandle, this.errorHandle, idx, dims, strict)) {
            this.isMemoryAllocated = false;
            org.tensorflow.lite.TensorImpl tensorImpl = this.inputTensors[idx];
            if (tensorImpl != null) {
                tensorImpl.refreshShape();
            }
        }
    }

    /* JADX INFO: Access modifiers changed from: package-private */
    public void allocateTensors() {
        allocateTensorsIfNeeded();
    }

    private boolean allocateTensorsIfNeeded() {
        int i = 0;
        if (this.isMemoryAllocated) {
            return false;
        }
        this.isMemoryAllocated = true;
        allocateTensors(this.interpreterHandle, this.errorHandle);
        while (true) {
            org.tensorflow.lite.TensorImpl[] tensorImplArr = this.outputTensors;
            if (i >= tensorImplArr.length) {
                return true;
            }
            org.tensorflow.lite.TensorImpl tensorImpl = tensorImplArr[i];
            if (tensorImpl != null) {
                tensorImpl.refreshShape();
            }
            i++;
        }
    }

    /* JADX INFO: Access modifiers changed from: package-private */
    public int getInputIndex(java.lang.String name) {
        if (this.inputsIndexes == null) {
            java.lang.String[] inputNames = getInputNames(this.interpreterHandle);
            this.inputsIndexes = new java.util.HashMap();
            if (inputNames != null) {
                for (int i = 0; i < inputNames.length; i++) {
                    this.inputsIndexes.put(inputNames[i], java.lang.Integer.valueOf(i));
                }
            }
        }
        if (this.inputsIndexes.containsKey(name)) {
            return this.inputsIndexes.get(name).intValue();
        }
        throw new java.lang.IllegalArgumentException(java.lang.String.format("Input error: '%s' is not a valid name for any input. Names of inputs and their indexes are %s", name, this.inputsIndexes));
    }

    private void initTensorIndexesMaps() {
        if (this.tensorToInputsIndexes != null) {
            return;
        }
        this.tensorToInputsIndexes = new java.util.HashMap();
        this.tensorToOutputsIndexes = new java.util.HashMap();
        int inputTensorCount = getInputTensorCount();
        for (int i = 0; i < inputTensorCount; i++) {
            this.tensorToInputsIndexes.put(java.lang.Integer.valueOf(getInputTensorIndex(this.interpreterHandle, i)), java.lang.Integer.valueOf(i));
        }
        int outputTensorCount = getOutputTensorCount();
        for (int i2 = 0; i2 < outputTensorCount; i2++) {
            this.tensorToOutputsIndexes.put(java.lang.Integer.valueOf(getOutputTensorIndex(this.interpreterHandle, i2)), java.lang.Integer.valueOf(i2));
        }
    }

    /* JADX INFO: Access modifiers changed from: package-private */
    public int getOutputIndex(java.lang.String name) {
        if (this.outputsIndexes == null) {
            java.lang.String[] outputNames = getOutputNames(this.interpreterHandle);
            this.outputsIndexes = new java.util.HashMap();
            if (outputNames != null) {
                for (int i = 0; i < outputNames.length; i++) {
                    this.outputsIndexes.put(outputNames[i], java.lang.Integer.valueOf(i));
                }
            }
        }
        if (this.outputsIndexes.containsKey(name)) {
            return this.outputsIndexes.get(name).intValue();
        }
        throw new java.lang.IllegalArgumentException(java.lang.String.format("Input error: '%s' is not a valid name for any output. Names of outputs and their indexes are %s", name, this.outputsIndexes));
    }

    /* JADX INFO: Access modifiers changed from: package-private */
    public java.lang.Long getLastNativeInferenceDurationNanoseconds() {
        long j = this.inferenceDurationNanoseconds;
        if (j < 0) {
            return null;
        }
        return java.lang.Long.valueOf(j);
    }

    /* JADX INFO: Access modifiers changed from: package-private */
    public int getInputTensorCount() {
        return this.inputTensors.length;
    }

    /* JADX INFO: Access modifiers changed from: package-private */
    public org.tensorflow.lite.TensorImpl getInputTensor(int index) {
        if (index >= 0) {
            org.tensorflow.lite.TensorImpl[] tensorImplArr = this.inputTensors;
            if (index < tensorImplArr.length) {
                org.tensorflow.lite.TensorImpl tensorImpl = tensorImplArr[index];
                if (tensorImpl == null) {
                    long j = this.interpreterHandle;
                    org.tensorflow.lite.TensorImpl fromIndex = org.tensorflow.lite.TensorImpl.fromIndex(j, getInputTensorIndex(j, index));
                    tensorImplArr[index] = fromIndex;
                    return fromIndex;
                }
                return tensorImpl;
            }
        }
        throw new java.lang.IllegalArgumentException("Invalid input Tensor index: " + index);
    }

    /* JADX INFO: Access modifiers changed from: package-private */
    public org.tensorflow.lite.TensorImpl getInputTensor(java.lang.String inputName, java.lang.String signatureKey) {
        if (inputName == null) {
            throw new java.lang.IllegalArgumentException("Invalid input tensor name provided (null)");
        }
        org.tensorflow.lite.NativeSignatureRunnerWrapper signatureRunnerWrapper = getSignatureRunnerWrapper(signatureKey);
        if (signatureRunnerWrapper.getSubgraphIndex() > 0) {
            return signatureRunnerWrapper.getInputTensor(inputName);
        }
        return getInputTensor(signatureRunnerWrapper.getInputIndex(inputName));
    }

    public java.lang.String[] getSignatureKeys() {
        return getSignatureKeys(this.interpreterHandle);
    }

    /* JADX INFO: Access modifiers changed from: package-private */
    public java.lang.String[] getSignatureInputs(java.lang.String signatureKey) {
        return getSignatureRunnerWrapper(signatureKey).inputNames();
    }

    /* JADX INFO: Access modifiers changed from: package-private */
    public java.lang.String[] getSignatureOutputs(java.lang.String signatureKey) {
        return getSignatureRunnerWrapper(signatureKey).outputNames();
    }

    /* JADX INFO: Access modifiers changed from: package-private */
    public int getOutputTensorCount() {
        return this.outputTensors.length;
    }

    /* JADX INFO: Access modifiers changed from: package-private */
    public org.tensorflow.lite.TensorImpl getOutputTensor(int index) {
        if (index >= 0) {
            org.tensorflow.lite.TensorImpl[] tensorImplArr = this.outputTensors;
            if (index < tensorImplArr.length) {
                org.tensorflow.lite.TensorImpl tensorImpl = tensorImplArr[index];
                if (tensorImpl == null) {
                    long j = this.interpreterHandle;
                    org.tensorflow.lite.TensorImpl fromIndex = org.tensorflow.lite.TensorImpl.fromIndex(j, getOutputTensorIndex(j, index));
                    tensorImplArr[index] = fromIndex;
                    return fromIndex;
                }
                return tensorImpl;
            }
        }
        throw new java.lang.IllegalArgumentException("Invalid output Tensor index: " + index);
    }

    /* JADX INFO: Access modifiers changed from: package-private */
    public org.tensorflow.lite.TensorImpl getOutputTensor(java.lang.String outputName, java.lang.String signatureKey) {
        if (outputName == null) {
            throw new java.lang.IllegalArgumentException("Invalid output tensor name provided (null)");
        }
        org.tensorflow.lite.NativeSignatureRunnerWrapper signatureRunnerWrapper = getSignatureRunnerWrapper(signatureKey);
        if (signatureRunnerWrapper.getSubgraphIndex() > 0) {
            return signatureRunnerWrapper.getOutputTensor(outputName);
        }
        return getOutputTensor(signatureRunnerWrapper.getOutputIndex(outputName));
    }

    /* JADX INFO: Access modifiers changed from: package-private */
    public int getExecutionPlanLength() {
        return getExecutionPlanLength(this.interpreterHandle);
    }

    /* JADX INFO: Access modifiers changed from: package-private */
    public void setCancelled(boolean value) {
        long j = this.cancellationFlagHandle;
        if (j == 0) {
            throw new java.lang.IllegalStateException("Cannot cancel the inference. Have you called InterpreterApi.Options.setCancellable?");
        }
        setCancelled(this.interpreterHandle, j, value);
    }

    private void addDelegates(org.tensorflow.lite.InterpreterImpl.Options options) {
        org.tensorflow.lite.Delegate maybeCreateFlexDelegate;
        if (this.originalGraphHasUnresolvedFlexOp && (maybeCreateFlexDelegate = maybeCreateFlexDelegate(options.getDelegates())) != null) {
            this.ownedDelegates.add((java.lang.AutoCloseable) maybeCreateFlexDelegate);
            this.delegates.add(maybeCreateFlexDelegate);
        }
        this.delegates.addAll(options.getDelegates());
        if (options.getUseNNAPI()) {
            org.tensorflow.lite.nnapi.NnApiDelegate nnApiDelegate = new org.tensorflow.lite.nnapi.NnApiDelegate();
            this.ownedDelegates.add(nnApiDelegate);
            this.delegates.add(nnApiDelegate);
        }
    }

    void initDelegatesWithInterpreterFactory() {
        org.tensorflow.lite.InterpreterFactoryImpl interpreterFactoryImpl = new org.tensorflow.lite.InterpreterFactoryImpl();
        for (org.tensorflow.lite.Delegate delegate : this.delegates) {
            if (delegate instanceof org.tensorflow.lite.nnapi.NnApiDelegate) {
                ((org.tensorflow.lite.nnapi.NnApiDelegate) delegate).initWithInterpreterFactoryApi(interpreterFactoryImpl);
            }
        }
    }

    private org.tensorflow.lite.NativeSignatureRunnerWrapper getSignatureRunnerWrapper(java.lang.String signatureKey) {
        if (this.signatureRunnerMap == null) {
            this.signatureRunnerMap = new java.util.HashMap();
        }
        if (!this.signatureRunnerMap.containsKey(signatureKey)) {
            this.signatureRunnerMap.put(signatureKey, new org.tensorflow.lite.NativeSignatureRunnerWrapper(this.interpreterHandle, this.errorHandle, signatureKey));
        }
        return this.signatureRunnerMap.get(signatureKey);
    }

    private static org.tensorflow.lite.Delegate maybeCreateFlexDelegate(java.util.List<org.tensorflow.lite.Delegate> delegates) {
        try {
            java.lang.Class<?> cls = java.lang.Class.forName("org.tensorflow.lite.flex.FlexDelegate");
            for (org.tensorflow.lite.Delegate delegate : delegates) {
                if (cls.isInstance(delegate)) {
                    return null;
                }
            }
            return (org.tensorflow.lite.Delegate) cls.getConstructor(new java.lang.Class[0]).newInstance(new java.lang.Object[0]);
        } catch (java.lang.Exception unused) {
            return null;
        }
    }
}
