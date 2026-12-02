.class final Lcom/jo0sef/flow/Segmenter;
.super Ljava/lang/Object;
.source "Segmenter.java"


# static fields
.field static final N:I = 0x101

.field static final PERSON:I = 0xf


# direct methods
.method constructor <init>()V
    .locals 0

    .line 16
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static cutPerson(Landroid/content/Context;Ljava/io/File;Ljava/io/File;)I
    .locals 23

    const/4 v1, -0x1

    const/4 v2, 0x0

    .line 22
    :try_start_0
    invoke-virtual/range {p0 .. p0}, Landroid/content/Context;->getAssets()Landroid/content/res/AssetManager;

    move-result-object v0

    const-string v3, "deeplab.tflite"

    invoke-virtual {v0, v3}, Landroid/content/res/AssetManager;->open(Ljava/lang/String;)Ljava/io/InputStream;

    move-result-object v3
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_8

    :try_start_1
    new-instance v0, Ljava/io/ByteArrayOutputStream;

    invoke-direct {v0}, Ljava/io/ByteArrayOutputStream;-><init>()V

    const/high16 v4, 0x10000

    new-array v4, v4, [B

    :goto_0
    invoke-virtual {v3, v4}, Ljava/io/InputStream;->read([B)I

    move-result v5

    const/4 v6, 0x0

    if-lez v5, :cond_0

    invoke-virtual {v0, v4, v6, v5}, Ljava/io/ByteArrayOutputStream;->write([BII)V

    goto :goto_0

    :cond_0
    invoke-virtual {v0}, Ljava/io/ByteArrayOutputStream;->toByteArray()[B

    move-result-object v0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_6

    if-eqz v3, :cond_1

    :try_start_2
    invoke-virtual {v3}, Ljava/io/InputStream;->close()V

    .line 23
    :cond_1
    array-length v3, v0

    invoke-static {v3}, Ljava/nio/ByteBuffer;->allocateDirect(I)Ljava/nio/ByteBuffer;

    move-result-object v3

    invoke-static {}, Ljava/nio/ByteOrder;->nativeOrder()Ljava/nio/ByteOrder;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/nio/ByteBuffer;->order(Ljava/nio/ByteOrder;)Ljava/nio/ByteBuffer;

    move-result-object v3

    invoke-virtual {v3, v0}, Ljava/nio/ByteBuffer;->put([B)Ljava/nio/ByteBuffer;

    invoke-virtual {v3}, Ljava/nio/ByteBuffer;->rewind()Ljava/nio/Buffer;

    .line 24
    new-instance v0, Lorg/tensorflow/lite/Interpreter$Options;

    invoke-direct {v0}, Lorg/tensorflow/lite/Interpreter$Options;-><init>()V

    const/4 v4, 0x2

    invoke-virtual {v0, v4}, Lorg/tensorflow/lite/Interpreter$Options;->setNumThreads(I)Lorg/tensorflow/lite/Interpreter$Options;

    new-instance v4, Lorg/tensorflow/lite/Interpreter;

    invoke-direct {v4, v3, v0}, Lorg/tensorflow/lite/Interpreter;-><init>(Ljava/nio/ByteBuffer;Lorg/tensorflow/lite/Interpreter$Options;)V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_8

    const/16 v0, 0x640

    move-object/from16 v2, p1

    .line 25
    :try_start_3
    invoke-static {v2, v0}, Lcom/jo0sef/flow/Thumbs;->decodeFile(Ljava/io/File;I)Landroid/graphics/Bitmap;

    move-result-object v0
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_5

    if-nez v0, :cond_2

    .line 52
    :try_start_4
    invoke-virtual {v4}, Lorg/tensorflow/lite/Interpreter;->close()V
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_0

    :catchall_0
    return v1

    .line 26
    :cond_2
    :try_start_5
    sget-object v2, Landroid/graphics/Bitmap$Config;->ARGB_8888:Landroid/graphics/Bitmap$Config;

    const/4 v3, 0x1

    invoke-virtual {v0, v2, v3}, Landroid/graphics/Bitmap;->copy(Landroid/graphics/Bitmap$Config;Z)Landroid/graphics/Bitmap;

    move-result-object v0

    invoke-virtual {v0, v3}, Landroid/graphics/Bitmap;->setHasAlpha(Z)V

    invoke-virtual {v0}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v2

    invoke-virtual {v0}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v5

    const/16 v15, 0x101

    .line 27
    invoke-static {v0, v15, v15, v3}, Landroid/graphics/Bitmap;->createScaledBitmap(Landroid/graphics/Bitmap;IIZ)Landroid/graphics/Bitmap;

    move-result-object v7

    const v14, 0x10201

    new-array v13, v14, [I

    const/4 v9, 0x0

    const/16 v10, 0x101

    const/4 v11, 0x0

    const/4 v12, 0x0

    const/16 v16, 0x101

    const/16 v17, 0x101

    move-object v8, v13

    move-object/from16 v18, v13

    move/from16 v13, v16

    move v1, v14

    move/from16 v14, v17

    invoke-virtual/range {v7 .. v14}, Landroid/graphics/Bitmap;->getPixels([IIIIIII)V

    const v7, 0xc180c

    .line 28
    invoke-static {v7}, Ljava/nio/ByteBuffer;->allocateDirect(I)Ljava/nio/ByteBuffer;

    move-result-object v7

    invoke-static {}, Ljava/nio/ByteOrder;->nativeOrder()Ljava/nio/ByteOrder;

    move-result-object v8

    invoke-virtual {v7, v8}, Ljava/nio/ByteBuffer;->order(Ljava/nio/ByteOrder;)Ljava/nio/ByteBuffer;

    move-result-object v7

    move v8, v6

    :goto_1
    const/high16 v14, 0x3f800000    # 1.0f

    if-ge v8, v1, :cond_3

    .line 29
    aget v9, v18, v8

    shr-int/lit8 v10, v9, 0x10

    and-int/lit16 v10, v10, 0xff

    int-to-float v10, v10

    const/high16 v11, 0x42ff0000    # 127.5f

    div-float/2addr v10, v11

    sub-float/2addr v10, v14

    invoke-virtual {v7, v10}, Ljava/nio/ByteBuffer;->putFloat(F)Ljava/nio/ByteBuffer;

    shr-int/lit8 v10, v9, 0x8

    and-int/lit16 v10, v10, 0xff

    int-to-float v10, v10

    div-float/2addr v10, v11

    sub-float/2addr v10, v14

    invoke-virtual {v7, v10}, Ljava/nio/ByteBuffer;->putFloat(F)Ljava/nio/ByteBuffer;

    and-int/lit16 v9, v9, 0xff

    int-to-float v9, v9

    div-float/2addr v9, v11

    sub-float/2addr v9, v14

    invoke-virtual {v7, v9}, Ljava/nio/ByteBuffer;->putFloat(F)Ljava/nio/ByteBuffer;

    add-int/lit8 v8, v8, 0x1

    goto :goto_1

    .line 30
    :cond_3
    invoke-virtual {v7}, Ljava/nio/ByteBuffer;->rewind()Ljava/nio/Buffer;

    const/16 v8, 0x15

    .line 31
    filled-new-array {v3, v15, v15, v8}, [I

    move-result-object v9

    sget-object v10, Ljava/lang/Float;->TYPE:Ljava/lang/Class;

    invoke-static {v10, v9}, Ljava/lang/reflect/Array;->newInstance(Ljava/lang/Class;[I)Ljava/lang/Object;

    move-result-object v9

    check-cast v9, [[[[F

    invoke-virtual {v4, v7, v9}, Lorg/tensorflow/lite/Interpreter;->run(Ljava/lang/Object;Ljava/lang/Object;)V

    new-array v1, v1, [F

    move v7, v6

    move v10, v7

    const/4 v11, 0x0

    :goto_2
    const/high16 v17, 0x3f000000    # 0.5f

    if-ge v7, v15, :cond_b

    move v12, v6

    :goto_3
    if-ge v12, v15, :cond_a

    .line 34
    aget-object v18, v9, v6

    aget-object v18, v18, v7

    aget-object v18, v18, v12

    aget v19, v18, v6

    :goto_4
    if-ge v3, v8, :cond_5

    aget v20, v18, v3

    cmpl-float v21, v20, v19

    if-lez v21, :cond_4

    move/from16 v19, v20

    :cond_4
    add-int/lit8 v3, v3, 0x1

    goto :goto_4

    :cond_5
    move v3, v6

    const/16 v20, 0x0

    const/16 v21, 0x0

    :goto_5
    if-ge v3, v8, :cond_7

    .line 35
    aget v22, v18, v3

    sub-float v8, v22, v19

    float-to-double v13, v8

    invoke-static {v13, v14}, Ljava/lang/Math;->exp(D)D

    move-result-wide v13

    double-to-float v8, v13

    add-float v21, v21, v8

    const/16 v13, 0xf

    if-ne v3, v13, :cond_6

    move/from16 v20, v8

    :cond_6
    add-int/lit8 v3, v3, 0x1

    const/16 v8, 0x15

    const/high16 v14, 0x3f800000    # 1.0f

    goto :goto_5

    :cond_7
    div-float v20, v20, v21

    mul-int/lit16 v3, v7, 0x101

    add-int/2addr v3, v12

    .line 36
    aput v20, v1, v3
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_5

    cmpl-float v3, v20, v11

    if-lez v3, :cond_8

    move/from16 v11, v20

    :cond_8
    cmpl-float v3, v20, v17

    if-lez v3, :cond_9

    add-int/lit8 v10, v10, 0x1

    :cond_9
    add-int/lit8 v12, v12, 0x1

    const/4 v3, 0x1

    const/16 v8, 0x15

    const/high16 v14, 0x3f800000    # 1.0f

    goto :goto_3

    :cond_a
    add-int/lit8 v7, v7, 0x1

    const/4 v3, 0x1

    const/16 v8, 0x15

    const/high16 v14, 0x3f800000    # 1.0f

    goto :goto_2

    :cond_b
    int-to-float v3, v10

    const v7, 0x43841917

    cmpg-float v3, v3, v7

    if-gez v3, :cond_c

    .line 52
    :try_start_6
    invoke-virtual {v4}, Lorg/tensorflow/lite/Interpreter;->close()V
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_1

    :catchall_1
    return v6

    :cond_c
    mul-int v3, v2, v5

    .line 39
    :try_start_7
    new-array v3, v3, [I

    const/4 v9, 0x0

    const/4 v11, 0x0

    const/4 v12, 0x0

    move-object v7, v0

    move-object v8, v3

    move v10, v2

    const/4 v14, 0x0

    move v13, v2

    const/high16 v15, 0x3f800000    # 1.0f

    move v14, v5

    invoke-virtual/range {v7 .. v14}, Landroid/graphics/Bitmap;->getPixels([IIIIIII)V

    move v7, v6

    :goto_6
    if-ge v7, v5, :cond_e

    int-to-float v8, v7

    add-float v8, v8, v17

    const v9, 0x43808000    # 257.0f

    mul-float/2addr v8, v9

    int-to-float v10, v5

    div-float/2addr v8, v10

    sub-float v8, v8, v17

    float-to-double v10, v8

    .line 41
    invoke-static {v10, v11}, Ljava/lang/Math;->floor(D)D

    move-result-wide v10

    double-to-int v10, v10

    const/16 v11, 0x100

    invoke-static {v11, v10}, Ljava/lang/Math;->min(II)I

    move-result v10

    invoke-static {v6, v10}, Ljava/lang/Math;->max(II)I

    move-result v10

    add-int/lit8 v12, v10, 0x1

    invoke-static {v11, v12}, Ljava/lang/Math;->min(II)I

    move-result v12

    int-to-float v13, v10

    sub-float/2addr v8, v13

    invoke-static {v15, v8}, Ljava/lang/Math;->min(FF)F

    move-result v8

    const/4 v13, 0x0

    invoke-static {v13, v8}, Ljava/lang/Math;->max(FF)F

    move-result v8

    move v13, v6

    :goto_7
    if-ge v13, v2, :cond_d

    int-to-float v14, v13

    add-float v14, v14, v17

    mul-float/2addr v14, v9

    int-to-float v9, v2

    div-float/2addr v14, v9

    sub-float v14, v14, v17

    move/from16 v19, v7

    float-to-double v6, v14

    .line 43
    invoke-static {v6, v7}, Ljava/lang/Math;->floor(D)D

    move-result-wide v6

    double-to-int v6, v6

    invoke-static {v11, v6}, Ljava/lang/Math;->min(II)I

    move-result v6

    const/4 v7, 0x0

    invoke-static {v7, v6}, Ljava/lang/Math;->max(II)I

    move-result v6

    add-int/lit8 v9, v6, 0x1

    invoke-static {v11, v9}, Ljava/lang/Math;->min(II)I

    move-result v9

    int-to-float v7, v6

    sub-float/2addr v14, v7

    invoke-static {v15, v14}, Ljava/lang/Math;->min(FF)F

    move-result v7

    const/4 v14, 0x0

    invoke-static {v14, v7}, Ljava/lang/Math;->max(FF)F

    move-result v7

    mul-int/lit16 v14, v10, 0x101

    add-int v21, v14, v6

    .line 44
    aget v21, v1, v21

    sub-float v22, v15, v7

    mul-float v21, v21, v22

    add-int/2addr v14, v9

    aget v14, v1, v14

    mul-float/2addr v14, v7

    add-float v21, v21, v14

    const/16 v14, 0x101

    mul-int/lit16 v11, v12, 0x101

    add-int/2addr v6, v11

    aget v6, v1, v6

    mul-float v6, v6, v22

    add-int/2addr v11, v9

    aget v9, v1, v11

    mul-float/2addr v9, v7

    add-float/2addr v6, v9

    sub-float v7, v15, v8

    mul-float v21, v21, v7

    mul-float/2addr v6, v8

    add-float v21, v21, v6

    const v6, 0x3eb33333    # 0.35f

    sub-float v21, v21, v6

    const v6, 0x3e99999a    # 0.3f

    div-float v6, v21, v6

    .line 45
    invoke-static {v15, v6}, Ljava/lang/Math;->min(FF)F

    move-result v6

    const/4 v7, 0x0

    invoke-static {v7, v6}, Ljava/lang/Math;->max(FF)F

    move-result v6

    mul-float v9, v6, v6

    const/high16 v11, 0x40000000    # 2.0f

    mul-float/2addr v6, v11

    const/high16 v11, 0x40400000    # 3.0f

    sub-float/2addr v11, v6

    mul-float/2addr v9, v11

    mul-int v6, v19, v2

    add-int/2addr v6, v13

    .line 46
    aget v11, v3, v6

    ushr-int/lit8 v7, v11, 0x18

    int-to-float v7, v7

    const/high16 v21, 0x437f0000    # 255.0f

    div-float v7, v7, v21

    mul-float/2addr v7, v9

    mul-float v7, v7, v21

    float-to-int v7, v7

    shl-int/lit8 v7, v7, 0x18

    const v9, 0xffffff

    and-int/2addr v9, v11

    or-int/2addr v7, v9

    aput v7, v3, v6

    add-int/lit8 v13, v13, 0x1

    move/from16 v7, v19

    const/4 v6, 0x0

    const v9, 0x43808000    # 257.0f

    const/16 v11, 0x100

    goto/16 :goto_7

    :cond_d
    move/from16 v19, v7

    const/16 v14, 0x101

    add-int/lit8 v7, v19, 0x1

    const/4 v6, 0x0

    goto/16 :goto_6

    :cond_e
    const/4 v9, 0x0

    const/4 v11, 0x0

    const/4 v12, 0x0

    move-object v7, v0

    move-object v8, v3

    move v10, v2

    move v13, v2

    move v14, v5

    .line 49
    invoke-virtual/range {v7 .. v14}, Landroid/graphics/Bitmap;->setPixels([IIIIIII)V

    .line 50
    new-instance v1, Ljava/io/FileOutputStream;

    move-object/from16 v2, p2

    invoke-direct {v1, v2}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;)V
    :try_end_7
    .catchall {:try_start_7 .. :try_end_7} :catchall_5

    :try_start_8
    sget-object v2, Landroid/graphics/Bitmap$CompressFormat;->PNG:Landroid/graphics/Bitmap$CompressFormat;

    const/16 v3, 0x64

    invoke-virtual {v0, v2, v3, v1}, Landroid/graphics/Bitmap;->compress(Landroid/graphics/Bitmap$CompressFormat;ILjava/io/OutputStream;)Z

    move-result v0
    :try_end_8
    .catchall {:try_start_8 .. :try_end_8} :catchall_3

    if-eqz v0, :cond_f

    const/4 v3, 0x1

    goto :goto_8

    :cond_f
    const/4 v3, -0x1

    :goto_8
    :try_start_9
    invoke-virtual {v1}, Ljava/io/FileOutputStream;->close()V
    :try_end_9
    .catchall {:try_start_9 .. :try_end_9} :catchall_5

    .line 52
    :try_start_a
    invoke-virtual {v4}, Lorg/tensorflow/lite/Interpreter;->close()V
    :try_end_a
    .catchall {:try_start_a .. :try_end_a} :catchall_2

    :catchall_2
    return v3

    :catchall_3
    move-exception v0

    move-object v2, v0

    .line 50
    :try_start_b
    invoke-virtual {v1}, Ljava/io/FileOutputStream;->close()V
    :try_end_b
    .catchall {:try_start_b .. :try_end_b} :catchall_4

    goto :goto_9

    :catchall_4
    move-exception v0

    move-object v1, v0

    :try_start_c
    invoke-virtual {v2, v1}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :goto_9
    throw v2
    :try_end_c
    .catchall {:try_start_c .. :try_end_c} :catchall_5

    :catchall_5
    move-object v2, v4

    goto :goto_b

    :catchall_6
    move-exception v0

    move-object v1, v0

    if-eqz v3, :cond_10

    .line 22
    :try_start_d
    invoke-virtual {v3}, Ljava/io/InputStream;->close()V
    :try_end_d
    .catchall {:try_start_d .. :try_end_d} :catchall_7

    goto :goto_a

    :catchall_7
    move-exception v0

    move-object v3, v0

    :try_start_e
    invoke-virtual {v1, v3}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_10
    :goto_a
    throw v1
    :try_end_e
    .catchall {:try_start_e .. :try_end_e} :catchall_8

    :catchall_8
    :goto_b
    if-eqz v2, :cond_11

    .line 52
    :try_start_f
    invoke-virtual {v2}, Lorg/tensorflow/lite/Interpreter;->close()V
    :try_end_f
    .catchall {:try_start_f .. :try_end_f} :catchall_9

    :catchall_9
    :cond_11
    const/4 v1, -0x1

    return v1
.end method
