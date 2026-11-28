.class final Lcom/jo0sef/flow/Media;
.super Ljava/lang/Object;
.source "Media.java"


# direct methods
.method constructor <init>()V
    .locals 0

    .line 10
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static clipAudio(Ljava/lang/String;Ljava/lang/String;DD)Z
    .locals 13

    move-object v0, p1

    .line 48
    new-instance v9, Landroid/media/MediaExtractor;

    invoke-direct {v9}, Landroid/media/MediaExtractor;-><init>()V

    const/4 v1, 0x0

    const/4 v10, 0x0

    move-object v2, p0

    .line 50
    :try_start_0
    invoke-virtual {v9, p0}, Landroid/media/MediaExtractor;->setDataSource(Ljava/lang/String;)V

    const-string v2, "audio/"

    invoke-static {v9, v2}, Lcom/jo0sef/flow/Media;->findTrack(Landroid/media/MediaExtractor;Ljava/lang/String;)I

    move-result v3
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_3
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    if-gez v3, :cond_0

    .line 58
    invoke-virtual {v9}, Landroid/media/MediaExtractor;->release()V

    return v10

    .line 51
    :cond_0
    :try_start_1
    invoke-virtual {v9, v3}, Landroid/media/MediaExtractor;->getTrackFormat(I)Landroid/media/MediaFormat;

    move-result-object v2

    const-string v4, "mime"

    invoke-virtual {v2, v4}, Landroid/media/MediaFormat;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    const-string v5, "audio/mp4a-latm"

    .line 52
    invoke-virtual {v5, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_3
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    if-nez v4, :cond_1

    .line 58
    invoke-virtual {v9}, Landroid/media/MediaExtractor;->release()V

    return v10

    .line 53
    :cond_1
    :try_start_2
    new-instance v11, Landroid/media/MediaMuxer;

    invoke-direct {v11, p1, v10}, Landroid/media/MediaMuxer;-><init>(Ljava/lang/String;I)V
    :try_end_2
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_3
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    .line 54
    :try_start_3
    invoke-virtual {v11, v2}, Landroid/media/MediaMuxer;->addTrack(Landroid/media/MediaFormat;)I

    move-result v4

    invoke-virtual {v11}, Landroid/media/MediaMuxer;->start()V
    :try_end_3
    .catch Ljava/lang/Exception; {:try_start_3 .. :try_end_3} :catch_1
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    const-wide v1, 0x412e848000000000L    # 1000000.0

    mul-double v5, p2, v1

    double-to-long v5, v5

    const-wide/16 v7, 0x0

    cmpl-double v7, p4, v7

    if-lez v7, :cond_2

    mul-double v1, v1, p4

    double-to-long v1, v1

    goto :goto_0

    :cond_2
    const-wide/16 v1, 0x0

    :goto_0
    move-wide v7, v1

    const/4 v12, 0x1

    move-object v1, v9

    move-object v2, v11

    .line 55
    :try_start_4
    invoke-static/range {v1 .. v8}, Lcom/jo0sef/flow/Media;->copy(Landroid/media/MediaExtractor;Landroid/media/MediaMuxer;IIJJ)V

    .line 56
    invoke-virtual {v11}, Landroid/media/MediaMuxer;->stop()V
    :try_end_4
    .catch Ljava/lang/Exception; {:try_start_4 .. :try_end_4} :catch_2
    .catchall {:try_start_4 .. :try_end_4} :catchall_0

    .line 58
    :try_start_5
    invoke-virtual {v11}, Landroid/media/MediaMuxer;->release()V
    :try_end_5
    .catch Ljava/lang/Exception; {:try_start_5 .. :try_end_5} :catch_0

    :catch_0
    invoke-virtual {v9}, Landroid/media/MediaExtractor;->release()V

    return v12

    :catchall_0
    move-exception v0

    move-object v1, v11

    goto :goto_2

    :catch_1
    move v12, v10

    :catch_2
    move-object v1, v11

    goto :goto_1

    :catchall_1
    move-exception v0

    goto :goto_2

    :catch_3
    move v12, v10

    :goto_1
    if-eqz v1, :cond_3

    if-eqz v12, :cond_3

    .line 57
    :try_start_6
    invoke-virtual {v1}, Landroid/media/MediaMuxer;->stop()V
    :try_end_6
    .catch Ljava/lang/Exception; {:try_start_6 .. :try_end_6} :catch_4
    .catchall {:try_start_6 .. :try_end_6} :catchall_1

    :catch_4
    :cond_3
    :try_start_7
    new-instance v2, Ljava/io/File;

    invoke-direct {v2, p1}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2}, Ljava/io/File;->delete()Z
    :try_end_7
    .catchall {:try_start_7 .. :try_end_7} :catchall_1

    if-eqz v1, :cond_4

    .line 58
    :try_start_8
    invoke-virtual {v1}, Landroid/media/MediaMuxer;->release()V
    :try_end_8
    .catch Ljava/lang/Exception; {:try_start_8 .. :try_end_8} :catch_5

    :catch_5
    :cond_4
    invoke-virtual {v9}, Landroid/media/MediaExtractor;->release()V

    return v10

    :goto_2
    if-eqz v1, :cond_5

    :try_start_9
    invoke-virtual {v1}, Landroid/media/MediaMuxer;->release()V
    :try_end_9
    .catch Ljava/lang/Exception; {:try_start_9 .. :try_end_9} :catch_6

    :catch_6
    :cond_5
    invoke-virtual {v9}, Landroid/media/MediaExtractor;->release()V

    throw v0
