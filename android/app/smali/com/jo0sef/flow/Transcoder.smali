.class final Lcom/jo0sef/flow/Transcoder;
.super Ljava/lang/Object;
.source "Transcoder.java"


# static fields
.field static final TMO:J = 0x2710L

.field static muxStarted:Z


# direct methods
.method constructor <init>()V
    .locals 0

    .line 13
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static audioToAac(Ljava/lang/String;Ljava/lang/String;)Z
    .locals 38

    move-object/from16 v0, p1

    const-string v1, "mime"

    const-string v2, "audio/mp4a-latm"

    .line 71
    new-instance v3, Landroid/media/MediaExtractor;

    invoke-direct {v3}, Landroid/media/MediaExtractor;-><init>()V

    const/4 v4, 0x0

    const/4 v5, 0x0

    move-object/from16 v6, p0

    .line 73
    :try_start_0
    invoke-virtual {v3, v6}, Landroid/media/MediaExtractor;->setDataSource(Ljava/lang/String;)V

    const-string v7, "audio/"

    invoke-static {v3, v7}, Lcom/jo0sef/flow/Media;->findTrack(Landroid/media/MediaExtractor;Ljava/lang/String;)I

    move-result v7
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_12

    if-gez v7, :cond_0

    .line 107
    invoke-virtual {v3}, Landroid/media/MediaExtractor;->release()V

    sput-boolean v5, Lcom/jo0sef/flow/Transcoder;->muxStarted:Z

    return v5

    .line 73
    :cond_0
    :try_start_1
    invoke-virtual {v3, v7}, Landroid/media/MediaExtractor;->getTrackFormat(I)Landroid/media/MediaFormat;

    move-result-object v8

    .line 74
    invoke-virtual {v8, v1}, Landroid/media/MediaFormat;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v2, v9}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v9
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_12

    if-eqz v9, :cond_1

    :try_start_2
    invoke-virtual {v3}, Landroid/media/MediaExtractor;->release()V

    invoke-static/range {p0 .. p1}, Lcom/jo0sef/flow/Media;->extractAudio(Ljava/lang/String;Ljava/lang/String;)Z

    move-result v0
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    .line 107
    invoke-virtual {v3}, Landroid/media/MediaExtractor;->release()V

    sput-boolean v5, Lcom/jo0sef/flow/Transcoder;->muxStarted:Z

    return v0

    :catchall_0
    move-object/from16 v35, v3

    move-object v2, v4

    move-object v10, v2

    goto/16 :goto_14

    .line 75
    :cond_1
    :try_start_3
    invoke-virtual {v3, v7}, Landroid/media/MediaExtractor;->selectTrack(I)V

    .line 76
    invoke-virtual {v8, v1}, Landroid/media/MediaFormat;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Landroid/media/MediaCodec;->createDecoderByType(Ljava/lang/String;)Landroid/media/MediaCodec;

    move-result-object v1
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_12

    :try_start_4
    invoke-virtual {v1, v8, v4, v4, v5}, Landroid/media/MediaCodec;->configure(Landroid/media/MediaFormat;Landroid/view/Surface;Landroid/media/MediaCrypto;I)V

    invoke-virtual {v1}, Landroid/media/MediaCodec;->start()V

    .line 77
    new-instance v6, Landroid/media/MediaMuxer;

    invoke-direct {v6, v0, v5}, Landroid/media/MediaMuxer;-><init>(Ljava/lang/String;I)V
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_11

    .line 78
    :try_start_5
    new-instance v7, Landroid/media/MediaCodec$BufferInfo;

    invoke-direct {v7}, Landroid/media/MediaCodec$BufferInfo;-><init>()V

    new-instance v8, Landroid/media/MediaCodec$BufferInfo;

    invoke-direct {v8}, Landroid/media/MediaCodec$BufferInfo;-><init>()V
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_10

    const/4 v9, -0x1

    move-object/from16 v19, v4

    move/from16 v17, v5

    move/from16 v18, v17

    move/from16 v20, v18

    move/from16 v21, v20

    move/from16 v22, v21

    move/from16 v23, v22

    move/from16 v24, v23

    move/from16 v16, v9

    :goto_0
    const/4 v15, 0x1

    if-nez v17, :cond_15

    const-wide/16 v13, 0x2710

    if-nez v18, :cond_3

    .line 82
    :try_start_6
    invoke-virtual {v1, v13, v14}, Landroid/media/MediaCodec;->dequeueInputBuffer(J)I

    move-result v10

    if-ltz v10, :cond_3

    invoke-virtual {v1, v10}, Landroid/media/MediaCodec;->getInputBuffer(I)Ljava/nio/ByteBuffer;

    move-result-object v9

    invoke-virtual {v3, v9, v5}, Landroid/media/MediaExtractor;->readSampleData(Ljava/nio/ByteBuffer;I)I

    move-result v12
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_1

    if-gez v12, :cond_2

    const/4 v11, 0x0

    const/4 v12, 0x0

    const-wide/16 v25, 0x0

    const/16 v18, 0x4

    move-object v9, v1

    move-object/from16 p0, v6

    move-wide v5, v13

    move-wide/from16 v13, v25

    move/from16 v15, v18

    :try_start_7
    invoke-virtual/range {v9 .. v15}, Landroid/media/MediaCodec;->queueInputBuffer(IIIJI)V

    const/16 v18, 0x1

    goto :goto_1

    :cond_2
    move-object/from16 p0, v6

    move-wide v5, v13

    const/4 v11, 0x0

    invoke-virtual {v3}, Landroid/media/MediaExtractor;->getSampleTime()J

    move-result-wide v13

    const/4 v15, 0x0

    move-object v9, v1

    invoke-virtual/range {v9 .. v15}, Landroid/media/MediaCodec;->queueInputBuffer(IIIJI)V

    invoke-virtual {v3}, Landroid/media/MediaExtractor;->advance()Z
    :try_end_7
    .catchall {:try_start_7 .. :try_end_7} :catchall_2

    :goto_1
    const/4 v15, 0x1

    goto :goto_2

    :catchall_1
    move-object/from16 p0, v6

    :catchall_2
    move-object/from16 v2, p0

    move-object v4, v1

    move-object/from16 v35, v3

    goto/16 :goto_12

    :cond_3
    move-object/from16 p0, v6

    move-wide v5, v13

    const/4 v15, 0x0

    :goto_2
    if-nez v20, :cond_e

    .line 84
    :try_start_8
    invoke-virtual {v1, v7, v5, v6}, Landroid/media/MediaCodec;->dequeueOutputBuffer(Landroid/media/MediaCodec$BufferInfo;J)I

    move-result v9

    const/4 v10, -0x2

    if-eq v9, v10, :cond_5

    if-ltz v9, :cond_4

    if-nez v19, :cond_4

    goto :goto_3

    :cond_4
    move-object/from16 v10, v19

    move/from16 v11, v23

    move/from16 v12, v24

    const/4 v14, 0x1

    goto :goto_5

    .line 86
    :cond_5
    :goto_3
    invoke-virtual {v1}, Landroid/media/MediaCodec;->getOutputFormat()Landroid/media/MediaFormat;

    move-result-object v10

    const-string v11, "sample-rate"

    invoke-virtual {v10, v11}, Landroid/media/MediaFormat;->getInteger(Ljava/lang/String;)I

    move-result v11

    const-string v12, "channel-count"

    invoke-virtual {v10, v12}, Landroid/media/MediaFormat;->getInteger(Ljava/lang/String;)I

    move-result v10
    :try_end_8
    .catchall {:try_start_8 .. :try_end_8} :catchall_a

    if-nez v19, :cond_6

    .line 87
    :try_start_9
    invoke-static {v2, v11, v10}, Landroid/media/MediaFormat;->createAudioFormat(Ljava/lang/String;II)Landroid/media/MediaFormat;

    move-result-object v12

    const-string v13, "aac-profile"

    const/4 v14, 0x2

    invoke-virtual {v12, v13, v14}, Landroid/media/MediaFormat;->setInteger(Ljava/lang/String;I)V

    const-string v13, "bitrate"

    const v14, 0x1f400

    invoke-virtual {v12, v13, v14}, Landroid/media/MediaFormat;->setInteger(Ljava/lang/String;I)V

    const-string v13, "max-input-size"

    const/high16 v14, 0x10000

    invoke-virtual {v12, v13, v14}, Landroid/media/MediaFormat;->setInteger(Ljava/lang/String;I)V

    invoke-static {v2}, Landroid/media/MediaCodec;->createEncoderByType(Ljava/lang/String;)Landroid/media/MediaCodec;

    move-result-object v13
    :try_end_9
    .catchall {:try_start_9 .. :try_end_9} :catchall_2

    const/4 v14, 0x1

    :try_start_a
    invoke-virtual {v13, v12, v4, v4, v14}, Landroid/media/MediaCodec;->configure(Landroid/media/MediaFormat;Landroid/view/Surface;Landroid/media/MediaCrypto;I)V

    invoke-virtual {v13}, Landroid/media/MediaCodec;->start()V
    :try_end_a
    .catchall {:try_start_a .. :try_end_a} :catchall_3

    move-object/from16 v19, v13

    goto :goto_4

    :catchall_3
    move-object/from16 v2, p0

    move-object v4, v1

    move-object/from16 v35, v3

    move-object v10, v13

    goto/16 :goto_14

    :cond_6
    const/4 v14, 0x1

    :goto_4
    move v12, v10

    move v15, v14

    move-object/from16 v10, v19

    :goto_5
    if-ltz v9, :cond_d

    .line 91
    :try_start_b
    invoke-virtual {v1, v9}, Landroid/media/MediaCodec;->getOutputBuffer(I)Ljava/nio/ByteBuffer;

    move-result-object v13

    iget v15, v7, Landroid/media/MediaCodec$BufferInfo;->flags:I

    and-int/lit8 v15, v15, 0x4

    if-eqz v15, :cond_7

    move v15, v14

    goto :goto_6

    :cond_7
    const/4 v15, 0x0

    :goto_6
    iget v4, v7, Landroid/media/MediaCodec$BufferInfo;->offset:I

    iget v14, v7, Landroid/media/MediaCodec$BufferInfo;->size:I

    :goto_7
    if-lez v14, :cond_a

    move-object/from16 v34, v2

    .line 93
    invoke-virtual {v10, v5, v6}, Landroid/media/MediaCodec;->dequeueInputBuffer(J)I

    move-result v2
    :try_end_b
    .catchall {:try_start_b .. :try_end_b} :catchall_9

    if-gez v2, :cond_8

    :try_start_c
    filled-new-array/range {v16 .. v16}, [I

    move-result-object v2
    :try_end_c
    .catchall {:try_start_c .. :try_end_c} :catchall_4

    move-object/from16 v5, p0

    const/4 v6, 0x0

    :try_start_d
    invoke-static {v10, v5, v8, v2, v6}, Lcom/jo0sef/flow/Transcoder;->drainAudio(Landroid/media/MediaCodec;Landroid/media/MediaMuxer;Landroid/media/MediaCodec$BufferInfo;[IZ)Z
    :try_end_d
    .catchall {:try_start_d .. :try_end_d} :catchall_5

    move-object/from16 p0, v5

    move-object/from16 v2, v34

    :goto_8
    const-wide/16 v5, 0x2710

    goto :goto_7

    :catchall_4
    move-object/from16 v5, p0

    :catchall_5
    move-object v4, v1

    move-object/from16 v35, v3

    move-object v2, v5

    goto/16 :goto_14

    :cond_8
    move-object/from16 v5, p0

    .line 94
    :try_start_e
    invoke-virtual {v10, v2}, Landroid/media/MediaCodec;->getInputBuffer(I)Ljava/nio/ByteBuffer;

    move-result-object v6

    invoke-virtual {v6}, Ljava/nio/ByteBuffer;->clear()Ljava/nio/Buffer;

    invoke-virtual {v6}, Ljava/nio/ByteBuffer;->capacity()I

    move-result v0

    invoke-static {v14, v0}, Ljava/lang/Math;->min(II)I

    move-result v0

    invoke-virtual {v13, v4}, Ljava/nio/ByteBuffer;->position(I)Ljava/nio/Buffer;
    :try_end_e
    .catchall {:try_start_e .. :try_end_e} :catchall_7

    move-object/from16 v35, v3

    add-int v3, v4, v0

    :try_start_f
    invoke-virtual {v13, v3}, Ljava/nio/ByteBuffer;->limit(I)Ljava/nio/Buffer;

    invoke-virtual {v6, v13}, Ljava/nio/ByteBuffer;->put(Ljava/nio/ByteBuffer;)Ljava/nio/ByteBuffer;
    :try_end_f
    .catchall {:try_start_f .. :try_end_f} :catchall_8

    move-object/from16 p0, v5

    .line 95
    :try_start_10
    iget-wide v5, v7, Landroid/media/MediaCodec$BufferInfo;->presentationTimeUs:J

    move/from16 v19, v3

    iget v3, v7, Landroid/media/MediaCodec$BufferInfo;->offset:I

    sub-int/2addr v4, v3

    int-to-double v3, v4

    const-wide/high16 v23, 0x4000000000000000L    # 2.0

    move-object/from16 v36, v7

    move-object/from16 v37, v8

    int-to-double v7, v12

    mul-double v7, v7, v23

    div-double/2addr v3, v7

    const-wide v7, 0x412e848000000000L    # 1000000.0

    mul-double/2addr v3, v7

    int-to-double v7, v11

    div-double/2addr v3, v7

    double-to-long v3, v3

    add-long v31, v5, v3

    const/16 v29, 0x0

    const/16 v33, 0x0

    move-object/from16 v27, v10

    move/from16 v28, v2

    move/from16 v30, v0

    invoke-virtual/range {v27 .. v33}, Landroid/media/MediaCodec;->queueInputBuffer(IIIJI)V

    sub-int/2addr v14, v0

    .line 96
    filled-new-array/range {v16 .. v16}, [I

    move-result-object v0
    :try_end_10
    .catchall {:try_start_10 .. :try_end_10} :catchall_6

    move-object/from16 v2, p0

    move-object/from16 v3, v37

    const/4 v4, 0x0

    :try_start_11
    invoke-static {v10, v2, v3, v0, v4}, Lcom/jo0sef/flow/Transcoder;->drainAudio(Landroid/media/MediaCodec;Landroid/media/MediaMuxer;Landroid/media/MediaCodec$BufferInfo;[IZ)Z

    move-result v5

    if-eqz v5, :cond_9

    aget v0, v0, v4

    move/from16 v16, v0

    const/16 v21, 0x1

    goto :goto_9

    :cond_9
    aget v0, v0, v4

    move/from16 v16, v0

    :goto_9
    move-object/from16 v0, p1

    move-object/from16 p0, v2

    move-object v8, v3

    move/from16 v4, v19

    move-object/from16 v2, v34

    move-object/from16 v3, v35

    move-object/from16 v7, v36

    goto :goto_8

    :catchall_6
    move-object/from16 v2, p0

    goto/16 :goto_e

    :catchall_7
    move-object/from16 v35, v3

    :catchall_8
    move-object v2, v5

    goto/16 :goto_e

    :cond_a
    move-object/from16 v34, v2

    move-object/from16 v35, v3

    move-object/from16 v36, v7

    move-object v3, v8

    const/4 v4, 0x0

    move-object/from16 v2, p0

    .line 98
    invoke-virtual {v1, v9, v4}, Landroid/media/MediaCodec;->releaseOutputBuffer(IZ)V

    if-eqz v15, :cond_c

    const-wide/16 v4, 0x2710

    .line 99
    :goto_a
    invoke-virtual {v10, v4, v5}, Landroid/media/MediaCodec;->dequeueInputBuffer(J)I

    move-result v28

    if-gez v28, :cond_b

    filled-new-array/range {v16 .. v16}, [I

    move-result-object v0

    const/4 v6, 0x0

    invoke-static {v10, v2, v3, v0, v6}, Lcom/jo0sef/flow/Transcoder;->drainAudio(Landroid/media/MediaCodec;Landroid/media/MediaMuxer;Landroid/media/MediaCodec$BufferInfo;[IZ)Z

    aget v16, v0, v6

    goto :goto_a

    :cond_b
    const/16 v29, 0x0

    const/16 v30, 0x0

    const-wide/16 v31, 0x0

    const/16 v33, 0x4

    move-object/from16 v27, v10

    invoke-virtual/range {v27 .. v33}, Landroid/media/MediaCodec;->queueInputBuffer(IIIJI)V

    move/from16 v23, v11

    move/from16 v24, v12

    const/4 v15, 0x1

    const/16 v20, 0x1

    goto :goto_b

    :cond_c
    move/from16 v23, v11

    move/from16 v24, v12

    const/4 v15, 0x1

    goto :goto_b

    :catchall_9
    move-object/from16 v2, p0

    move-object/from16 v35, v3

    goto :goto_e

    :cond_d
    move-object/from16 v34, v2

    move-object/from16 v35, v3

    move-object/from16 v36, v7

    move-object v3, v8

    move-object/from16 v2, p0

    move/from16 v23, v11

    move/from16 v24, v12

    goto :goto_b

    :catchall_a
    move-object/from16 v2, p0

    move-object/from16 v35, v3

    goto/16 :goto_11

    :cond_e
    move-object/from16 v34, v2

    move-object/from16 v35, v3

    move-object/from16 v36, v7

    move-object v3, v8

    move-object/from16 v2, p0

    move-object/from16 v10, v19

    :goto_b
    if-eqz v10, :cond_12

    .line 102
    filled-new-array/range {v16 .. v16}, [I

    move-result-object v0

    const/4 v4, 0x1

    invoke-static {v10, v2, v3, v0, v4}, Lcom/jo0sef/flow/Transcoder;->drainAudio(Landroid/media/MediaCodec;Landroid/media/MediaMuxer;Landroid/media/MediaCodec$BufferInfo;[IZ)Z

    move-result v5

    const/4 v4, 0x0

    aget v0, v0, v4

    if-nez v21, :cond_10

    if-ltz v0, :cond_f

    sget-boolean v4, Lcom/jo0sef/flow/Transcoder;->muxStarted:Z

    if-eqz v4, :cond_f

    goto :goto_c

    :cond_f
    const/4 v15, 0x0

    goto :goto_d

    :cond_10
    :goto_c
    const/4 v15, 0x1

    :goto_d
    if-eqz v5, :cond_11

    const/16 v17, 0x1

    :cond_11
    move/from16 v16, v0

    move/from16 v21, v15

    const/4 v15, 0x1

    goto :goto_f

    :catchall_b
    :goto_e
    move-object v4, v1

    goto/16 :goto_14

    :cond_12
    :goto_f
    if-nez v15, :cond_14

    const/4 v0, 0x1

    add-int/lit8 v0, v22, 0x1

    const/16 v4, 0xbb8

    if-gt v0, v4, :cond_13

    move/from16 v22, v0

    goto :goto_10

    .line 103
    :cond_13
    new-instance v0, Ljava/lang/RuntimeException;

    const-string v3, "stalled"

    invoke-direct {v0, v3}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    throw v0
    :try_end_11
    .catchall {:try_start_11 .. :try_end_11} :catchall_b

    :cond_14
    const/16 v22, 0x0

    :goto_10
    move-object/from16 v0, p1

    move-object v6, v2

    move-object v8, v3

    move-object/from16 v19, v10

    move-object/from16 v2, v34

    move-object/from16 v3, v35

    move-object/from16 v7, v36

    const/4 v4, 0x0

    const/4 v5, 0x0

    goto/16 :goto_0

    :cond_15
    move-object/from16 v35, v3

    move-object v2, v6

    .line 105
    :try_start_12
    invoke-virtual {v2}, Landroid/media/MediaMuxer;->stop()V
    :try_end_12
    .catchall {:try_start_12 .. :try_end_12} :catchall_f

    if-eqz v1, :cond_16

    .line 107
    :try_start_13
    invoke-virtual {v1}, Landroid/media/MediaCodec;->stop()V

    invoke-virtual {v1}, Landroid/media/MediaCodec;->release()V
    :try_end_13
    .catchall {:try_start_13 .. :try_end_13} :catchall_c

    :catchall_c
    :cond_16
    if-eqz v19, :cond_17

    :try_start_14
    invoke-virtual/range {v19 .. v19}, Landroid/media/MediaCodec;->stop()V

    invoke-virtual/range {v19 .. v19}, Landroid/media/MediaCodec;->release()V
    :try_end_14
    .catchall {:try_start_14 .. :try_end_14} :catchall_d

    :catchall_d
    :cond_17
    :try_start_15
    invoke-virtual {v2}, Landroid/media/MediaMuxer;->release()V
    :try_end_15
    .catchall {:try_start_15 .. :try_end_15} :catchall_e

    :catchall_e
    invoke-virtual/range {v35 .. v35}, Landroid/media/MediaExtractor;->release()V

    const/4 v1, 0x0

    sput-boolean v1, Lcom/jo0sef/flow/Transcoder;->muxStarted:Z

    const/4 v0, 0x1

    return v0

    :catchall_f
    :goto_11
    move-object v4, v1

    :goto_12
    move-object/from16 v10, v19

    goto :goto_14

    :catchall_10
    move-object/from16 v35, v3

    move-object v2, v6

    move-object v4, v1

    goto :goto_13

    :catchall_11
    move-object/from16 v35, v3

    move-object v4, v1

    const/4 v2, 0x0

    goto :goto_13

    :catchall_12
    move-object/from16 v35, v3

    const/4 v2, 0x0

    const/4 v4, 0x0

    :goto_13
    const/4 v10, 0x0

    .line 106
    :goto_14
    :try_start_16
    new-instance v0, Ljava/io/File;

    move-object/from16 v1, p1

    invoke-direct {v0, v1}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/io/File;->delete()Z
    :try_end_16
    .catchall {:try_start_16 .. :try_end_16} :catchall_16

    if-eqz v4, :cond_18

    .line 107
    :try_start_17
    invoke-virtual {v4}, Landroid/media/MediaCodec;->stop()V

    invoke-virtual {v4}, Landroid/media/MediaCodec;->release()V
    :try_end_17
    .catchall {:try_start_17 .. :try_end_17} :catchall_13

    :catchall_13
    :cond_18
    if-eqz v10, :cond_19

    :try_start_18
    invoke-virtual {v10}, Landroid/media/MediaCodec;->stop()V

    invoke-virtual {v10}, Landroid/media/MediaCodec;->release()V
    :try_end_18
    .catchall {:try_start_18 .. :try_end_18} :catchall_14

    :catchall_14
    :cond_19
    if-eqz v2, :cond_1a

    :try_start_19
    invoke-virtual {v2}, Landroid/media/MediaMuxer;->release()V
    :try_end_19
    .catchall {:try_start_19 .. :try_end_19} :catchall_15

    :catchall_15
    :cond_1a
    invoke-virtual/range {v35 .. v35}, Landroid/media/MediaExtractor;->release()V

    const/4 v1, 0x0

    sput-boolean v1, Lcom/jo0sef/flow/Transcoder;->muxStarted:Z

    return v1

    :catchall_16
    move-exception v0

    if-eqz v4, :cond_1b

    :try_start_1a
    invoke-virtual {v4}, Landroid/media/MediaCodec;->stop()V

    invoke-virtual {v4}, Landroid/media/MediaCodec;->release()V
    :try_end_1a
    .catchall {:try_start_1a .. :try_end_1a} :catchall_17

    :catchall_17
    :cond_1b
    if-eqz v10, :cond_1c

    :try_start_1b
    invoke-virtual {v10}, Landroid/media/MediaCodec;->stop()V

    invoke-virtual {v10}, Landroid/media/MediaCodec;->release()V
    :try_end_1b
    .catchall {:try_start_1b .. :try_end_1b} :catchall_18

    :catchall_18
    :cond_1c
    if-eqz v2, :cond_1d

    :try_start_1c
    invoke-virtual {v2}, Landroid/media/MediaMuxer;->release()V
    :try_end_1c
    .catchall {:try_start_1c .. :try_end_1c} :catchall_19

    :catchall_19
    :cond_1d
    invoke-virtual/range {v35 .. v35}, Landroid/media/MediaExtractor;->release()V

    const/4 v1, 0x0

    sput-boolean v1, Lcom/jo0sef/flow/Transcoder;->muxStarted:Z

    throw v0
.end method

.method static drainAudio(Landroid/media/MediaCodec;Landroid/media/MediaMuxer;Landroid/media/MediaCodec$BufferInfo;[IZ)Z
    .locals 6

    :cond_0
    :goto_0
    const-wide/16 v0, 0x0

    .line 114
    invoke-virtual {p0, p2, v0, v1}, Landroid/media/MediaCodec;->dequeueOutputBuffer(Landroid/media/MediaCodec$BufferInfo;J)I

    move-result v0

    const/4 v1, -0x2

    const/4 v2, 0x1

    const/4 v3, 0x0

    if-ne v0, v1, :cond_1

    .line 115
    invoke-virtual {p0}, Landroid/media/MediaCodec;->getOutputFormat()Landroid/media/MediaFormat;

    move-result-object v0

    invoke-virtual {p1, v0}, Landroid/media/MediaMuxer;->addTrack(Landroid/media/MediaFormat;)I

    move-result v0

    aput v0, p3, v3

    invoke-virtual {p1}, Landroid/media/MediaMuxer;->start()V

    sput-boolean v2, Lcom/jo0sef/flow/Transcoder;->muxStarted:Z

    goto :goto_0

    :cond_1
    if-ltz v0, :cond_4

    .line 117
    invoke-virtual {p0, v0}, Landroid/media/MediaCodec;->getOutputBuffer(I)Ljava/nio/ByteBuffer;

    move-result-object v1

    iget v4, p2, Landroid/media/MediaCodec$BufferInfo;->flags:I

    and-int/lit8 v4, v4, 0x2

    if-eqz v4, :cond_2

    iput v3, p2, Landroid/media/MediaCodec$BufferInfo;->size:I

    .line 118
    :cond_2
    iget v4, p2, Landroid/media/MediaCodec$BufferInfo;->size:I

    if-lez v4, :cond_3

    sget-boolean v4, Lcom/jo0sef/flow/Transcoder;->muxStarted:Z

    if-eqz v4, :cond_3

    iget v4, p2, Landroid/media/MediaCodec$BufferInfo;->offset:I

    invoke-virtual {v1, v4}, Ljava/nio/ByteBuffer;->position(I)Ljava/nio/Buffer;

    iget v4, p2, Landroid/media/MediaCodec$BufferInfo;->offset:I

    iget v5, p2, Landroid/media/MediaCodec$BufferInfo;->size:I

    add-int/2addr v4, v5

    invoke-virtual {v1, v4}, Ljava/nio/ByteBuffer;->limit(I)Ljava/nio/Buffer;

    aget v4, p3, v3

    invoke-virtual {p1, v4, v1, p2}, Landroid/media/MediaMuxer;->writeSampleData(ILjava/nio/ByteBuffer;Landroid/media/MediaCodec$BufferInfo;)V

    .line 119
    :cond_3
    invoke-virtual {p0, v0, v3}, Landroid/media/MediaCodec;->releaseOutputBuffer(IZ)V

    iget v0, p2, Landroid/media/MediaCodec$BufferInfo;->flags:I

    and-int/lit8 v0, v0, 0x4

    if-eqz v0, :cond_0

    goto :goto_1

    :cond_4
    move v2, v3

    :goto_1
    if-eqz p4, :cond_5

    goto :goto_2

    .line 122
    :cond_5
    sget-boolean v2, Lcom/jo0sef/flow/Transcoder;->muxStarted:Z

    :goto_2
    return v2
.end method

.method static toMp4(Ljava/lang/String;Ljava/lang/String;Ljava/io/File;)Z
    .locals 30

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    const-string v2, "video/avc"

    const-string v3, "rotation-degrees"

    const-string v4, "audio/"

    const-string v5, "max-input-size"

    .line 17
    new-instance v6, Ljava/io/File;

    const-string v7, "tc_audio.m4a"

    move-object/from16 v8, p2

    invoke-direct {v6, v8, v7}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-virtual {v6}, Ljava/io/File;->delete()Z

    .line 18
    new-instance v7, Landroid/media/MediaExtractor;

    invoke-direct {v7}, Landroid/media/MediaExtractor;-><init>()V

    const/4 v9, 0x0

    .line 20
    :try_start_0
    invoke-virtual {v7, v0}, Landroid/media/MediaExtractor;->setDataSource(Ljava/lang/String;)V

    const-string v10, "video/"

    invoke-static {v7, v10}, Lcom/jo0sef/flow/Media;->findTrack(Landroid/media/MediaExtractor;Ljava/lang/String;)I

    move-result v10

    invoke-static {v7, v4}, Lcom/jo0sef/flow/Media;->findTrack(Landroid/media/MediaExtractor;Ljava/lang/String;)I

    move-result v11
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_5

    if-gez v10, :cond_0

    :try_start_1
    invoke-virtual {v7}, Landroid/media/MediaExtractor;->release()V

    return v9

    :catchall_0
    move-object v10, v6

    move-object/from16 v22, v7

    move v13, v9

    :goto_0
    const/4 v8, 0x0

    goto/16 :goto_13

    :cond_0
    if-ltz v11, :cond_1

    .line 21
    invoke-virtual {v6}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v11

    invoke-static {v0, v11}, Lcom/jo0sef/flow/Transcoder;->audioToAac(Ljava/lang/String;Ljava/lang/String;)Z

    move-result v0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    if-eqz v0, :cond_1

    const/4 v0, 0x1

    goto :goto_1

    :cond_1
    move v0, v9

    .line 22
    :goto_1
    :try_start_2
    invoke-virtual {v7, v10}, Landroid/media/MediaExtractor;->getTrackFormat(I)Landroid/media/MediaFormat;

    move-result-object v11

    const-string v13, "width"

    .line 23
    invoke-virtual {v11, v13}, Landroid/media/MediaFormat;->getInteger(Ljava/lang/String;)I

    move-result v13

    const-string v14, "height"

    invoke-virtual {v11, v14}, Landroid/media/MediaFormat;->getInteger(Ljava/lang/String;)I

    move-result v14

    invoke-virtual {v11, v3}, Landroid/media/MediaFormat;->containsKey(Ljava/lang/String;)Z

    move-result v15
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_5

    if-eqz v15, :cond_2

    :try_start_3
    invoke-virtual {v11, v3}, Landroid/media/MediaFormat;->getInteger(Ljava/lang/String;)I

    move-result v3
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    goto :goto_2

    :cond_2
    move v3, v9

    .line 24
    :goto_2
    :try_start_4
    invoke-static {v13, v14}, Ljava/lang/Math;->max(II)I

    move-result v15

    const/16 v9, 0x780

    if-le v15, v9, :cond_3

    const/high16 v9, 0x44f00000    # 1920.0f

    int-to-float v15, v15

    div-float/2addr v9, v15

    int-to-float v13, v13

    mul-float/2addr v13, v9

    float-to-int v13, v13

    int-to-float v14, v14

    mul-float/2addr v14, v9

    float-to-int v14, v14

    :cond_3
    const/4 v9, -0x2

    and-int/2addr v13, v9

    and-int/2addr v14, v9

    .line 26
    invoke-static {v2, v13, v14}, Landroid/media/MediaFormat;->createVideoFormat(Ljava/lang/String;II)Landroid/media/MediaFormat;

    move-result-object v15

    const-string v9, "color-format"

    const v8, 0x7f000789

    .line 27
    invoke-virtual {v15, v9, v8}, Landroid/media/MediaFormat;->setInteger(Ljava/lang/String;I)V

    const-string v8, "bitrate"

    int-to-long v12, v13

    move/from16 v17, v10

    int-to-long v9, v14

    mul-long/2addr v12, v9

    const-wide/16 v9, 0x4

    mul-long/2addr v12, v9

    long-to-int v9, v12

    const v10, 0xb71b00

    .line 28
    invoke-static {v10, v9}, Ljava/lang/Math;->min(II)I

    move-result v9

    const v10, 0x16e360

    invoke-static {v10, v9}, Ljava/lang/Math;->max(II)I

    move-result v9

    invoke-virtual {v15, v8, v9}, Landroid/media/MediaFormat;->setInteger(Ljava/lang/String;I)V

    const-string v8, "frame-rate"

    const/16 v9, 0x1e

    invoke-virtual {v15, v8, v9}, Landroid/media/MediaFormat;->setInteger(Ljava/lang/String;I)V

    const-string v8, "i-frame-interval"

    const/4 v10, 0x2

    invoke-virtual {v15, v8, v10}, Landroid/media/MediaFormat;->setInteger(Ljava/lang/String;I)V

    .line 29
    invoke-static {v2}, Landroid/media/MediaCodec;->createEncoderByType(Ljava/lang/String;)Landroid/media/MediaCodec;

    move-result-object v2

    const/4 v8, 0x1

    const/4 v9, 0x0

    invoke-virtual {v2, v15, v9, v9, v8}, Landroid/media/MediaCodec;->configure(Landroid/media/MediaFormat;Landroid/view/Surface;Landroid/media/MediaCrypto;I)V

    .line 30
    invoke-virtual {v2}, Landroid/media/MediaCodec;->createInputSurface()Landroid/view/Surface;

    move-result-object v8

    invoke-virtual {v2}, Landroid/media/MediaCodec;->start()V

    const-string v12, "mime"

    .line 31
    invoke-virtual {v11, v12}, Landroid/media/MediaFormat;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v12

    invoke-static {v12}, Landroid/media/MediaCodec;->createDecoderByType(Ljava/lang/String;)Landroid/media/MediaCodec;

    move-result-object v12

    invoke-virtual {v11, v5}, Landroid/media/MediaFormat;->containsKey(Ljava/lang/String;)Z

    move-result v13

    if-eqz v13, :cond_4

    invoke-virtual {v11, v5}, Landroid/media/MediaFormat;->getInteger(Ljava/lang/String;)I

    move-result v13

    goto :goto_3

    :cond_4
    const/4 v13, 0x0

    :goto_3
    const/high16 v14, 0x100000

    invoke-static {v13, v14}, Ljava/lang/Math;->max(II)I

    move-result v13

    invoke-virtual {v11, v5, v13}, Landroid/media/MediaFormat;->setInteger(Ljava/lang/String;I)V

    const/4 v5, 0x0

    const/4 v13, 0x0

    .line 32
    invoke-virtual {v12, v11, v8, v5, v13}, Landroid/media/MediaCodec;->configure(Landroid/media/MediaFormat;Landroid/view/Surface;Landroid/media/MediaCrypto;I)V

    invoke-virtual {v12}, Landroid/media/MediaCodec;->start()V

    move/from16 v11, v17

    .line 33
    invoke-virtual {v7, v11}, Landroid/media/MediaExtractor;->selectTrack(I)V

    .line 34
    new-instance v11, Landroid/media/MediaMuxer;

    invoke-direct {v11, v1, v13}, Landroid/media/MediaMuxer;-><init>(Ljava/lang/String;I)V
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_5

    if-eqz v3, :cond_5

    :try_start_5
    invoke-virtual {v11, v3}, Landroid/media/MediaMuxer;->setOrientationHint(I)V

    goto :goto_4

    :catchall_1
    move-object v10, v6

    move-object/from16 v22, v7

    move-object v8, v11

    goto/16 :goto_12

    :cond_5
    :goto_4
    const/4 v3, -0x1

    if-eqz v0, :cond_6

    .line 36
    new-instance v0, Landroid/media/MediaExtractor;

    invoke-direct {v0}, Landroid/media/MediaExtractor;-><init>()V

    invoke-virtual {v6}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v13

    invoke-virtual {v0, v13}, Landroid/media/MediaExtractor;->setDataSource(Ljava/lang/String;)V

    invoke-static {v0, v4}, Lcom/jo0sef/flow/Media;->findTrack(Landroid/media/MediaExtractor;Ljava/lang/String;)I

    move-result v4

    goto :goto_5

    :cond_6
    move v4, v3

    move-object v0, v5

    .line 37
    :goto_5
    new-instance v13, Landroid/media/MediaCodec$BufferInfo;

    invoke-direct {v13}, Landroid/media/MediaCodec$BufferInfo;-><init>()V

    new-instance v14, Landroid/media/MediaCodec$BufferInfo;

    invoke-direct {v14}, Landroid/media/MediaCodec$BufferInfo;-><init>()V

    .line 38
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v15
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_1

    const-wide/32 v17, 0xa4cb80

    add-long v15, v15, v17

    move v5, v3

    move/from16 v26, v5

    const/4 v3, 0x0

    const/16 v17, 0x0

    const/16 v25, 0x0

    const/16 v27, 0x0

    const/16 v28, 0x0

    :goto_6
    if-nez v27, :cond_18

    .line 40
    :try_start_6
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v18

    cmp-long v18, v18, v15

    if-gtz v18, :cond_17

    const-wide/16 v9, 0x2710

    if-nez v3, :cond_8

    move/from16 v29, v3

    .line 43
    invoke-virtual {v12, v9, v10}, Landroid/media/MediaCodec;->dequeueInputBuffer(J)I

    move-result v3

    if-ltz v3, :cond_9

    .line 44
    invoke-virtual {v12, v3}, Landroid/media/MediaCodec;->getInputBuffer(I)Ljava/nio/ByteBuffer;

    move-result-object v9

    const/4 v10, 0x0

    invoke-virtual {v7, v9, v10}, Landroid/media/MediaExtractor;->readSampleData(Ljava/nio/ByteBuffer;I)I

    move-result v21

    const/16 v20, 0x0

    if-gez v21, :cond_7

    const/16 v21, 0x0

    const-wide/16 v22, 0x0

    const/16 v24, 0x4

    move-object/from16 v18, v12

    move/from16 v19, v3

    invoke-virtual/range {v18 .. v24}, Landroid/media/MediaCodec;->queueInputBuffer(IIIJI)V

    const/16 v18, 0x1

    goto :goto_7

    :cond_7
    invoke-virtual {v7}, Landroid/media/MediaExtractor;->getSampleTime()J

    move-result-wide v22

    const/16 v24, 0x0

    move-object/from16 v18, v12

    move/from16 v19, v3

    invoke-virtual/range {v18 .. v24}, Landroid/media/MediaCodec;->queueInputBuffer(IIIJI)V

    invoke-virtual {v7}, Landroid/media/MediaExtractor;->advance()Z

    move/from16 v18, v29

    :goto_7
    move/from16 v29, v18

    const/4 v3, 0x1

    goto :goto_8

    :cond_8
    move/from16 v29, v3

    :cond_9
    const/4 v3, 0x0

    :goto_8
    if-nez v17, :cond_d

    move/from16 v18, v3

    const-wide/16 v9, 0x2710

    .line 47
    invoke-virtual {v12, v13, v9, v10}, Landroid/media/MediaCodec;->dequeueOutputBuffer(Landroid/media/MediaCodec$BufferInfo;J)I

    move-result v3

    if-ltz v3, :cond_e

    .line 48
    iget v9, v13, Landroid/media/MediaCodec$BufferInfo;->flags:I

    and-int/lit8 v9, v9, 0x4

    if-eqz v9, :cond_a

    const/4 v9, 0x1

    goto :goto_9

    :cond_a
    const/4 v9, 0x0

    :goto_9
    iget v10, v13, Landroid/media/MediaCodec$BufferInfo;->size:I
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_2

    if-lez v10, :cond_b

    move-object v10, v6

    move-object/from16 v22, v7

    :try_start_7
    iget-wide v6, v13, Landroid/media/MediaCodec$BufferInfo;->presentationTimeUs:J

    const-wide/16 v18, 0x3e8

    mul-long v6, v6, v18

    invoke-virtual {v12, v3, v6, v7}, Landroid/media/MediaCodec;->releaseOutputBuffer(IJ)V

    goto :goto_a

    :cond_b
    move-object v10, v6

    move-object/from16 v22, v7

    const/4 v6, 0x0

    invoke-virtual {v12, v3, v6}, Landroid/media/MediaCodec;->releaseOutputBuffer(IZ)V

    :goto_a
    if-eqz v9, :cond_c

    invoke-virtual {v2}, Landroid/media/MediaCodec;->signalEndOfInputStream()V

    const/16 v18, 0x1

    goto :goto_b

    :cond_c
    move/from16 v18, v17

    :goto_b
    move/from16 v17, v18

    const-wide/16 v6, 0x2710

    const/16 v18, 0x1

    goto :goto_c

    :cond_d
    move/from16 v18, v3

    :cond_e
    move-object v10, v6

    move-object/from16 v22, v7

    const-wide/16 v6, 0x2710

    .line 50
    :goto_c
    invoke-virtual {v2, v14, v6, v7}, Landroid/media/MediaCodec;->dequeueOutputBuffer(Landroid/media/MediaCodec$BufferInfo;J)I

    move-result v3

    const/4 v6, -0x2

    if-ne v3, v6, :cond_10

    .line 52
    invoke-virtual {v2}, Landroid/media/MediaCodec;->getOutputFormat()Landroid/media/MediaFormat;

    move-result-object v3

    invoke-virtual {v11, v3}, Landroid/media/MediaMuxer;->addTrack(Landroid/media/MediaFormat;)I

    move-result v3

    if-ltz v4, :cond_f

    invoke-virtual {v0, v4}, Landroid/media/MediaExtractor;->getTrackFormat(I)Landroid/media/MediaFormat;

    move-result-object v5

    invoke-virtual {v11, v5}, Landroid/media/MediaMuxer;->addTrack(Landroid/media/MediaFormat;)I

    move-result v26

    :cond_f
    invoke-virtual {v11}, Landroid/media/MediaMuxer;->start()V

    move v5, v3

    const/16 v18, 0x1

    const/16 v19, 0x2

    const/16 v28, 0x1

    goto :goto_e

    :cond_10
    if-ltz v3, :cond_14

    .line 54
    invoke-virtual {v2, v3}, Landroid/media/MediaCodec;->getOutputBuffer(I)Ljava/nio/ByteBuffer;

    move-result-object v7

    .line 55
    iget v9, v14, Landroid/media/MediaCodec$BufferInfo;->flags:I

    const/16 v19, 0x2

    and-int/lit8 v9, v9, 0x2

    if-eqz v9, :cond_11

    const/4 v9, 0x0

    iput v9, v14, Landroid/media/MediaCodec$BufferInfo;->size:I

    .line 56
    :cond_11
    iget v9, v14, Landroid/media/MediaCodec$BufferInfo;->size:I

    if-lez v9, :cond_12

    if-eqz v28, :cond_12

    iget v9, v14, Landroid/media/MediaCodec$BufferInfo;->offset:I

    invoke-virtual {v7, v9}, Ljava/nio/ByteBuffer;->position(I)Ljava/nio/Buffer;

    iget v9, v14, Landroid/media/MediaCodec$BufferInfo;->offset:I

    iget v6, v14, Landroid/media/MediaCodec$BufferInfo;->size:I

    add-int/2addr v9, v6

    invoke-virtual {v7, v9}, Ljava/nio/ByteBuffer;->limit(I)Ljava/nio/Buffer;

    invoke-virtual {v11, v5, v7, v14}, Landroid/media/MediaMuxer;->writeSampleData(ILjava/nio/ByteBuffer;Landroid/media/MediaCodec$BufferInfo;)V

    :cond_12
    const/4 v6, 0x0

    .line 57
    invoke-virtual {v2, v3, v6}, Landroid/media/MediaCodec;->releaseOutputBuffer(IZ)V

    iget v3, v14, Landroid/media/MediaCodec$BufferInfo;->flags:I

    and-int/lit8 v3, v3, 0x4

    if-eqz v3, :cond_13

    const/16 v18, 0x1

    goto :goto_d

    :cond_13
    move/from16 v18, v27

    :goto_d
    move/from16 v27, v18

    const/16 v18, 0x1

    goto :goto_e

    :cond_14
    const/16 v19, 0x2

    :goto_e
    const/4 v3, 0x1

    if-nez v18, :cond_16

    add-int/lit8 v6, v25, 0x1

    const/16 v7, 0xbb8

    if-gt v6, v7, :cond_15

    move/from16 v25, v6

    goto :goto_f

    .line 59
    :cond_15
    new-instance v0, Ljava/lang/RuntimeException;

    const-string v2, "stalled"

    invoke-direct {v0, v2}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_16
    const/16 v25, 0x0

    :goto_f
    move-object v6, v10

    move/from16 v10, v19

    move-object/from16 v7, v22

    move/from16 v3, v29

    goto/16 :goto_6

    :cond_17
    move-object v10, v6

    move-object/from16 v22, v7

    .line 40
    new-instance v0, Ljava/lang/RuntimeException;

    const-string v2, "timeout"

    invoke-direct {v0, v2}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    throw v0
    :try_end_7
    .catchall {:try_start_7 .. :try_end_7} :catchall_3

    :catchall_2
    move-object v10, v6

    move-object/from16 v22, v7

    goto :goto_10

    :cond_18
    move-object v10, v6

    move-object/from16 v22, v7

    .line 61
    :try_start_8
    invoke-virtual {v12}, Landroid/media/MediaCodec;->stop()V

    invoke-virtual {v12}, Landroid/media/MediaCodec;->release()V
    :try_end_8
    .catch Ljava/lang/Exception; {:try_start_8 .. :try_end_8} :catch_0
    .catchall {:try_start_8 .. :try_end_8} :catchall_3

    goto :goto_11

    :catchall_3
    :goto_10
    move-object v8, v11

    move/from16 v13, v28

    goto :goto_13

    :catch_0
    :goto_11
    :try_start_9
    invoke-virtual {v2}, Landroid/media/MediaCodec;->stop()V

    invoke-virtual {v2}, Landroid/media/MediaCodec;->release()V
    :try_end_9
    .catch Ljava/lang/Exception; {:try_start_9 .. :try_end_9} :catch_1
    .catchall {:try_start_9 .. :try_end_9} :catchall_3

    :catch_1
    :try_start_a
    invoke-virtual {v8}, Landroid/view/Surface;->release()V

    if-eqz v0, :cond_19

    if-eqz v28, :cond_19

    const-wide/16 v18, 0x0

    const-wide/16 v20, 0x0

    move-object v14, v0

    move-object v15, v11

    move/from16 v16, v4

    move/from16 v17, v26

    .line 62
    invoke-static/range {v14 .. v21}, Lcom/jo0sef/flow/Media;->copy(Landroid/media/MediaExtractor;Landroid/media/MediaMuxer;IIJJ)V

    invoke-virtual {v0}, Landroid/media/MediaExtractor;->release()V

    .line 63
    :cond_19
    invoke-virtual {v11}, Landroid/media/MediaMuxer;->stop()V

    invoke-virtual {v11}, Landroid/media/MediaMuxer;->release()V
    :try_end_a
    .catchall {:try_start_a .. :try_end_a} :catchall_3

    :try_start_b
    invoke-virtual/range {v22 .. v22}, Landroid/media/MediaExtractor;->release()V

    invoke-virtual {v10}, Ljava/io/File;->delete()Z
    :try_end_b
    .catchall {:try_start_b .. :try_end_b} :catchall_4

    return v28

    :catchall_4
    move/from16 v13, v28

    goto/16 :goto_0

    :catchall_5
    move-object v10, v6

    move-object/from16 v22, v7

    const/4 v8, 0x0

    :goto_12
    const/4 v13, 0x0

    :goto_13
    if-eqz v8, :cond_1a

    if-eqz v13, :cond_1a

    .line 65
    :try_start_c
    invoke-virtual {v8}, Landroid/media/MediaMuxer;->stop()V
    :try_end_c
    .catchall {:try_start_c .. :try_end_c} :catchall_6

    :catchall_6
    :cond_1a
    if-eqz v8, :cond_1b

    :try_start_d
    invoke-virtual {v8}, Landroid/media/MediaMuxer;->release()V
    :try_end_d
    .catchall {:try_start_d .. :try_end_d} :catchall_7

    :catchall_7
    :cond_1b
    :try_start_e
    invoke-virtual/range {v22 .. v22}, Landroid/media/MediaExtractor;->release()V
    :try_end_e
    .catchall {:try_start_e .. :try_end_e} :catchall_8

    :catchall_8
    invoke-virtual {v10}, Ljava/io/File;->delete()Z

    new-instance v0, Ljava/io/File;

    invoke-direct {v0, v1}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/io/File;->delete()Z

    const/4 v0, 0x0

    return v0
.end method