.end method

.method static copy(Landroid/media/MediaExtractor;Landroid/media/MediaMuxer;IIJJ)V
    .locals 16

    move-object/from16 v0, p0

    move/from16 v1, p2

    move-wide/from16 v2, p4

    .line 16
    invoke-virtual {v0, v1}, Landroid/media/MediaExtractor;->selectTrack(I)V

    const-wide/16 v4, 0x0

    cmp-long v6, v2, v4

    const/4 v7, 0x0

    if-lez v6, :cond_0

    .line 17
    invoke-virtual {v0, v2, v3, v7}, Landroid/media/MediaExtractor;->seekTo(JI)V

    :cond_0
    const/high16 v8, 0x200000

    .line 18
    invoke-static {v8}, Ljava/nio/ByteBuffer;->allocate(I)Ljava/nio/ByteBuffer;

    move-result-object v8

    new-instance v9, Landroid/media/MediaCodec$BufferInfo;

    invoke-direct {v9}, Landroid/media/MediaCodec$BufferInfo;-><init>()V

    const-wide/16 v10, -0x1

    .line 21
    :goto_0
    invoke-virtual {v0, v8, v7}, Landroid/media/MediaExtractor;->readSampleData(Ljava/nio/ByteBuffer;I)I

    move-result v12

    if-gez v12, :cond_1

    goto :goto_1

    .line 22
    :cond_1
    invoke-virtual/range {p0 .. p0}, Landroid/media/MediaExtractor;->getSampleTime()J

    move-result-wide v13

    cmp-long v15, p6, v4

    if-lez v15, :cond_2

    cmp-long v15, v13, p6

    if-lez v15, :cond_2

    .line 30
    :goto_1
    invoke-virtual {v0, v1}, Landroid/media/MediaExtractor;->unselectTrack(I)V

    return-void

    :cond_2
    if-lez v6, :cond_3

    cmp-long v15, v13, v2

    if-gez v15, :cond_3

    .line 24
    invoke-virtual/range {p0 .. p0}, Landroid/media/MediaExtractor;->advance()Z

    goto :goto_0

    :cond_3
    cmp-long v15, v10, v4

    if-gez v15, :cond_5

    if-lez v6, :cond_4

    move-wide v10, v2

    goto :goto_2

    :cond_4
    move-wide v10, v4

    .line 26
    :cond_5
    :goto_2
    iput v7, v9, Landroid/media/MediaCodec$BufferInfo;->offset:I

    iput v12, v9, Landroid/media/MediaCodec$BufferInfo;->size:I

    sub-long/2addr v13, v10

    invoke-static {v4, v5, v13, v14}, Ljava/lang/Math;->max(JJ)J

    move-result-wide v12

    iput-wide v12, v9, Landroid/media/MediaCodec$BufferInfo;->presentationTimeUs:J

    .line 27
    invoke-virtual/range {p0 .. p0}, Landroid/media/MediaExtractor;->getSampleFlags()I

    move-result v12

    const/4 v13, 0x1

    and-int/2addr v12, v13

    if-eqz v12, :cond_6

    goto :goto_3

    :cond_6
    move v13, v7

    :goto_3
    iput v13, v9, Landroid/media/MediaCodec$BufferInfo;->flags:I

    move-object/from16 v12, p1

    move/from16 v13, p3

    .line 28
    invoke-virtual {v12, v13, v8, v9}, Landroid/media/MediaMuxer;->writeSampleData(ILjava/nio/ByteBuffer;Landroid/media/MediaCodec$BufferInfo;)V

    invoke-virtual/range {p0 .. p0}, Landroid/media/MediaExtractor;->advance()Z

    goto :goto_0
.end method

.method static extractAudio(Ljava/lang/String;Ljava/lang/String;)Z
    .locals 6

    const-wide/16 v2, 0x0

    const-wide/16 v4, 0x0

    move-object v0, p0

    move-object v1, p1

    .line 45
    invoke-static/range {v0 .. v5}, Lcom/jo0sef/flow/Media;->clipAudio(Ljava/lang/String;Ljava/lang/String;DD)Z

    move-result p0

    return p0
.end method

.method static findTrack(Landroid/media/MediaExtractor;Ljava/lang/String;)I
    .locals 3

    const/4 v0, 0x0

    .line 12
    :goto_0
    invoke-virtual {p0}, Landroid/media/MediaExtractor;->getTrackCount()I

    move-result v1

    if-ge v0, v1, :cond_1

    invoke-virtual {p0, v0}, Landroid/media/MediaExtractor;->getTrackFormat(I)Landroid/media/MediaFormat;

    move-result-object v1

    const-string v2, "mime"

    invoke-virtual {v1, v2}, Landroid/media/MediaFormat;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    if-eqz v1, :cond_0

    invoke-virtual {v1, p1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_0

    return v0

    :cond_0
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    :cond_1
    const/4 p0, -0x1

    return p0
.end method

.method static mux(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Z
    .locals 12

    .line 33
    new-instance v8, Landroid/media/MediaExtractor;

    invoke-direct {v8}, Landroid/media/MediaExtractor;-><init>()V

    new-instance v9, Landroid/media/MediaExtractor;

    invoke-direct {v9}, Landroid/media/MediaExtractor;-><init>()V

    const/4 v0, 0x0

    const/4 v10, 0x0

    .line 35
    :try_start_0
    invoke-virtual {v8, p0}, Landroid/media/MediaExtractor;->setDataSource(Ljava/lang/String;)V

    invoke-virtual {v9, p1}, Landroid/media/MediaExtractor;->setDataSource(Ljava/lang/String;)V

    const-string p0, "video/"

    .line 36
    invoke-static {v8, p0}, Lcom/jo0sef/flow/Media;->findTrack(Landroid/media/MediaExtractor;Ljava/lang/String;)I

    move-result v2

    const-string p0, "audio/"

    invoke-static {v9, p0}, Lcom/jo0sef/flow/Media;->findTrack(Landroid/media/MediaExtractor;Ljava/lang/String;)I

    move-result p0

    if-ltz v2, :cond_1

    if-gez p0, :cond_0

    goto :goto_0

    .line 37
    :cond_0
    new-instance p1, Landroid/media/MediaMuxer;

    invoke-direct {p1, p2, v10}, Landroid/media/MediaMuxer;-><init>(Ljava/lang/String;I)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_4
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    .line 38
    :try_start_1
    invoke-virtual {v8, v2}, Landroid/media/MediaExtractor;->getTrackFormat(I)Landroid/media/MediaFormat;

    move-result-object p2

    invoke-virtual {p1, p2}, Landroid/media/MediaMuxer;->addTrack(Landroid/media/MediaFormat;)I

    move-result v3

    invoke-virtual {v9, p0}, Landroid/media/MediaExtractor;->getTrackFormat(I)Landroid/media/MediaFormat;

    move-result-object p2

    invoke-virtual {p1, p2}, Landroid/media/MediaMuxer;->addTrack(Landroid/media/MediaFormat;)I

    move-result p2

    .line 39
    invoke-virtual {p1}, Landroid/media/MediaMuxer;->start()V
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_2
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    const-wide/16 v4, 0x0

    const-wide/16 v6, 0x0

    const/4 v11, 0x1

    move-object v0, v8

    move-object v1, p1

    .line 40
    :try_start_2
    invoke-static/range {v0 .. v7}, Lcom/jo0sef/flow/Media;->copy(Landroid/media/MediaExtractor;Landroid/media/MediaMuxer;IIJJ)V

    const-wide/16 v4, 0x0

    const-wide/16 v6, 0x0

    move-object v0, v9

    move-object v1, p1

    move v2, p0

    move v3, p2

    invoke-static/range {v0 .. v7}, Lcom/jo0sef/flow/Media;->copy(Landroid/media/MediaExtractor;Landroid/media/MediaMuxer;IIJJ)V

    .line 41
    invoke-virtual {p1}, Landroid/media/MediaMuxer;->stop()V
    :try_end_2
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_1
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    .line 43
    :try_start_3
    invoke-virtual {p1}, Landroid/media/MediaMuxer;->release()V
    :try_end_3
    .catch Ljava/lang/Exception; {:try_start_3 .. :try_end_3} :catch_0

    :catch_0
    invoke-virtual {v8}, Landroid/media/MediaExtractor;->release()V

    invoke-virtual {v9}, Landroid/media/MediaExtractor;->release()V

    return v11

    :catch_1
    move-object v0, p1

    goto :goto_2

    :catchall_0
    move-exception p0

    move-object v0, p1

    goto :goto_3

    :catch_2
    move-object v0, p1

    goto :goto_1

    :catch_3
    :cond_1
    :goto_0
    invoke-virtual {v8}, Landroid/media/MediaExtractor;->release()V

    invoke-virtual {v9}, Landroid/media/MediaExtractor;->release()V

    return v10

    :catchall_1
    move-exception p0

    goto :goto_3

    :catch_4
    :goto_1
    move v11, v10

    :goto_2
    if-eqz v0, :cond_3

    if-eqz v11, :cond_3

    .line 42
    :try_start_4
    invoke-virtual {v0}, Landroid/media/MediaMuxer;->stop()V
    :try_end_4
    .catch Ljava/lang/Exception; {:try_start_4 .. :try_end_4} :catch_6
    .catchall {:try_start_4 .. :try_end_4} :catchall_1

    goto :goto_4

    :goto_3
    if-eqz v0, :cond_2

    .line 43
    :try_start_5
    invoke-virtual {v0}, Landroid/media/MediaMuxer;->release()V
    :try_end_5
    .catch Ljava/lang/Exception; {:try_start_5 .. :try_end_5} :catch_5

    :catch_5
    :cond_2
    invoke-virtual {v8}, Landroid/media/MediaExtractor;->release()V

    invoke-virtual {v9}, Landroid/media/MediaExtractor;->release()V

    throw p0

    :catch_6
    :cond_3
    :goto_4
    if-eqz v0, :cond_1

    :try_start_6
    invoke-virtual {v0}, Landroid/media/MediaMuxer;->release()V
    :try_end_6
    .catch Ljava/lang/Exception; {:try_start_6 .. :try_end_6} :catch_3

    goto :goto_0
.end method

.method static remuxAll(Ljava/lang/String;Ljava/lang/String;)Z
    .locals 12

    const-string v0, "mime"

    .line 62
    new-instance v9, Landroid/media/MediaExtractor;

    invoke-direct {v9}, Landroid/media/MediaExtractor;-><init>()V

    const/4 v1, 0x0

    const/4 v10, 0x0

    .line 64
    :try_start_0
    invoke-virtual {v9, p0}, Landroid/media/MediaExtractor;->setDataSource(Ljava/lang/String;)V

    const-string p0, "video/"

    invoke-static {v9, p0}, Lcom/jo0sef/flow/Media;->findTrack(Landroid/media/MediaExtractor;Ljava/lang/String;)I

    move-result v3
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_3
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    if-gez v3, :cond_0

    .line 74
    invoke-virtual {v9}, Landroid/media/MediaExtractor;->release()V

    return v10

    .line 65
    :cond_0
    :try_start_1
    invoke-virtual {v9, v3}, Landroid/media/MediaExtractor;->getTrackFormat(I)Landroid/media/MediaFormat;

    move-result-object p0

    invoke-virtual {p0, v0}, Landroid/media/MediaFormat;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    const-string v2, "video/avc"

    .line 66
    invoke-virtual {v2, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_1

    const-string v2, "video/hevc"

    invoke-virtual {v2, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_1

    const-string v2, "video/mp4v-es"

    invoke-virtual {v2, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_1

    const-string v2, "video/3gpp"

    invoke-virtual {v2, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_3
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    if-nez p0, :cond_1

    .line 74
    invoke-virtual {v9}, Landroid/media/MediaExtractor;->release()V

    return v10

    :cond_1
    :try_start_2
    const-string p0, "audio/"

    .line 67
    invoke-static {v9, p0}, Lcom/jo0sef/flow/Media;->findTrack(Landroid/media/MediaExtractor;Ljava/lang/String;)I

    move-result p0

    const/4 v2, -0x1

    if-ltz p0, :cond_2

    const-string v4, "audio/mp4a-latm"

    invoke-virtual {v9, p0}, Landroid/media/MediaExtractor;->getTrackFormat(I)Landroid/media/MediaFormat;

    move-result-object v5

    invoke-virtual {v5, v0}, Landroid/media/MediaFormat;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v4, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_2

    move p0, v2

    .line 68
    :cond_2
    new-instance v0, Landroid/media/MediaMuxer;

    invoke-direct {v0, p1, v10}, Landroid/media/MediaMuxer;-><init>(Ljava/lang/String;I)V
    :try_end_2
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_3
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    .line 69
    :try_start_3
    invoke-virtual {v9, v3}, Landroid/media/MediaExtractor;->getTrackFormat(I)Landroid/media/MediaFormat;

    move-result-object p1

    invoke-virtual {v0, p1}, Landroid/media/MediaMuxer;->addTrack(Landroid/media/MediaFormat;)I

    move-result v4

    if-ltz p0, :cond_3

    invoke-virtual {v9, p0}, Landroid/media/MediaExtractor;->getTrackFormat(I)Landroid/media/MediaFormat;

    move-result-object p1

    invoke-virtual {v0, p1}, Landroid/media/MediaMuxer;->addTrack(Landroid/media/MediaFormat;)I

    move-result p1

    goto :goto_0

    :cond_3
    move p1, v2

    .line 70
    :goto_0
    invoke-virtual {v0}, Landroid/media/MediaMuxer;->start()V
    :try_end_3
    .catch Ljava/lang/Exception; {:try_start_3 .. :try_end_3} :catch_2
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    const-wide/16 v5, 0x0

    const-wide/16 v7, 0x0

    const/4 v11, 0x1

    move-object v1, v9

    move-object v2, v0

    .line 71
    :try_start_4
    invoke-static/range {v1 .. v8}, Lcom/jo0sef/flow/Media;->copy(Landroid/media/MediaExtractor;Landroid/media/MediaMuxer;IIJJ)V

    if-ltz p0, :cond_4

    const-wide/16 v1, 0x0

    const/4 v3, 0x2

    invoke-virtual {v9, v1, v2, v3}, Landroid/media/MediaExtractor;->seekTo(JI)V

    const-wide/16 v5, 0x0

    const-wide/16 v7, 0x0

    move-object v1, v9

    move-object v2, v0

    move v3, p0

    move v4, p1

    invoke-static/range {v1 .. v8}, Lcom/jo0sef/flow/Media;->copy(Landroid/media/MediaExtractor;Landroid/media/MediaMuxer;IIJJ)V

    .line 72
    :cond_4
    invoke-virtual {v0}, Landroid/media/MediaMuxer;->stop()V
    :try_end_4
    .catch Ljava/lang/Exception; {:try_start_4 .. :try_end_4} :catch_1
    .catchall {:try_start_4 .. :try_end_4} :catchall_0

    .line 74
    :try_start_5
    invoke-virtual {v0}, Landroid/media/MediaMuxer;->release()V
    :try_end_5
    .catch Ljava/lang/Exception; {:try_start_5 .. :try_end_5} :catch_0

    :catch_0
    invoke-virtual {v9}, Landroid/media/MediaExtractor;->release()V

    return v11

    :catch_1
    move-object v1, v0

    goto :goto_2

    :catchall_0
    move-exception p0

    move-object v1, v0

    goto :goto_3

    :catch_2
    move-object v1, v0

    goto :goto_1

    :catchall_1
    move-exception p0

    goto :goto_3

    :catch_3
    :goto_1
    move v11, v10

    :goto_2
    if-eqz v1, :cond_6

    if-eqz v11, :cond_6

    .line 73
    :try_start_6
    invoke-virtual {v1}, Landroid/media/MediaMuxer;->stop()V
    :try_end_6
    .catch Ljava/lang/Exception; {:try_start_6 .. :try_end_6} :catch_5
    .catchall {:try_start_6 .. :try_end_6} :catchall_1

    goto :goto_4

    :goto_3
    if-eqz v1, :cond_5

    .line 74
    :try_start_7
    invoke-virtual {v1}, Landroid/media/MediaMuxer;->release()V
    :try_end_7
    .catch Ljava/lang/Exception; {:try_start_7 .. :try_end_7} :catch_4

    :catch_4
    :cond_5
    invoke-virtual {v9}, Landroid/media/MediaExtractor;->release()V

    throw p0

    :catch_5
    :cond_6
    :goto_4
    if-eqz v1, :cond_7

    :try_start_8
    invoke-virtual {v1}, Landroid/media/MediaMuxer;->release()V
    :try_end_8
    .catch Ljava/lang/Exception; {:try_start_8 .. :try_end_8} :catch_6

    :catch_6
    :cond_7
    invoke-virtual {v9}, Landroid/media/MediaExtractor;->release()V

    return v10
.end method
