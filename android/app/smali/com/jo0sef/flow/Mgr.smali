.class final Lcom/jo0sef/flow/Mgr;
.super Ljava/lang/Object;
.source "Dl.java"


# static fields
.field static final blocks:Ljava/util/concurrent/ExecutorService;

.field static final jobs:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/jo0sef/flow/Job;",
            ">;"
        }
    .end annotation
.end field

.field static final listeners:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ljava/lang/Runnable;",
            ">;"
        }
    .end annotation
.end field

.field static loaded:Z

.field static final main:Landroid/os/Handler;

.field static final pool:Ljava/util/concurrent/ExecutorService;

.field static posted:Z


# direct methods
.method static constructor <clinit>()V
    .locals 2

    .line 51
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    sput-object v0, Lcom/jo0sef/flow/Mgr;->jobs:Ljava/util/List;

    .line 52
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    sput-object v0, Lcom/jo0sef/flow/Mgr;->listeners:Ljava/util/List;

    .line 53
    new-instance v0, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    sput-object v0, Lcom/jo0sef/flow/Mgr;->main:Landroid/os/Handler;

    const/4 v0, 0x6

    .line 54
    invoke-static {v0}, Ljava/util/concurrent/Executors;->newFixedThreadPool(I)Ljava/util/concurrent/ExecutorService;

    move-result-object v0

    sput-object v0, Lcom/jo0sef/flow/Mgr;->pool:Ljava/util/concurrent/ExecutorService;

    const/16 v0, 0x8

    .line 55
    invoke-static {v0}, Ljava/util/concurrent/Executors;->newFixedThreadPool(I)Ljava/util/concurrent/ExecutorService;

    move-result-object v0

    sput-object v0, Lcom/jo0sef/flow/Mgr;->blocks:Ljava/util/concurrent/ExecutorService;

    return-void
.end method

.method constructor <init>()V
    .locals 0

    .line 50
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static activeCount()I
    .locals 5

    .line 110
    sget-object v0, Lcom/jo0sef/flow/Mgr;->jobs:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    const/4 v1, 0x0

    :cond_0
    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_2

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/jo0sef/flow/Job;

    iget-boolean v3, v2, Lcom/jo0sef/flow/Job;->hidden:Z

    if-nez v3, :cond_0

    iget v3, v2, Lcom/jo0sef/flow/Job;->state:I

    if-eqz v3, :cond_1

    iget v3, v2, Lcom/jo0sef/flow/Job;->state:I

    const/4 v4, 0x1

    if-eq v3, v4, :cond_1

    iget v2, v2, Lcom/jo0sef/flow/Job;->state:I

    const/4 v3, 0x5

    if-ne v2, v3, :cond_0

    :cond_1
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_2
    return v1
.end method

.method static add(Ljava/lang/String;)Lcom/jo0sef/flow/Job;
    .locals 3

    .line 118
    new-instance v0, Lcom/jo0sef/flow/Job;

    invoke-direct {v0}, Lcom/jo0sef/flow/Job;-><init>()V

    iput-object p0, v0, Lcom/jo0sef/flow/Job;->url:Ljava/lang/String;

    invoke-static {p0}, Lcom/jo0sef/flow/Mgr;->nameFromUrl(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    iput-object p0, v0, Lcom/jo0sef/flow/Job;->name:Ljava/lang/String;

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v1

    iput-wide v1, v0, Lcom/jo0sef/flow/Job;->date:J

    .line 119
    sget-object p0, Lcom/jo0sef/flow/Mgr;->jobs:Ljava/util/List;

    monitor-enter p0

    const/4 v1, 0x0

    :try_start_0
    invoke-interface {p0, v1, v0}, Ljava/util/List;->add(ILjava/lang/Object;)V

    monitor-exit p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 120
    invoke-static {v0}, Lcom/jo0sef/flow/Mgr;->launch(Lcom/jo0sef/flow/Job;)Lcom/jo0sef/flow/Job;

    move-result-object p0

    return-object p0

    :catchall_0
    move-exception v0

    .line 119
    :try_start_1
    monitor-exit p0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw v0
.end method

.method static addFormat(Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/String;)Lcom/jo0sef/flow/Job;
    .locals 9

    const-string v0, "ext"

    const-string v1, "mp4"

    .line 132
    invoke-virtual {p0, v0, v1}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    if-eqz p1, :cond_0

    invoke-virtual {p1}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_1

    :cond_0
    const-string p1, "Flow"

    :cond_1
    invoke-static {p1}, Lcom/jo0sef/flow/S;->safeName(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    const-string v1, "extractAudio"

    const/4 v2, 0x0

    .line 133
    invoke-virtual {p0, v1, v2}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;Z)Z

    move-result v1

    .line 134
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, "."

    invoke-virtual {v3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    if-eqz v1, :cond_2

    const-string v0, "mp4"

    :cond_2
    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-string v0, "audio"

    .line 135
    invoke-virtual {p0, v0}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v0

    if-nez v0, :cond_3

    .line 137
    new-instance v0, Lcom/jo0sef/flow/Job;

    invoke-direct {v0}, Lcom/jo0sef/flow/Job;-><init>()V

    const-string v3, "url"

    invoke-virtual {p0, v3}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    iput-object v3, v0, Lcom/jo0sef/flow/Job;->url:Ljava/lang/String;

    iput-object p1, v0, Lcom/jo0sef/flow/Job;->name:Ljava/lang/String;

    invoke-static {p0}, Lcom/jo0sef/flow/Mgr;->hdr(Lorg/json/JSONObject;)Ljava/util/Map;

    move-result-object p1

    iput-object p1, v0, Lcom/jo0sef/flow/Job;->headers:Ljava/util/Map;

    const-string p1, "chunk"

    invoke-virtual {p0, p1}, Lorg/json/JSONObject;->optLong(Ljava/lang/String;)J

    move-result-wide v3

    iput-wide v3, v0, Lcom/jo0sef/flow/Job;->chunk:J

    const-string p1, "size"

    invoke-virtual {p0, p1}, Lorg/json/JSONObject;->optLong(Ljava/lang/String;)J

    move-result-wide p0

    iput-wide p0, v0, Lcom/jo0sef/flow/Job;->knownSize:J

    iput-object p2, v0, Lcom/jo0sef/flow/Job;->thumb:Ljava/lang/String;

    iput-boolean v1, v0, Lcom/jo0sef/flow/Job;->extractAudio:Z

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide p0

    iput-wide p0, v0, Lcom/jo0sef/flow/Job;->date:J

    .line 138
    sget-object v1, Lcom/jo0sef/flow/Mgr;->jobs:Ljava/util/List;

    monitor-enter v1

    :try_start_0
    invoke-interface {v1, v2, v0}, Ljava/util/List;->add(ILjava/lang/Object;)V

    monitor-exit v1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 139
    invoke-static {v0}, Lcom/jo0sef/flow/Mgr;->launch(Lcom/jo0sef/flow/Job;)Lcom/jo0sef/flow/Job;

    move-result-object p0

    return-object p0

    :catchall_0
    move-exception p0

    .line 138
    :try_start_1
    monitor-exit v1
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw p0

    .line 141
    :cond_3
    new-instance v1, Lcom/jo0sef/flow/Job;

    invoke-direct {v1}, Lcom/jo0sef/flow/Job;-><init>()V

    iput-object p1, v1, Lcom/jo0sef/flow/Job;->name:Ljava/lang/String;

    iput-object p2, v1, Lcom/jo0sef/flow/Job;->thumb:Ljava/lang/String;

    const/4 p1, 0x1

    iput p1, v1, Lcom/jo0sef/flow/Job;->state:I

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v3

    iput-wide v3, v1, Lcom/jo0sef/flow/Job;->date:J

    .line 142
    new-instance p2, Lcom/jo0sef/flow/Job;

    invoke-direct {p2}, Lcom/jo0sef/flow/Job;-><init>()V

    const-string v3, "url"

    invoke-virtual {p0, v3}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    iput-object v3, p2, Lcom/jo0sef/flow/Job;->url:Ljava/lang/String;

    const-string v3, "video.mp4"

    iput-object v3, p2, Lcom/jo0sef/flow/Job;->name:Ljava/lang/String;

    iput-boolean p1, p2, Lcom/jo0sef/flow/Job;->hidden:Z

    invoke-static {p0}, Lcom/jo0sef/flow/Mgr;->hdr(Lorg/json/JSONObject;)Ljava/util/Map;

    move-result-object v3

    iput-object v3, p2, Lcom/jo0sef/flow/Job;->headers:Ljava/util/Map;

    const-string v3, "chunk"

    invoke-virtual {p0, v3}, Lorg/json/JSONObject;->optLong(Ljava/lang/String;)J

    move-result-wide v3

    iput-wide v3, p2, Lcom/jo0sef/flow/Job;->chunk:J

    const-string v3, "size"

    .line 143
    invoke-virtual {p0, v3}, Lorg/json/JSONObject;->optLong(Ljava/lang/String;)J

    move-result-wide v3

    const-string p0, "size"

    invoke-virtual {v0, p0}, Lorg/json/JSONObject;->optLong(Ljava/lang/String;)J

    move-result-wide v5

    cmp-long p0, v3, v5

    const-wide/16 v7, 0x0

    if-lez p0, :cond_4

    cmp-long p0, v5, v7

    if-lez p0, :cond_4

    sub-long/2addr v3, v5

    goto :goto_0

    :cond_4
    move-wide v3, v7

    :goto_0
    iput-wide v3, p2, Lcom/jo0sef/flow/Job;->knownSize:J

    iput-object v1, p2, Lcom/jo0sef/flow/Job;->parent:Lcom/jo0sef/flow/Job;

    .line 144
    new-instance p0, Lcom/jo0sef/flow/Job;

    invoke-direct {p0}, Lcom/jo0sef/flow/Job;-><init>()V

    const-string v3, "url"

    invoke-virtual {v0, v3}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    iput-object v3, p0, Lcom/jo0sef/flow/Job;->url:Ljava/lang/String;

    const-string v3, "audio.m4a"

    iput-object v3, p0, Lcom/jo0sef/flow/Job;->name:Ljava/lang/String;

    iput-boolean p1, p0, Lcom/jo0sef/flow/Job;->hidden:Z

    invoke-static {v0}, Lcom/jo0sef/flow/Mgr;->hdr(Lorg/json/JSONObject;)Ljava/util/Map;

    move-result-object p1

    iput-object p1, p0, Lcom/jo0sef/flow/Job;->headers:Ljava/util/Map;

    const-string p1, "chunk"

    invoke-virtual {v0, p1}, Lorg/json/JSONObject;->optLong(Ljava/lang/String;)J

    move-result-wide v3

    iput-wide v3, p0, Lcom/jo0sef/flow/Job;->chunk:J

    invoke-static {v7, v8, v5, v6}, Ljava/lang/Math;->max(JJ)J

    move-result-wide v3

    iput-wide v3, p0, Lcom/jo0sef/flow/Job;->knownSize:J

    iput-object v1, p0, Lcom/jo0sef/flow/Job;->parent:Lcom/jo0sef/flow/Job;

    .line 145
    iput-object p2, v1, Lcom/jo0sef/flow/Job;->v:Lcom/jo0sef/flow/Job;

    iput-object p0, v1, Lcom/jo0sef/flow/Job;->a:Lcom/jo0sef/flow/Job;

    .line 146
    sget-object p1, Lcom/jo0sef/flow/Mgr;->jobs:Ljava/util/List;

    monitor-enter p1

    :try_start_2
    invoke-interface {p1, v2, v1}, Ljava/util/List;->add(ILjava/lang/Object;)V

    monitor-exit p1
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    .line 147
    sget-object p1, Lcom/jo0sef/flow/S;->sp:Landroid/content/SharedPreferences;

    const-string v0, "wifionly"

    invoke-interface {p1, v0, v2}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result p1

    if-eqz p1, :cond_5

    invoke-static {}, Lcom/jo0sef/flow/Mgr;->onMobile()Z

    move-result p1

    if-eqz p1, :cond_5

    const/4 p0, 0x3

    iput p0, v1, Lcom/jo0sef/flow/Job;->state:I

    const-string p0, "Wi-Fi only is on and you are on mobile data"

    const-string p1, "\u0648\u0636\u0639 \u0627\u0644\u0648\u0627\u064a \u0641\u0627\u064a \u0628\u0633 \u0634\u063a\u0627\u0644 \u0648\u0625\u0646\u062a \u0639\u0644\u0649 \u062f\u0627\u062a\u0627 \u0627\u0644\u0645\u0648\u0628\u0627\u064a\u0644"

    invoke-static {p0, p1}, Lcom/jo0sef/flow/S;->l(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    iput-object p0, v1, Lcom/jo0sef/flow/Job;->err:Ljava/lang/String;

    invoke-static {}, Lcom/jo0sef/flow/Mgr;->notifyChange()V

    return-object v1

    .line 148
    :cond_5
    sget-object p1, Lcom/jo0sef/flow/Mgr;->pool:Ljava/util/concurrent/ExecutorService;

    new-instance v0, Lcom/jo0sef/flow/Mgr$$ExternalSyntheticLambda4;

    invoke-direct {v0, p2}, Lcom/jo0sef/flow/Mgr$$ExternalSyntheticLambda4;-><init>(Lcom/jo0sef/flow/Job;)V

    invoke-interface {p1, v0}, Ljava/util/concurrent/ExecutorService;->execute(Ljava/lang/Runnable;)V

    new-instance p2, Lcom/jo0sef/flow/Mgr$$ExternalSyntheticLambda5;

    invoke-direct {p2, p0}, Lcom/jo0sef/flow/Mgr$$ExternalSyntheticLambda5;-><init>(Lcom/jo0sef/flow/Job;)V

    invoke-interface {p1, p2}, Ljava/util/concurrent/ExecutorService;->execute(Ljava/lang/Runnable;)V

    .line 149
    invoke-static {}, Lcom/jo0sef/flow/Mgr;->notifyChange()V

    return-object v1

    :catchall_1
    move-exception p0

    .line 146
    :try_start_3
    monitor-exit p1
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    throw p0
.end method

.method static cancel(Lcom/jo0sef/flow/Job;)V
    .locals 2

    const/4 v0, 0x1

    .line 167
    iput-boolean v0, p0, Lcom/jo0sef/flow/Job;->cancel:Z

    iget-object v1, p0, Lcom/jo0sef/flow/Job;->v:Lcom/jo0sef/flow/Job;

    if-eqz v1, :cond_0

    iget-object v1, p0, Lcom/jo0sef/flow/Job;->v:Lcom/jo0sef/flow/Job;

    iput-boolean v0, v1, Lcom/jo0sef/flow/Job;->cancel:Z

    iget-object v1, p0, Lcom/jo0sef/flow/Job;->a:Lcom/jo0sef/flow/Job;

    iput-boolean v0, v1, Lcom/jo0sef/flow/Job;->cancel:Z

    :cond_0
    const/4 v0, 0x4

    .line 168
    iput v0, p0, Lcom/jo0sef/flow/Job;->state:I

    invoke-static {}, Lcom/jo0sef/flow/Mgr;->notifyChange()V

    return-void
.end method

.method static hdr(Lorg/json/JSONObject;)Ljava/util/Map;
    .locals 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lorg/json/JSONObject;",
            ")",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 127
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    if-nez p0, :cond_0

    const/4 p0, 0x0

    goto :goto_0

    :cond_0
    const-string v1, "headers"

    invoke-virtual {p0, v1}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object p0

    :goto_0
    if-eqz p0, :cond_1

    .line 128
    invoke-virtual {p0}, Lorg/json/JSONObject;->keys()Ljava/util/Iterator;

    move-result-object v1

    :goto_1
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_1

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/String;

    invoke-virtual {p0, v2}, Lorg/json/JSONObject;->opt(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v3

    invoke-static {v3}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v3

    invoke-interface {v0, v2, v3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_1

    :cond_1
    return-object v0
.end method

.method static synthetic lambda$addFormat$3(Lcom/jo0sef/flow/Job;)V
    .locals 0

    .line 148
    invoke-static {p0}, Lcom/jo0sef/flow/Mgr;->run(Lcom/jo0sef/flow/Job;)V

    return-void
.end method

.method static synthetic lambda$addFormat$4(Lcom/jo0sef/flow/Job;)V
    .locals 0

    .line 148
    invoke-static {p0}, Lcom/jo0sef/flow/Mgr;->run(Lcom/jo0sef/flow/Job;)V

    return-void
.end method

.method static synthetic lambda$launch$5(Lcom/jo0sef/flow/Job;)V
    .locals 0

    .line 155
    invoke-static {p0}, Lcom/jo0sef/flow/Mgr;->run(Lcom/jo0sef/flow/Job;)V

    return-void
.end method

.method static synthetic lambda$notifyChange$2()V
    .locals 2

    const/4 v0, 0x0

    .line 108
    sput-boolean v0, Lcom/jo0sef/flow/Mgr;->posted:Z

    new-instance v0, Ljava/util/ArrayList;

    sget-object v1, Lcom/jo0sef/flow/Mgr;->listeners:Ljava/util/List;

    invoke-direct {v0, v1}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    invoke-virtual {v0}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_0

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Runnable;

    invoke-interface {v1}, Ljava/lang/Runnable;->run()V

    goto :goto_0

    :cond_0
    sget-object v0, Lcom/jo0sef/flow/S;->ctx:Landroid/content/Context;

    invoke-static {v0}, Lcom/jo0sef/flow/FlowService;->sync(Landroid/content/Context;)V

    return-void
.end method

.method static synthetic lambda$onPartDone$8(Lcom/jo0sef/flow/Job;)V
    .locals 4

    .line 209
    invoke-static {}, Lcom/jo0sef/flow/S;->downloadsDir()Ljava/io/File;

    move-result-object v0

    iget-object v1, p0, Lcom/jo0sef/flow/Job;->name:Ljava/lang/String;

    invoke-static {v0, v1}, Lcom/jo0sef/flow/S;->unique(Ljava/io/File;Ljava/lang/String;)Ljava/io/File;

    move-result-object v0

    .line 210
    iget-object v1, p0, Lcom/jo0sef/flow/Job;->v:Lcom/jo0sef/flow/Job;

    iget-object v1, v1, Lcom/jo0sef/flow/Job;->path:Ljava/lang/String;

    iget-object v2, p0, Lcom/jo0sef/flow/Job;->a:Lcom/jo0sef/flow/Job;

    iget-object v2, v2, Lcom/jo0sef/flow/Job;->path:Ljava/lang/String;

    invoke-virtual {v0}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v3

    invoke-static {v1, v2, v3}, Lcom/jo0sef/flow/Media;->mux(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_0

    .line 212
    new-instance v1, Ljava/io/File;

    iget-object v2, p0, Lcom/jo0sef/flow/Job;->v:Lcom/jo0sef/flow/Job;

    iget-object v2, v2, Lcom/jo0sef/flow/Job;->path:Ljava/lang/String;

    invoke-direct {v1, v2}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1}, Ljava/io/File;->delete()Z

    new-instance v1, Ljava/io/File;

    iget-object v2, p0, Lcom/jo0sef/flow/Job;->a:Lcom/jo0sef/flow/Job;

    iget-object v2, v2, Lcom/jo0sef/flow/Job;->path:Ljava/lang/String;

    invoke-direct {v1, v2}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1}, Ljava/io/File;->delete()Z

    .line 213
    invoke-virtual {v0}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v1

    iput-object v1, p0, Lcom/jo0sef/flow/Job;->path:Ljava/lang/String;

    invoke-virtual {v0}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v1

    iput-object v1, p0, Lcom/jo0sef/flow/Job;->name:Ljava/lang/String;

    invoke-virtual {v0}, Ljava/io/File;->length()J

    move-result-wide v0

    iput-wide v0, p0, Lcom/jo0sef/flow/Job;->total:J

    iget-wide v0, p0, Lcom/jo0sef/flow/Job;->total:J

    iput-wide v0, p0, Lcom/jo0sef/flow/Job;->got:J

    goto :goto_0

    .line 215
    :cond_0
    invoke-virtual {v0}, Ljava/io/File;->delete()Z

    .line 216
    iget-object v0, p0, Lcom/jo0sef/flow/Job;->name:Ljava/lang/String;

    invoke-static {v0}, Lcom/jo0sef/flow/S;->baseName(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 217
    invoke-static {}, Lcom/jo0sef/flow/S;->downloadsDir()Ljava/io/File;

    move-result-object v1

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v3, " (video).mp4"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Lcom/jo0sef/flow/S;->unique(Ljava/io/File;Ljava/lang/String;)Ljava/io/File;

    move-result-object v1

    invoke-static {}, Lcom/jo0sef/flow/S;->downloadsDir()Ljava/io/File;

    move-result-object v2

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, " (audio).m4a"

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v2, v0}, Lcom/jo0sef/flow/S;->unique(Ljava/io/File;Ljava/lang/String;)Ljava/io/File;

    move-result-object v0

    .line 218
    new-instance v2, Ljava/io/File;

    iget-object v3, p0, Lcom/jo0sef/flow/Job;->v:Lcom/jo0sef/flow/Job;

    iget-object v3, v3, Lcom/jo0sef/flow/Job;->path:Ljava/lang/String;

    invoke-direct {v2, v3}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v1}, Ljava/io/File;->renameTo(Ljava/io/File;)Z

    new-instance v2, Ljava/io/File;

    iget-object v3, p0, Lcom/jo0sef/flow/Job;->a:Lcom/jo0sef/flow/Job;

    iget-object v3, v3, Lcom/jo0sef/flow/Job;->path:Ljava/lang/String;

    invoke-direct {v2, v3}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v0}, Ljava/io/File;->renameTo(Ljava/io/File;)Z

    .line 219
    invoke-virtual {v1}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/jo0sef/flow/Job;->path:Ljava/lang/String;

    invoke-virtual {v1}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/jo0sef/flow/Job;->name:Ljava/lang/String;

    invoke-virtual {v1}, Ljava/io/File;->length()J

    move-result-wide v0

    iput-wide v0, p0, Lcom/jo0sef/flow/Job;->total:J

    iget-wide v0, p0, Lcom/jo0sef/flow/Job;->total:J

    iput-wide v0, p0, Lcom/jo0sef/flow/Job;->got:J

    const-string v0, "Could not merge video and audio, saved as two files"

    const-string v1, "\u0645\u0639\u0631\u0641\u062a\u0634 \u0623\u062f\u0645\u062c \u0627\u0644\u0635\u0648\u062a \u0645\u0639 \u0627\u0644\u0641\u064a\u062f\u064a\u0648\u060c \u0627\u062a\u062d\u0641\u0638\u0648\u0627 \u0645\u0644\u0641\u064a\u0646"

    .line 220
    invoke-static {v0, v1}, Lcom/jo0sef/flow/S;->l(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/jo0sef/flow/Job;->note:Ljava/lang/String;

    :goto_0
    const/4 v0, 0x0

    .line 222
    iput-object v0, p0, Lcom/jo0sef/flow/Job;->v:Lcom/jo0sef/flow/Job;

    iput-object v0, p0, Lcom/jo0sef/flow/Job;->a:Lcom/jo0sef/flow/Job;

    const/4 v0, 0x2

    iput v0, p0, Lcom/jo0sef/flow/Job;->state:I

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    iput-wide v0, p0, Lcom/jo0sef/flow/Job;->date:J

    invoke-static {}, Lcom/jo0sef/flow/Mgr;->persist()V

    invoke-static {}, Lcom/jo0sef/flow/Mgr;->notifyChange()V

    return-void
.end method

.method static synthetic lambda$resumePending$0(Lcom/jo0sef/flow/Job;)V
    .locals 0

    .line 91
    invoke-static {p0}, Lcom/jo0sef/flow/Mgr;->run(Lcom/jo0sef/flow/Job;)V

    return-void
.end method

.method static synthetic lambda$resumePending$1(Lcom/jo0sef/flow/Job;)V
    .locals 0

    .line 91
    invoke-static {p0}, Lcom/jo0sef/flow/Mgr;->run(Lcom/jo0sef/flow/Job;)V

    return-void
.end method

.method static synthetic lambda$retry$6(Lcom/jo0sef/flow/Job;)V
    .locals 0

    .line 161
    invoke-static {p0}, Lcom/jo0sef/flow/Mgr;->run(Lcom/jo0sef/flow/Job;)V

    return-void
.end method

.method static synthetic lambda$saveCover$7(Ljava/lang/String;Ljava/lang/String;)V
    .locals 1

    const/16 v0, 0x258

    .line 202
    invoke-static {p0, v0}, Lcom/jo0sef/flow/Covers;->fetchJpeg(Ljava/lang/String;I)[B

    move-result-object p0

    if-eqz p0, :cond_0

    invoke-static {p1, p0}, Lcom/jo0sef/flow/Covers;->saveSidecar(Ljava/lang/String;[B)V

    sget-object p0, Lcom/jo0sef/flow/Mgr;->main:Landroid/os/Handler;

    new-instance p1, Lcom/jo0sef/flow/Mgr$$ExternalSyntheticLambda6;

    invoke-direct {p1}, Lcom/jo0sef/flow/Mgr$$ExternalSyntheticLambda6;-><init>()V

    invoke-virtual {p0, p1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    :cond_0
    return-void
.end method

.method static synthetic lambda$transfer$9(Lcom/jo0sef/flow/Job;Ljava/util/concurrent/atomic/AtomicInteger;Ljava/util/concurrent/atomic/AtomicLong;JJLjava/nio/channels/FileChannel;Ljava/lang/Object;[Ljava/lang/Exception;Ljava/util/concurrent/atomic/AtomicInteger;)V
    .locals 15

    move-object v1, p0

    .line 260
    :cond_0
    :goto_0
    :try_start_0
    iget-boolean v0, v1, Lcom/jo0sef/flow/Job;->cancel:Z

    if-nez v0, :cond_5

    invoke-virtual/range {p1 .. p1}, Ljava/util/concurrent/atomic/AtomicInteger;->get()I

    move-result v0

    if-nez v0, :cond_5

    .line 261
    invoke-virtual/range {p2 .. p4}, Ljava/util/concurrent/atomic/AtomicLong;->getAndAdd(J)J

    move-result-wide v2

    cmp-long v0, v2, p5

    if-ltz v0, :cond_1

    goto/16 :goto_5

    :cond_1
    const-wide/16 v4, 0x1

    sub-long v6, p5, v4

    add-long v8, v2, p3

    sub-long/2addr v8, v4

    .line 262
    invoke-static {v6, v7, v8, v9}, Ljava/lang/Math;->min(JJ)J

    move-result-wide v4

    const/4 v6, 0x0

    const/4 v0, 0x0

    move v7, v6

    move v8, v7

    :goto_1
    const/4 v9, 0x3

    if-ge v7, v9, :cond_4

    if-nez v8, :cond_4

    .line 263
    iget-boolean v9, v1, Lcom/jo0sef/flow/Job;->cancel:Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_2

    if-nez v9, :cond_4

    const-wide/16 v9, 0x0

    .line 265
    :try_start_1
    new-instance v11, Ljava/lang/StringBuilder;

    invoke-direct {v11}, Ljava/lang/StringBuilder;-><init>()V

    const-string v12, "bytes="

    invoke-virtual {v11, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v11, v2, v3}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v12, "-"

    invoke-virtual {v11, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v11, v4, v5}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v11}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v11

    invoke-static {p0, v11}, Lcom/jo0sef/flow/Mgr;->open(Lcom/jo0sef/flow/Job;Ljava/lang/String;)Ljava/net/HttpURLConnection;

    move-result-object v11

    .line 266
    invoke-virtual {v11}, Ljava/net/HttpURLConnection;->getResponseCode()I

    move-result v12

    const/16 v13, 0xce

    if-eq v12, v13, :cond_3

    const/16 v13, 0xc8

    if-ne v12, v13, :cond_2

    cmp-long v13, v2, v9

    if-nez v13, :cond_2

    goto :goto_2

    :cond_2
    invoke-virtual {v11}, Ljava/net/HttpURLConnection;->disconnect()V

    new-instance v0, Ljava/io/IOException;

    new-instance v11, Ljava/lang/StringBuilder;

    invoke-direct {v11}, Ljava/lang/StringBuilder;-><init>()V

    const-string v13, "HTTP "

    invoke-virtual {v11, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v11, v12}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v11}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v11

    invoke-direct {v0, v11}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 267
    :cond_3
    :goto_2
    invoke-virtual {v11}, Ljava/net/HttpURLConnection;->getInputStream()Ljava/io/InputStream;

    move-result-object v11
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_2

    move-object/from16 v12, p7

    :try_start_2
    invoke-static {p0, v11, v12, v2, v3}, Lcom/jo0sef/flow/Mgr;->writeAt(Lcom/jo0sef/flow/Job;Ljava/io/InputStream;Ljava/nio/channels/FileChannel;J)V
    :try_end_2
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_0
    .catchall {:try_start_2 .. :try_end_2} :catchall_2

    const/4 v8, 0x1

    goto :goto_4

    :catch_0
    move-exception v0

    goto :goto_3

    :catch_1
    move-exception v0

    move-object/from16 v12, p7

    .line 268
    :goto_3
    :try_start_3
    iget-wide v13, v1, Lcom/jo0sef/flow/Job;->got:J

    invoke-static {v9, v10, v13, v14}, Ljava/lang/Math;->max(JJ)J

    move-result-wide v9

    iput-wide v9, v1, Lcom/jo0sef/flow/Job;->got:J
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_2

    const-wide/16 v9, 0x320

    :try_start_4
    invoke-static {v9, v10}, Ljava/lang/Thread;->sleep(J)V
    :try_end_4
    .catch Ljava/lang/Exception; {:try_start_4 .. :try_end_4} :catch_2
    .catchall {:try_start_4 .. :try_end_4} :catchall_2

    :catch_2
    :goto_4
    add-int/lit8 v7, v7, 0x1

    goto :goto_1

    :cond_4
    move-object/from16 v12, p7

    if-nez v8, :cond_0

    .line 270
    :try_start_5
    iget-boolean v2, v1, Lcom/jo0sef/flow/Job;->cancel:Z

    if-nez v2, :cond_0

    monitor-enter p8
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_2

    :try_start_6
    aput-object v0, p9, v6

    monitor-exit p8
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_0

    :try_start_7
    invoke-virtual/range {p1 .. p1}, Ljava/util/concurrent/atomic/AtomicInteger;->incrementAndGet()I
    :try_end_7
    .catchall {:try_start_7 .. :try_end_7} :catchall_2

    goto/16 :goto_0

    :catchall_0
    move-exception v0

    :try_start_8
    monitor-exit p8
    :try_end_8
    .catchall {:try_start_8 .. :try_end_8} :catchall_0

    :try_start_9
    throw v0
    :try_end_9
    .catchall {:try_start_9 .. :try_end_9} :catchall_2

    .line 272
    :cond_5
    :goto_5
    monitor-enter p8

    :try_start_a
    invoke-virtual/range {p10 .. p10}, Ljava/util/concurrent/atomic/AtomicInteger;->decrementAndGet()I

    move-result v0

    if-nez v0, :cond_6

    invoke-virtual/range {p8 .. p8}, Ljava/lang/Object;->notifyAll()V

    :cond_6
    monitor-exit p8

    return-void

    :catchall_1
    move-exception v0

    monitor-exit p8
    :try_end_a
    .catchall {:try_start_a .. :try_end_a} :catchall_1

    throw v0

    :catchall_2
    move-exception v0

    monitor-enter p8

    :try_start_b
    invoke-virtual/range {p10 .. p10}, Ljava/util/concurrent/atomic/AtomicInteger;->decrementAndGet()I

    move-result v1

    if-nez v1, :cond_7

    invoke-virtual/range {p8 .. p8}, Ljava/lang/Object;->notifyAll()V

    :cond_7
    monitor-exit p8
    :try_end_b
    .catchall {:try_start_b .. :try_end_b} :catchall_3

    throw v0

    :catchall_3
    move-exception v0

    :try_start_c
    monitor-exit p8
    :try_end_c
    .catchall {:try_start_c .. :try_end_c} :catchall_3

    throw v0
.end method

.method static launch(Lcom/jo0sef/flow/Job;)Lcom/jo0sef/flow/Job;
    .locals 3

    .line 153
    sget-object v0, Lcom/jo0sef/flow/S;->sp:Landroid/content/SharedPreferences;

    const-string v1, "wifionly"

    const/4 v2, 0x0

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-static {}, Lcom/jo0sef/flow/Mgr;->onMobile()Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 v0, 0x3

    iput v0, p0, Lcom/jo0sef/flow/Job;->state:I

    const-string v0, "Wi-Fi only is on and you are on mobile data"

    const-string v1, "\u0648\u0636\u0639 \u0627\u0644\u0648\u0627\u064a \u0641\u0627\u064a \u0628\u0633 \u0634\u063a\u0627\u0644 \u0648\u0625\u0646\u062a \u0639\u0644\u0649 \u062f\u0627\u062a\u0627 \u0627\u0644\u0645\u0648\u0628\u0627\u064a\u0644"

    invoke-static {v0, v1}, Lcom/jo0sef/flow/S;->l(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/jo0sef/flow/Job;->err:Ljava/lang/String;

    invoke-static {}, Lcom/jo0sef/flow/Mgr;->notifyChange()V

    return-object p0

    :cond_0
    const/4 v0, 0x1

    .line 154
    iput v0, p0, Lcom/jo0sef/flow/Job;->state:I

    const/4 v0, 0x0

    iput-object v0, p0, Lcom/jo0sef/flow/Job;->err:Ljava/lang/String;

    const-wide/16 v0, 0x0

    iput-wide v0, p0, Lcom/jo0sef/flow/Job;->got:J

    iput-boolean v2, p0, Lcom/jo0sef/flow/Job;->cancel:Z

    .line 155
    sget-object v0, Lcom/jo0sef/flow/Mgr;->pool:Ljava/util/concurrent/ExecutorService;

    new-instance v1, Lcom/jo0sef/flow/Mgr$$ExternalSyntheticLambda3;

    invoke-direct {v1, p0}, Lcom/jo0sef/flow/Mgr$$ExternalSyntheticLambda3;-><init>(Lcom/jo0sef/flow/Job;)V

    invoke-interface {v0, v1}, Ljava/util/concurrent/ExecutorService;->execute(Ljava/lang/Runnable;)V

    invoke-static {}, Lcom/jo0sef/flow/Mgr;->notifyChange()V

    return-object p0
.end method

.method static load()V
    .locals 6

    .line 59
    sget-boolean v0, Lcom/jo0sef/flow/Mgr;->loaded:Z

    if-eqz v0, :cond_0

    return-void

    :cond_0
    const/4 v0, 0x1

    sput-boolean v0, Lcom/jo0sef/flow/Mgr;->loaded:Z

    .line 61
    :try_start_0
    new-instance v0, Lorg/json/JSONArray;

    sget-object v1, Lcom/jo0sef/flow/S;->sp:Landroid/content/SharedPreferences;

    const-string v2, "jobs"

    const-string v3, "[]"

    invoke-interface {v1, v2, v3}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Lorg/json/JSONArray;-><init>(Ljava/lang/String;)V

    const/4 v1, 0x0

    .line 62
    :goto_0
    invoke-virtual {v0}, Lorg/json/JSONArray;->length()I

    move-result v2

    if-ge v1, v2, :cond_2

    .line 63
    invoke-virtual {v0, v1}, Lorg/json/JSONArray;->getJSONObject(I)Lorg/json/JSONObject;

    move-result-object v2

    new-instance v3, Lcom/jo0sef/flow/Job;

    invoke-direct {v3}, Lcom/jo0sef/flow/Job;-><init>()V

    const-string v4, "id"

    invoke-virtual {v2, v4}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    iput-object v4, v3, Lcom/jo0sef/flow/Job;->id:Ljava/lang/String;

    const-string v4, "name"

    invoke-virtual {v2, v4}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    iput-object v4, v3, Lcom/jo0sef/flow/Job;->name:Ljava/lang/String;

    const-string v4, "path"

    invoke-virtual {v2, v4}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    iput-object v4, v3, Lcom/jo0sef/flow/Job;->path:Ljava/lang/String;

    const-string v4, "total"

    .line 64
    invoke-virtual {v2, v4}, Lorg/json/JSONObject;->optLong(Ljava/lang/String;)J

    move-result-wide v4

    iput-wide v4, v3, Lcom/jo0sef/flow/Job;->total:J

    iget-wide v4, v3, Lcom/jo0sef/flow/Job;->total:J

    iput-wide v4, v3, Lcom/jo0sef/flow/Job;->got:J

    const-string v4, "date"

    invoke-virtual {v2, v4}, Lorg/json/JSONObject;->optLong(Ljava/lang/String;)J

    move-result-wide v4

    iput-wide v4, v3, Lcom/jo0sef/flow/Job;->date:J

    const-string v4, "note"

    const/4 v5, 0x0

    invoke-virtual {v2, v4, v5}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    iput-object v2, v3, Lcom/jo0sef/flow/Job;->note:Ljava/lang/String;

    const/4 v2, 0x2

    iput v2, v3, Lcom/jo0sef/flow/Job;->state:I

    .line 65
    new-instance v2, Ljava/io/File;

    iget-object v4, v3, Lcom/jo0sef/flow/Job;->path:Ljava/lang/String;

    invoke-direct {v2, v4}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2}, Ljava/io/File;->exists()Z

    move-result v2

    if-eqz v2, :cond_1

    sget-object v2, Lcom/jo0sef/flow/Mgr;->jobs:Ljava/util/List;

    invoke-interface {v2, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    :cond_1
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :catch_0
    :cond_2
    return-void
.end method

.method static nameFromUrl(Ljava/lang/String;)Ljava/lang/String;
    .locals 1

    .line 123
    :try_start_0
    new-instance v0, Ljava/net/URL;

    invoke-direct {v0, p0}, Ljava/net/URL;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/net/URL;->getPath()Ljava/lang/String;

    move-result-object p0

    const/16 v0, 0x2f

    invoke-virtual {p0, v0}, Ljava/lang/String;->lastIndexOf(I)I

    move-result v0

    add-int/lit8 v0, v0, 0x1

    invoke-virtual {p0, v0}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object p0

    const-string v0, "UTF-8"

    invoke-static {p0, v0}, Ljava/net/URLDecoder;->decode(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_0

    invoke-static {p0}, Lcom/jo0sef/flow/S;->safeName(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return-object p0

    :catch_0
    :cond_0
    const-string p0, "download"

    return-object p0
.end method

.method static notifyChange()V
    .locals 4

    invoke-static {}, Lcom/jo0sef/flow/ToolsFix;->autoSave()V


    .line 106
    sget-boolean v0, Lcom/jo0sef/flow/Mgr;->posted:Z

    if-eqz v0, :cond_0

    return-void

    :cond_0
    const/4 v0, 0x1

    sput-boolean v0, Lcom/jo0sef/flow/Mgr;->posted:Z

    .line 107
    invoke-static {}, Lcom/jo0sef/flow/Mgr;->persistPending()V

    .line 108
    sget-object v0, Lcom/jo0sef/flow/Mgr;->main:Landroid/os/Handler;

    new-instance v1, Lcom/jo0sef/flow/Mgr$$ExternalSyntheticLambda2;

    invoke-direct {v1}, Lcom/jo0sef/flow/Mgr$$ExternalSyntheticLambda2;-><init>()V

    const-wide/16 v2, 0xfa

    invoke-virtual {v0, v1, v2, v3}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    return-void
.end method

.method static onMobile()Z
    .locals 2

    .line 113
    :try_start_0
    sget-object v0, Lcom/jo0sef/flow/S;->ctx:Landroid/content/Context;

    const-string v1, "connectivity"

    invoke-virtual {v0, v1}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/net/ConnectivityManager;

    invoke-virtual {v0}, Landroid/net/ConnectivityManager;->isActiveNetworkMetered()Z

    move-result v0
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return v0

    :catch_0
    const/4 v0, 0x0

    return v0
.end method

.method static onPartDone(Lcom/jo0sef/flow/Job;)V
    .locals 3

    .line 205
    iget-object v0, p0, Lcom/jo0sef/flow/Job;->v:Lcom/jo0sef/flow/Job;

    iget v0, v0, Lcom/jo0sef/flow/Job;->state:I

    const/4 v1, 0x2

    if-ne v0, v1, :cond_3

    iget-object v0, p0, Lcom/jo0sef/flow/Job;->a:Lcom/jo0sef/flow/Job;

    iget v0, v0, Lcom/jo0sef/flow/Job;->state:I

    if-eq v0, v1, :cond_0

    goto :goto_1

    .line 206
    :cond_0
    iget v0, p0, Lcom/jo0sef/flow/Job;->state:I

    const/4 v2, 0x5

    if-eq v0, v2, :cond_2

    iget v0, p0, Lcom/jo0sef/flow/Job;->state:I

    if-ne v0, v1, :cond_1

    goto :goto_0

    .line 207
    :cond_1
    iput v2, p0, Lcom/jo0sef/flow/Job;->state:I

    invoke-static {}, Lcom/jo0sef/flow/Mgr;->notifyChange()V

    .line 208
    sget-object v0, Lcom/jo0sef/flow/Mgr;->pool:Ljava/util/concurrent/ExecutorService;

    new-instance v1, Lcom/jo0sef/flow/Mgr$$ExternalSyntheticLambda0;

    invoke-direct {v1, p0}, Lcom/jo0sef/flow/Mgr$$ExternalSyntheticLambda0;-><init>(Lcom/jo0sef/flow/Job;)V

    invoke-interface {v0, v1}, Ljava/util/concurrent/ExecutorService;->execute(Ljava/lang/Runnable;)V

    :cond_2
    :goto_0
    return-void

    .line 205
    :cond_3
    :goto_1
    invoke-static {}, Lcom/jo0sef/flow/Mgr;->notifyChange()V

    return-void
.end method

.method static open(Lcom/jo0sef/flow/Job;Ljava/lang/String;)Ljava/net/HttpURLConnection;
    .locals 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 227
    new-instance v0, Ljava/net/URL;

    iget-object v1, p0, Lcom/jo0sef/flow/Job;->url:Ljava/lang/String;

    invoke-direct {v0, v1}, Ljava/net/URL;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/net/URL;->openConnection()Ljava/net/URLConnection;

    move-result-object v0

    check-cast v0, Ljava/net/HttpURLConnection;

    const/16 v1, 0x3a98

    .line 228
    invoke-virtual {v0, v1}, Ljava/net/HttpURLConnection;->setConnectTimeout(I)V

    const/16 v1, 0x7530

    invoke-virtual {v0, v1}, Ljava/net/HttpURLConnection;->setReadTimeout(I)V

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Ljava/net/HttpURLConnection;->setInstanceFollowRedirects(Z)V

    .line 230
    iget-object p0, p0, Lcom/jo0sef/flow/Job;->headers:Ljava/util/Map;

    invoke-interface {p0}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object p0

    invoke-interface {p0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object p0

    const/4 v2, 0x0

    :cond_0
    :goto_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_1

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/util/Map$Entry;

    invoke-interface {v3}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/String;

    invoke-interface {v3}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/lang/String;

    invoke-virtual {v0, v4, v5}, Ljava/net/HttpURLConnection;->setRequestProperty(Ljava/lang/String;Ljava/lang/String;)V

    invoke-interface {v3}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/String;

    const-string v4, "user-agent"

    invoke-virtual {v3, v4}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_0

    move v2, v1

    goto :goto_0

    :cond_1
    if-nez v2, :cond_2

    const-string p0, "User-Agent"

    const-string v1, "Mozilla/5.0 (Linux; Android 13; Pixel 7) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/120.0.0.0 Mobile Safari/537.36"

    .line 231
    invoke-virtual {v0, p0, v1}, Ljava/net/HttpURLConnection;->setRequestProperty(Ljava/lang/String;Ljava/lang/String;)V

    :cond_2
    const-string p0, "Accept-Encoding"

    const-string v1, "identity"

    .line 232
    invoke-virtual {v0, p0, v1}, Ljava/net/HttpURLConnection;->setRequestProperty(Ljava/lang/String;Ljava/lang/String;)V

    if-eqz p1, :cond_3

    const-string p0, "Range"

    .line 233
    invoke-virtual {v0, p0, p1}, Ljava/net/HttpURLConnection;->setRequestProperty(Ljava/lang/String;Ljava/lang/String;)V

    :cond_3
    return-object v0
.end method

.method static part(Lcom/jo0sef/flow/Job;)Lorg/json/JSONObject;
    .locals 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 69
    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0}, Lorg/json/JSONObject;-><init>()V

    const-string v1, "url"

    iget-object v2, p0, Lcom/jo0sef/flow/Job;->url:Ljava/lang/String;

    invoke-virtual {v0, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string v1, "name"

    iget-object v2, p0, Lcom/jo0sef/flow/Job;->name:Ljava/lang/String;

    invoke-virtual {v0, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string v1, "chunk"

    iget-wide v2, p0, Lcom/jo0sef/flow/Job;->chunk:J

    invoke-virtual {v0, v1, v2, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;J)Lorg/json/JSONObject;

    const-string v1, "size"

    iget-wide v2, p0, Lcom/jo0sef/flow/Job;->knownSize:J

    invoke-virtual {v0, v1, v2, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;J)Lorg/json/JSONObject;

    new-instance v1, Lorg/json/JSONObject;

    iget-object p0, p0, Lcom/jo0sef/flow/Job;->headers:Ljava/util/Map;

    invoke-direct {v1, p0}, Lorg/json/JSONObject;-><init>(Ljava/util/Map;)V

    const-string p0, "headers"

    invoke-virtual {v0, p0, v1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    return-object v0
.end method

.method static persist()V
    .locals 7

    invoke-static {}, Lcom/jo0sef/flow/ToolsFix;->autoSave()V

    .line 98
    :try_start_0
    new-instance v0, Lorg/json/JSONArray;

    invoke-direct {v0}, Lorg/json/JSONArray;-><init>()V

    .line 99
    sget-object v1, Lcom/jo0sef/flow/Mgr;->jobs:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :cond_0
    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_2

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/jo0sef/flow/Job;

    iget v3, v2, Lcom/jo0sef/flow/Job;->state:I

    const/4 v4, 0x2

    if-ne v3, v4, :cond_0

    iget-boolean v3, v2, Lcom/jo0sef/flow/Job;->hidden:Z

    if-nez v3, :cond_0

    iget-object v3, v2, Lcom/jo0sef/flow/Job;->path:Ljava/lang/String;

    if-eqz v3, :cond_0

    .line 100
    new-instance v3, Lorg/json/JSONObject;

    invoke-direct {v3}, Lorg/json/JSONObject;-><init>()V

    const-string v4, "id"

    iget-object v5, v2, Lcom/jo0sef/flow/Job;->id:Ljava/lang/String;

    invoke-virtual {v3, v4, v5}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string v4, "name"

    iget-object v5, v2, Lcom/jo0sef/flow/Job;->name:Ljava/lang/String;

    invoke-virtual {v3, v4, v5}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string v4, "path"

    iget-object v5, v2, Lcom/jo0sef/flow/Job;->path:Ljava/lang/String;

    invoke-virtual {v3, v4, v5}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string v4, "total"

    iget-wide v5, v2, Lcom/jo0sef/flow/Job;->total:J

    invoke-virtual {v3, v4, v5, v6}, Lorg/json/JSONObject;->put(Ljava/lang/String;J)Lorg/json/JSONObject;

    const-string v4, "date"

    iget-wide v5, v2, Lcom/jo0sef/flow/Job;->date:J

    invoke-virtual {v3, v4, v5, v6}, Lorg/json/JSONObject;->put(Ljava/lang/String;J)Lorg/json/JSONObject;

    const-string v4, "note"

    iget-object v5, v2, Lcom/jo0sef/flow/Job;->note:Ljava/lang/String;

    if-nez v5, :cond_1

    const-string v2, ""

    goto :goto_1

    :cond_1
    iget-object v2, v2, Lcom/jo0sef/flow/Job;->note:Ljava/lang/String;

    :goto_1
    invoke-virtual {v3, v4, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    invoke-virtual {v0, v3}, Lorg/json/JSONArray;->put(Ljava/lang/Object;)Lorg/json/JSONArray;

    goto :goto_0

    .line 102
    :cond_2
    sget-object v1, Lcom/jo0sef/flow/S;->sp:Landroid/content/SharedPreferences;

    invoke-interface {v1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v1

    const-string v2, "jobs"

    invoke-virtual {v0}, Lorg/json/JSONArray;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-interface {v1, v2, v0}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->apply()V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    :catch_0
    return-void
.end method

.method static persistPending()V
    .locals 7

    .line 74
    :try_start_0
    new-instance v0, Lorg/json/JSONArray;

    invoke-direct {v0}, Lorg/json/JSONArray;-><init>()V

    .line 75
    sget-object v1, Lcom/jo0sef/flow/Mgr;->jobs:Ljava/util/List;

    monitor-enter v1
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    :try_start_1
    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :cond_0
    :goto_0
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_4

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/jo0sef/flow/Job;

    iget-boolean v4, v3, Lcom/jo0sef/flow/Job;->hidden:Z

    if-nez v4, :cond_0

    iget v4, v3, Lcom/jo0sef/flow/Job;->state:I

    if-eqz v4, :cond_1

    iget v4, v3, Lcom/jo0sef/flow/Job;->state:I

    const/4 v5, 0x1

    if-eq v4, v5, :cond_1

    iget v4, v3, Lcom/jo0sef/flow/Job;->state:I

    const/4 v5, 0x5

    if-ne v4, v5, :cond_0

    .line 76
    :cond_1
    new-instance v4, Lorg/json/JSONObject;

    invoke-direct {v4}, Lorg/json/JSONObject;-><init>()V

    const-string v5, "name"

    iget-object v6, v3, Lcom/jo0sef/flow/Job;->name:Ljava/lang/String;

    invoke-virtual {v4, v5, v6}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string v5, "thumb"

    iget-object v6, v3, Lcom/jo0sef/flow/Job;->thumb:Ljava/lang/String;

    if-nez v6, :cond_2

    const-string v6, ""

    goto :goto_1

    :cond_2
    iget-object v6, v3, Lcom/jo0sef/flow/Job;->thumb:Ljava/lang/String;

    :goto_1
    invoke-virtual {v4, v5, v6}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string v5, "xa"

    iget-boolean v6, v3, Lcom/jo0sef/flow/Job;->extractAudio:Z

    invoke-virtual {v4, v5, v6}, Lorg/json/JSONObject;->put(Ljava/lang/String;Z)Lorg/json/JSONObject;

    .line 77
    iget-object v5, v3, Lcom/jo0sef/flow/Job;->v:Lcom/jo0sef/flow/Job;

    if-eqz v5, :cond_3

    const-string v5, "v"

    iget-object v6, v3, Lcom/jo0sef/flow/Job;->v:Lcom/jo0sef/flow/Job;

    invoke-static {v6}, Lcom/jo0sef/flow/Mgr;->part(Lcom/jo0sef/flow/Job;)Lorg/json/JSONObject;

    move-result-object v6

    invoke-virtual {v4, v5, v6}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string v5, "a"

    iget-object v3, v3, Lcom/jo0sef/flow/Job;->a:Lcom/jo0sef/flow/Job;

    invoke-static {v3}, Lcom/jo0sef/flow/Mgr;->part(Lcom/jo0sef/flow/Job;)Lorg/json/JSONObject;

    move-result-object v3

    :goto_2
    invoke-virtual {v4, v5, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    goto :goto_3

    :cond_3
    iget-object v5, v3, Lcom/jo0sef/flow/Job;->url:Ljava/lang/String;

    if-eqz v5, :cond_0

    const-string v5, "main"

    invoke-static {v3}, Lcom/jo0sef/flow/Mgr;->part(Lcom/jo0sef/flow/Job;)Lorg/json/JSONObject;

    move-result-object v3

    goto :goto_2

    .line 78
    :goto_3
    invoke-virtual {v0, v4}, Lorg/json/JSONArray;->put(Ljava/lang/Object;)Lorg/json/JSONArray;

    goto :goto_0

    :cond_4
    monitor-exit v1
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 79
    :try_start_2
    sget-object v1, Lcom/jo0sef/flow/S;->sp:Landroid/content/SharedPreferences;

    invoke-interface {v1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v1

    const-string v2, "pending"

    invoke-virtual {v0}, Lorg/json/JSONArray;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-interface {v1, v2, v0}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->apply()V
    :try_end_2
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_0

    goto :goto_4

    :catchall_0
    move-exception v0

    .line 78
    :try_start_3
    monitor-exit v1
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    :try_start_4
    throw v0
    :try_end_4
    .catch Ljava/lang/Exception; {:try_start_4 .. :try_end_4} :catch_0

    :catch_0
    :goto_4
    return-void
.end method

.method static remove(Lcom/jo0sef/flow/Job;)V
    .locals 1

    .line 171
    invoke-static {p0}, Lcom/jo0sef/flow/Mgr;->cancel(Lcom/jo0sef/flow/Job;)V

    sget-object v0, Lcom/jo0sef/flow/Mgr;->jobs:Ljava/util/List;

    monitor-enter v0

    :try_start_0
    invoke-interface {v0, p0}, Ljava/util/List;->remove(Ljava/lang/Object;)Z

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    invoke-static {}, Lcom/jo0sef/flow/Mgr;->persist()V

    invoke-static {}, Lcom/jo0sef/flow/Mgr;->notifyChange()V

    return-void

    :catchall_0
    move-exception p0

    :try_start_1
    monitor-exit v0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw p0
.end method

.method static resumePending()V
    .locals 8

    .line 84
    :try_start_0
    new-instance v0, Lorg/json/JSONArray;

    sget-object v1, Lcom/jo0sef/flow/S;->sp:Landroid/content/SharedPreferences;

    const-string v2, "pending"

    const-string v3, "[]"

    invoke-interface {v1, v2, v3}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Lorg/json/JSONArray;-><init>(Ljava/lang/String;)V

    sget-object v1, Lcom/jo0sef/flow/S;->sp:Landroid/content/SharedPreferences;

    invoke-interface {v1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v1

    const-string v2, "pending"

    const-string v3, "[]"

    invoke-interface {v1, v2, v3}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object v1

    invoke-interface {v1}, Landroid/content/SharedPreferences$Editor;->apply()V

    const/4 v1, 0x0

    move v2, v1

    .line 85
    :goto_0
    invoke-virtual {v0}, Lorg/json/JSONArray;->length()I

    move-result v3

    if-ge v2, v3, :cond_2

    .line 86
    invoke-virtual {v0, v2}, Lorg/json/JSONArray;->getJSONObject(I)Lorg/json/JSONObject;

    move-result-object v3

    const-string v4, "main"

    .line 87
    invoke-virtual {v3, v4}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    move-result v4

    if-eqz v4, :cond_0

    const-string v4, "main"

    invoke-virtual {v3, v4}, Lorg/json/JSONObject;->getJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v4

    invoke-static {v4}, Lcom/jo0sef/flow/Mgr;->unpart(Lorg/json/JSONObject;)Lcom/jo0sef/flow/Job;

    move-result-object v4

    const-string v5, "name"

    iget-object v6, v4, Lcom/jo0sef/flow/Job;->name:Ljava/lang/String;

    invoke-virtual {v3, v5, v6}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    iput-object v5, v4, Lcom/jo0sef/flow/Job;->name:Ljava/lang/String;

    const-string v5, "thumb"

    invoke-virtual {v3, v5}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    iput-object v5, v4, Lcom/jo0sef/flow/Job;->thumb:Ljava/lang/String;

    const-string v5, "xa"

    invoke-virtual {v3, v5}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;)Z

    move-result v3

    iput-boolean v3, v4, Lcom/jo0sef/flow/Job;->extractAudio:Z

    sget-object v3, Lcom/jo0sef/flow/Mgr;->jobs:Ljava/util/List;

    monitor-enter v3
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    :try_start_1
    invoke-interface {v3, v1, v4}, Ljava/util/List;->add(ILjava/lang/Object;)V

    monitor-exit v3
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    :try_start_2
    invoke-static {v4}, Lcom/jo0sef/flow/Mgr;->launch(Lcom/jo0sef/flow/Job;)Lcom/jo0sef/flow/Job;
    :try_end_2
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_0

    goto :goto_1

    :catchall_0
    move-exception v0

    :try_start_3
    monitor-exit v3
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    :try_start_4
    throw v0

    :cond_0
    const-string v4, "v"

    .line 88
    invoke-virtual {v3, v4}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    move-result v4

    if-eqz v4, :cond_1

    .line 89
    new-instance v4, Lcom/jo0sef/flow/Job;

    invoke-direct {v4}, Lcom/jo0sef/flow/Job;-><init>()V

    const-string v5, "name"

    invoke-virtual {v3, v5}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    iput-object v5, v4, Lcom/jo0sef/flow/Job;->name:Ljava/lang/String;

    const-string v5, "thumb"

    invoke-virtual {v3, v5}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    iput-object v5, v4, Lcom/jo0sef/flow/Job;->thumb:Ljava/lang/String;

    const/4 v5, 0x1

    iput v5, v4, Lcom/jo0sef/flow/Job;->state:I

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v6

    iput-wide v6, v4, Lcom/jo0sef/flow/Job;->date:J

    const-string v6, "v"

    .line 90
    invoke-virtual {v3, v6}, Lorg/json/JSONObject;->getJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v6

    invoke-static {v6}, Lcom/jo0sef/flow/Mgr;->unpart(Lorg/json/JSONObject;)Lcom/jo0sef/flow/Job;

    move-result-object v6

    iput-boolean v5, v6, Lcom/jo0sef/flow/Job;->hidden:Z

    iput-object v4, v6, Lcom/jo0sef/flow/Job;->parent:Lcom/jo0sef/flow/Job;

    const-string v7, "a"

    invoke-virtual {v3, v7}, Lorg/json/JSONObject;->getJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v3

    invoke-static {v3}, Lcom/jo0sef/flow/Mgr;->unpart(Lorg/json/JSONObject;)Lcom/jo0sef/flow/Job;

    move-result-object v3

    iput-boolean v5, v3, Lcom/jo0sef/flow/Job;->hidden:Z

    iput-object v4, v3, Lcom/jo0sef/flow/Job;->parent:Lcom/jo0sef/flow/Job;

    iput-object v6, v4, Lcom/jo0sef/flow/Job;->v:Lcom/jo0sef/flow/Job;

    iput-object v3, v4, Lcom/jo0sef/flow/Job;->a:Lcom/jo0sef/flow/Job;

    .line 91
    sget-object v5, Lcom/jo0sef/flow/Mgr;->jobs:Ljava/util/List;

    monitor-enter v5
    :try_end_4
    .catch Ljava/lang/Exception; {:try_start_4 .. :try_end_4} :catch_0

    :try_start_5
    invoke-interface {v5, v1, v4}, Ljava/util/List;->add(ILjava/lang/Object;)V

    monitor-exit v5
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_1

    :try_start_6
    sget-object v4, Lcom/jo0sef/flow/Mgr;->pool:Ljava/util/concurrent/ExecutorService;

    new-instance v5, Lcom/jo0sef/flow/Mgr$$ExternalSyntheticLambda9;

    invoke-direct {v5, v6}, Lcom/jo0sef/flow/Mgr$$ExternalSyntheticLambda9;-><init>(Lcom/jo0sef/flow/Job;)V

    invoke-interface {v4, v5}, Ljava/util/concurrent/ExecutorService;->execute(Ljava/lang/Runnable;)V

    new-instance v5, Lcom/jo0sef/flow/Mgr$$ExternalSyntheticLambda10;

    invoke-direct {v5, v3}, Lcom/jo0sef/flow/Mgr$$ExternalSyntheticLambda10;-><init>(Lcom/jo0sef/flow/Job;)V

    invoke-interface {v4, v5}, Ljava/util/concurrent/ExecutorService;->execute(Ljava/lang/Runnable;)V

    invoke-static {}, Lcom/jo0sef/flow/Mgr;->notifyChange()V
    :try_end_6
    .catch Ljava/lang/Exception; {:try_start_6 .. :try_end_6} :catch_0

    goto :goto_1

    :catchall_1
    move-exception v0

    :try_start_7
    monitor-exit v5
    :try_end_7
    .catchall {:try_start_7 .. :try_end_7} :catchall_1

    :try_start_8
    throw v0
    :try_end_8
    .catch Ljava/lang/Exception; {:try_start_8 .. :try_end_8} :catch_0

    :cond_1
    :goto_1
    add-int/lit8 v2, v2, 0x1

    goto/16 :goto_0

    :catch_0
    :cond_2
    return-void
.end method

.method static retry(Lcom/jo0sef/flow/Job;)V
    .locals 8

    .line 159
    iget-object v0, p0, Lcom/jo0sef/flow/Job;->v:Lcom/jo0sef/flow/Job;

    if-eqz v0, :cond_2

    const/4 v0, 0x0

    .line 160
    iput-object v0, p0, Lcom/jo0sef/flow/Job;->err:Ljava/lang/String;

    const/4 v1, 0x1

    iput v1, p0, Lcom/jo0sef/flow/Job;->state:I

    .line 161
    iget-object v2, p0, Lcom/jo0sef/flow/Job;->v:Lcom/jo0sef/flow/Job;

    iget-object p0, p0, Lcom/jo0sef/flow/Job;->a:Lcom/jo0sef/flow/Job;

    filled-new-array {v2, p0}, [Lcom/jo0sef/flow/Job;

    move-result-object p0

    const/4 v2, 0x0

    move v3, v2

    :goto_0
    const/4 v4, 0x2

    if-ge v3, v4, :cond_1

    aget-object v5, p0, v3

    iget v6, v5, Lcom/jo0sef/flow/Job;->state:I

    if-eq v6, v4, :cond_0

    iput v1, v5, Lcom/jo0sef/flow/Job;->state:I

    iput-object v0, v5, Lcom/jo0sef/flow/Job;->err:Ljava/lang/String;

    const-wide/16 v6, 0x0

    iput-wide v6, v5, Lcom/jo0sef/flow/Job;->got:J

    iput-boolean v2, v5, Lcom/jo0sef/flow/Job;->cancel:Z

    sget-object v4, Lcom/jo0sef/flow/Mgr;->pool:Ljava/util/concurrent/ExecutorService;

    new-instance v6, Lcom/jo0sef/flow/Mgr$$ExternalSyntheticLambda1;

    invoke-direct {v6, v5}, Lcom/jo0sef/flow/Mgr$$ExternalSyntheticLambda1;-><init>(Lcom/jo0sef/flow/Job;)V

    invoke-interface {v4, v6}, Ljava/util/concurrent/ExecutorService;->execute(Ljava/lang/Runnable;)V

    :cond_0
    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    .line 162
    :cond_1
    invoke-static {}, Lcom/jo0sef/flow/Mgr;->notifyChange()V

    return-void

    .line 164
    :cond_2
    invoke-static {p0}, Lcom/jo0sef/flow/Mgr;->launch(Lcom/jo0sef/flow/Job;)Lcom/jo0sef/flow/Job;

    return-void
.end method

.method static run(Lcom/jo0sef/flow/Job;)V
    .locals 7

    .line 176
    iget-boolean v0, p0, Lcom/jo0sef/flow/Job;->hidden:Z

    if-eqz v0, :cond_0

    invoke-static {}, Lcom/jo0sef/flow/S;->tempDir()Ljava/io/File;

    move-result-object v0

    goto :goto_0

    :cond_0
    invoke-static {}, Lcom/jo0sef/flow/S;->downloadsDir()Ljava/io/File;

    move-result-object v0

    .line 178
    :goto_0
    iget-boolean v1, p0, Lcom/jo0sef/flow/Job;->hidden:Z

    if-eqz v1, :cond_1

    new-instance v1, Ljava/io/File;

    invoke-static {}, Lcom/jo0sef/flow/S;->tempDir()Ljava/io/File;

    move-result-object v2

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v4, p0, Lcom/jo0sef/flow/Job;->parent:Lcom/jo0sef/flow/Job;

    iget-object v4, v4, Lcom/jo0sef/flow/Job;->id:Ljava/lang/String;

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v4, "-"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v4, p0, Lcom/jo0sef/flow/Job;->name:Ljava/lang/String;

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-direct {v1, v2, v3}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    goto :goto_1

    .line 179
    :cond_1
    iget-object v1, p0, Lcom/jo0sef/flow/Job;->name:Ljava/lang/String;

    invoke-static {v0, v1}, Lcom/jo0sef/flow/S;->unique(Ljava/io/File;Ljava/lang/String;)Ljava/io/File;

    move-result-object v1

    .line 180
    :goto_1
    invoke-virtual {v1}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v2

    iput-object v2, p0, Lcom/jo0sef/flow/Job;->path:Ljava/lang/String;

    const/4 v2, 0x1

    iput v2, p0, Lcom/jo0sef/flow/Job;->state:I

    const/4 v2, 0x4

    .line 182
    :try_start_0
    invoke-static {p0, v1}, Lcom/jo0sef/flow/Mgr;->transfer(Lcom/jo0sef/flow/Job;Ljava/io/File;)V

    .line 183
    iget-boolean v3, p0, Lcom/jo0sef/flow/Job;->cancel:Z

    if-eqz v3, :cond_2

    invoke-virtual {v1}, Ljava/io/File;->delete()Z

    iput v2, p0, Lcom/jo0sef/flow/Job;->state:I

    invoke-static {}, Lcom/jo0sef/flow/Mgr;->notifyChange()V

    return-void

    .line 184
    :cond_2
    invoke-virtual {v1}, Ljava/io/File;->length()J

    move-result-wide v3

    iput-wide v3, p0, Lcom/jo0sef/flow/Job;->total:J

    iget-wide v3, p0, Lcom/jo0sef/flow/Job;->total:J

    iput-wide v3, p0, Lcom/jo0sef/flow/Job;->got:J

    .line 185
    iget-boolean v3, p0, Lcom/jo0sef/flow/Job;->hidden:Z

    const/4 v4, 0x2

    if-eqz v3, :cond_3

    iput v4, p0, Lcom/jo0sef/flow/Job;->state:I

    iget-object v0, p0, Lcom/jo0sef/flow/Job;->parent:Lcom/jo0sef/flow/Job;

    invoke-static {v0}, Lcom/jo0sef/flow/Mgr;->onPartDone(Lcom/jo0sef/flow/Job;)V

    return-void

    .line 186
    :cond_3
    iget-boolean v3, p0, Lcom/jo0sef/flow/Job;->extractAudio:Z

    if-eqz v3, :cond_5

    const/4 v3, 0x5

    iput v3, p0, Lcom/jo0sef/flow/Job;->state:I

    invoke-static {}, Lcom/jo0sef/flow/Mgr;->notifyChange()V

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v5

    invoke-static {v5}, Lcom/jo0sef/flow/S;->baseName(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v5, ".m4a"

    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v0, v3}, Lcom/jo0sef/flow/S;->unique(Ljava/io/File;Ljava/lang/String;)Ljava/io/File;

    move-result-object v0

    .line 187
    invoke-virtual {v1}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v0}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v5

    invoke-static {v3, v5}, Lcom/jo0sef/flow/Media;->extractAudio(Ljava/lang/String;Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_4

    invoke-virtual {v1}, Ljava/io/File;->delete()Z

    invoke-virtual {v0}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v3

    iput-object v3, p0, Lcom/jo0sef/flow/Job;->path:Ljava/lang/String;

    invoke-virtual {v0}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v3

    iput-object v3, p0, Lcom/jo0sef/flow/Job;->name:Ljava/lang/String;

    invoke-virtual {v0}, Ljava/io/File;->length()J

    move-result-wide v5

    iput-wide v5, p0, Lcom/jo0sef/flow/Job;->total:J

    goto :goto_2

    :cond_4
    const-string v0, "Could not extract audio, saved as video"

    const-string v3, "\u0645\u0639\u0631\u0641\u062a\u0634 \u0623\u0637\u0644\u0651\u0639 \u0627\u0644\u0635\u0648\u062a\u060c \u0627\u062a\u062d\u0641\u0638 \u0641\u064a\u062f\u064a\u0648"

    .line 188
    invoke-static {v0, v3}, Lcom/jo0sef/flow/S;->l(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/jo0sef/flow/Job;->note:Ljava/lang/String;

    .line 189
    :cond_5
    :goto_2
    new-instance v0, Ljava/io/File;

    iget-object v3, p0, Lcom/jo0sef/flow/Job;->path:Ljava/lang/String;

    invoke-direct {v0, v3}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/jo0sef/flow/Job;->name:Ljava/lang/String;

    iput v4, p0, Lcom/jo0sef/flow/Job;->state:I

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v3

    iput-wide v3, p0, Lcom/jo0sef/flow/Job;->date:J

    invoke-static {}, Lcom/jo0sef/flow/Mgr;->persist()V

    invoke-static {}, Lcom/jo0sef/flow/Mgr;->notifyChange()V

    .line 190
    invoke-static {p0}, Lcom/jo0sef/flow/Mgr;->saveCover(Lcom/jo0sef/flow/Job;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_4

    :catch_0
    move-exception v0

    .line 192
    invoke-virtual {v1}, Ljava/io/File;->delete()Z

    .line 193
    iget-boolean v1, p0, Lcom/jo0sef/flow/Job;->cancel:Z

    if-eqz v1, :cond_6

    iput v2, p0, Lcom/jo0sef/flow/Job;->state:I

    invoke-static {}, Lcom/jo0sef/flow/Mgr;->notifyChange()V

    return-void

    .line 194
    :cond_6
    invoke-virtual {v0}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object v1

    if-nez v1, :cond_7

    invoke-virtual {v0}, Ljava/lang/Exception;->toString()Ljava/lang/String;

    move-result-object v0

    goto :goto_3

    :cond_7
    invoke-virtual {v0}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object v0

    :goto_3
    iput-object v0, p0, Lcom/jo0sef/flow/Job;->err:Ljava/lang/String;

    const/4 v0, 0x3

    iput v0, p0, Lcom/jo0sef/flow/Job;->state:I

    .line 195
    iget-object v1, p0, Lcom/jo0sef/flow/Job;->parent:Lcom/jo0sef/flow/Job;

    if-eqz v1, :cond_8

    iget-object v1, p0, Lcom/jo0sef/flow/Job;->parent:Lcom/jo0sef/flow/Job;

    iget-object v2, p0, Lcom/jo0sef/flow/Job;->err:Ljava/lang/String;

    iput-object v2, v1, Lcom/jo0sef/flow/Job;->err:Ljava/lang/String;

    iget-object p0, p0, Lcom/jo0sef/flow/Job;->parent:Lcom/jo0sef/flow/Job;

    iput v0, p0, Lcom/jo0sef/flow/Job;->state:I

    .line 196
    :cond_8
    invoke-static {}, Lcom/jo0sef/flow/Mgr;->notifyChange()V

    :goto_4
    return-void
.end method

.method static saveCover(Lcom/jo0sef/flow/Job;)V
    .locals 3

    .line 200
    iget-object v0, p0, Lcom/jo0sef/flow/Job;->thumb:Ljava/lang/String;

    if-eqz v0, :cond_1

    iget-object v0, p0, Lcom/jo0sef/flow/Job;->thumb:Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_1

    iget-object v0, p0, Lcom/jo0sef/flow/Job;->path:Ljava/lang/String;

    if-eqz v0, :cond_1

    new-instance v0, Ljava/io/File;

    iget-object v1, p0, Lcom/jo0sef/flow/Job;->path:Ljava/lang/String;

    invoke-direct {v0, v1}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    invoke-static {v0}, Lcom/jo0sef/flow/S;->kind(Ljava/io/File;)I

    move-result v0

    const/4 v1, 0x3

    if-eq v0, v1, :cond_0

    goto :goto_0

    .line 201
    :cond_0
    iget-object v0, p0, Lcom/jo0sef/flow/Job;->path:Ljava/lang/String;

    iget-object p0, p0, Lcom/jo0sef/flow/Job;->thumb:Ljava/lang/String;

    .line 202
    sget-object v1, Lcom/jo0sef/flow/Mgr;->pool:Ljava/util/concurrent/ExecutorService;

    new-instance v2, Lcom/jo0sef/flow/Mgr$$ExternalSyntheticLambda8;

    invoke-direct {v2, p0, v0}, Lcom/jo0sef/flow/Mgr$$ExternalSyntheticLambda8;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    invoke-interface {v1, v2}, Ljava/util/concurrent/ExecutorService;->execute(Ljava/lang/Runnable;)V

    :cond_1
    :goto_0
    return-void
.end method

.method static stream(Lcom/jo0sef/flow/Job;Ljava/io/InputStream;Ljava/io/File;JZLjava/lang/Object;)V
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 287
    new-instance p5, Ljava/io/RandomAccessFile;

    const-string p6, "rw"

    invoke-direct {p5, p2, p6}, Ljava/io/RandomAccessFile;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 288
    :try_start_0
    invoke-virtual {p5}, Ljava/io/RandomAccessFile;->getChannel()Ljava/nio/channels/FileChannel;

    move-result-object p2

    invoke-static {p0, p1, p2, p3, p4}, Lcom/jo0sef/flow/Mgr;->writeAt(Lcom/jo0sef/flow/Job;Ljava/io/InputStream;Ljava/nio/channels/FileChannel;J)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    invoke-virtual {p5}, Ljava/io/RandomAccessFile;->close()V

    return-void

    :catchall_0
    move-exception p0

    invoke-virtual {p5}, Ljava/io/RandomAccessFile;->close()V

    throw p0
.end method

.method static tickSpeed()V
    .locals 9

    .line 293
    sget-object v0, Lcom/jo0sef/flow/Mgr;->jobs:Ljava/util/List;

    monitor-enter v0

    .line 294
    :try_start_0
    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_0

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/jo0sef/flow/Job;

    .line 295
    invoke-virtual {v2}, Lcom/jo0sef/flow/Job;->progress()J

    move-result-wide v3

    iget-wide v5, v2, Lcom/jo0sef/flow/Job;->lastGot:J

    sub-long v5, v3, v5

    long-to-double v5, v5

    const-wide/high16 v7, 0x3fe0000000000000L    # 0.5

    div-double/2addr v5, v7

    const-wide/16 v7, 0x0

    invoke-static {v7, v8, v5, v6}, Ljava/lang/Math;->max(DD)D

    move-result-wide v5

    iput-wide v5, v2, Lcom/jo0sef/flow/Job;->speed:D

    iput-wide v3, v2, Lcom/jo0sef/flow/Job;->lastGot:J

    goto :goto_0

    .line 297
    :cond_0
    monitor-exit v0

    return-void

    :catchall_0
    move-exception v1

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw v1
.end method

.method static transfer(Lcom/jo0sef/flow/Job;Ljava/io/File;)V
    .locals 27
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    move-object/from16 v0, p0

    .line 238
    iget-wide v1, v0, Lcom/jo0sef/flow/Job;->chunk:J

    const-wide/16 v3, 0x0

    cmp-long v1, v1, v3

    if-lez v1, :cond_0

    iget-wide v1, v0, Lcom/jo0sef/flow/Job;->chunk:J

    goto :goto_0

    :cond_0
    const-wide/32 v1, 0x200000

    :goto_0
    move-wide v13, v1

    .line 239
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "bytes=0-"

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    const-wide/16 v5, 0x1

    sub-long v5, v13, v5

    invoke-virtual {v1, v5, v6}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/jo0sef/flow/Mgr;->open(Lcom/jo0sef/flow/Job;Ljava/lang/String;)Ljava/net/HttpURLConnection;

    move-result-object v1

    .line 240
    invoke-virtual {v1}, Ljava/net/HttpURLConnection;->getResponseCode()I

    move-result v2

    const/16 v5, 0xc8

    if-ne v2, v5, :cond_2

    .line 242
    invoke-virtual {v1}, Ljava/net/HttpURLConnection;->getContentLengthLong()J

    move-result-wide v5

    cmp-long v2, v5, v3

    if-lez v2, :cond_1

    move-wide v3, v5

    :cond_1
    iput-wide v3, v0, Lcom/jo0sef/flow/Job;->total:J

    .line 243
    invoke-virtual {v1}, Ljava/net/HttpURLConnection;->getInputStream()Ljava/io/InputStream;

    move-result-object v2

    const-wide/16 v4, 0x0

    const/4 v6, 0x0

    const/4 v7, 0x0

    move-object/from16 v1, p0

    move-object/from16 v3, p1

    invoke-static/range {v1 .. v7}, Lcom/jo0sef/flow/Mgr;->stream(Lcom/jo0sef/flow/Job;Ljava/io/InputStream;Ljava/io/File;JZLjava/lang/Object;)V

    return-void

    :cond_2
    const/16 v5, 0xce

    if-ne v2, v5, :cond_8

    const-string v2, "Content-Range"

    .line 246
    invoke-virtual {v1, v2}, Ljava/net/HttpURLConnection;->getHeaderField(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    const/4 v5, 0x1

    if-eqz v2, :cond_3

    const-string v6, "/"

    .line 247
    invoke-virtual {v2, v6}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v6

    if-eqz v6, :cond_3

    const/16 v6, 0x2f

    :try_start_0
    invoke-virtual {v2, v6}, Ljava/lang/String;->indexOf(I)I

    move-result v6

    add-int/2addr v6, v5

    invoke-virtual {v2, v6}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Ljava/lang/Long;->parseLong(Ljava/lang/String;)J

    move-result-wide v6
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    move-wide v11, v6

    goto :goto_1

    :catch_0
    :cond_3
    move-wide v11, v3

    :goto_1
    cmp-long v2, v11, v3

    if-gtz v2, :cond_4

    .line 248
    invoke-virtual {v1}, Ljava/net/HttpURLConnection;->getInputStream()Ljava/io/InputStream;

    move-result-object v2

    const-wide/16 v4, 0x0

    const/4 v6, 0x0

    const/4 v7, 0x0

    move-object/from16 v1, p0

    move-object/from16 v3, p1

    invoke-static/range {v1 .. v7}, Lcom/jo0sef/flow/Mgr;->stream(Lcom/jo0sef/flow/Job;Ljava/io/InputStream;Ljava/io/File;JZLjava/lang/Object;)V

    return-void

    .line 249
    :cond_4
    iput-wide v11, v0, Lcom/jo0sef/flow/Job;->total:J

    .line 250
    new-instance v15, Ljava/io/RandomAccessFile;

    const-string v2, "rw"

    move-object/from16 v6, p1

    invoke-direct {v15, v6, v2}, Ljava/io/RandomAccessFile;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-virtual {v15, v11, v12}, Ljava/io/RandomAccessFile;->setLength(J)V

    .line 251
    invoke-virtual {v15}, Ljava/io/RandomAccessFile;->getChannel()Ljava/nio/channels/FileChannel;

    move-result-object v10

    .line 253
    :try_start_1
    invoke-virtual {v1}, Ljava/net/HttpURLConnection;->getInputStream()Ljava/io/InputStream;

    move-result-object v1

    invoke-static {v0, v1, v10, v3, v4}, Lcom/jo0sef/flow/Mgr;->writeAt(Lcom/jo0sef/flow/Job;Ljava/io/InputStream;Ljava/nio/channels/FileChannel;J)V

    .line 254
    new-instance v9, Ljava/util/concurrent/atomic/AtomicLong;

    invoke-direct {v9, v13, v14}, Ljava/util/concurrent/atomic/AtomicLong;-><init>(J)V

    new-instance v7, Ljava/util/concurrent/atomic/AtomicInteger;

    const/4 v8, 0x0

    invoke-direct {v7, v8}, Ljava/util/concurrent/atomic/AtomicInteger;-><init>(I)V

    new-array v5, v5, [Ljava/lang/Exception;

    .line 255
    sget-object v1, Lcom/jo0sef/flow/S;->sp:Landroid/content/SharedPreferences;

    const-string v2, "conns"

    const/4 v3, 0x6

    invoke-interface {v1, v2, v3}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v1

    const/16 v2, 0x8

    invoke-static {v2, v1}, Ljava/lang/Math;->min(II)I

    move-result v1

    const/4 v2, 0x2

    invoke-static {v2, v1}, Ljava/lang/Math;->max(II)I

    move-result v6

    .line 256
    new-instance v4, Ljava/lang/Object;

    invoke-direct {v4}, Ljava/lang/Object;-><init>()V

    .line 257
    new-instance v3, Ljava/util/concurrent/atomic/AtomicInteger;

    invoke-direct {v3, v6}, Ljava/util/concurrent/atomic/AtomicInteger;-><init>(I)V

    move v2, v8

    :goto_2
    if-ge v2, v6, :cond_5

    .line 258
    sget-object v1, Lcom/jo0sef/flow/Mgr;->blocks:Ljava/util/concurrent/ExecutorService;

    new-instance v0, Lcom/jo0sef/flow/Mgr$$ExternalSyntheticLambda7;
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_2

    move-object/from16 v16, v15

    move-object v15, v1

    move-object v1, v0

    move/from16 v17, v2

    move-object/from16 v2, p0

    move-object/from16 v18, v3

    move-object v3, v7

    move-object/from16 p1, v4

    move-object v4, v9

    move-object/from16 v19, v5

    move/from16 v20, v6

    move-wide v5, v13

    move-object/from16 v21, v7

    move/from16 v22, v8

    move-wide v7, v11

    move-object/from16 v23, v9

    move-object v9, v10

    move-object/from16 v24, v10

    move-object/from16 v10, p1

    move-wide/from16 v25, v11

    move-object/from16 v11, v19

    move-object/from16 v12, v18

    :try_start_2
    invoke-direct/range {v1 .. v12}, Lcom/jo0sef/flow/Mgr$$ExternalSyntheticLambda7;-><init>(Lcom/jo0sef/flow/Job;Ljava/util/concurrent/atomic/AtomicInteger;Ljava/util/concurrent/atomic/AtomicLong;JJLjava/nio/channels/FileChannel;Ljava/lang/Object;[Ljava/lang/Exception;Ljava/util/concurrent/atomic/AtomicInteger;)V

    invoke-interface {v15, v0}, Ljava/util/concurrent/ExecutorService;->execute(Ljava/lang/Runnable;)V

    add-int/lit8 v2, v17, 0x1

    move-object/from16 v0, p0

    move-object/from16 v4, p1

    move-object/from16 v15, v16

    move-object/from16 v3, v18

    move-object/from16 v5, v19

    move/from16 v6, v20

    move-object/from16 v7, v21

    move/from16 v8, v22

    move-object/from16 v9, v23

    move-object/from16 v10, v24

    move-wide/from16 v11, v25

    goto :goto_2

    :cond_5
    move-object/from16 v18, v3

    move-object v1, v4

    move-object/from16 v19, v5

    move/from16 v22, v8

    move-object/from16 v16, v15

    .line 274
    monitor-enter v1
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    :goto_3
    :try_start_3
    invoke-virtual/range {v18 .. v18}, Ljava/util/concurrent/atomic/AtomicInteger;->get()I

    move-result v0

    if-lez v0, :cond_6

    const-wide/16 v2, 0x1f4

    invoke-virtual {v1, v2, v3}, Ljava/lang/Object;->wait(J)V

    goto :goto_3

    :cond_6
    monitor-exit v1
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    :try_start_4
    aget-object v0, v19, v22
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_1

    if-nez v0, :cond_7

    .line 276
    invoke-virtual/range {v16 .. v16}, Ljava/io/RandomAccessFile;->close()V

    return-void

    .line 275
    :cond_7
    :try_start_5
    throw v0
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_1

    :catchall_0
    move-exception v0

    .line 274
    :try_start_6
    monitor-exit v1
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_0

    :try_start_7
    throw v0
    :try_end_7
    .catchall {:try_start_7 .. :try_end_7} :catchall_1

    :catchall_1
    move-exception v0

    goto :goto_4

    :catchall_2
    move-exception v0

    move-object/from16 v16, v15

    .line 276
    :goto_4
    invoke-virtual/range {v16 .. v16}, Ljava/io/RandomAccessFile;->close()V

    throw v0

    .line 245
    :cond_8
    invoke-virtual {v1}, Ljava/net/HttpURLConnection;->disconnect()V

    new-instance v0, Ljava/io/IOException;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v3, "HTTP "

    invoke-direct {v1, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method static unpart(Lorg/json/JSONObject;)Lcom/jo0sef/flow/Job;
    .locals 5

    .line 70
    new-instance v0, Lcom/jo0sef/flow/Job;

    invoke-direct {v0}, Lcom/jo0sef/flow/Job;-><init>()V

    const-string v1, "url"

    invoke-virtual {p0, v1}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    iput-object v1, v0, Lcom/jo0sef/flow/Job;->url:Ljava/lang/String;

    const-string v1, "name"

    invoke-virtual {p0, v1}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    iput-object v1, v0, Lcom/jo0sef/flow/Job;->name:Ljava/lang/String;

    const-string v1, "chunk"

    invoke-virtual {p0, v1}, Lorg/json/JSONObject;->optLong(Ljava/lang/String;)J

    move-result-wide v1

    iput-wide v1, v0, Lcom/jo0sef/flow/Job;->chunk:J

    const-string v1, "size"

    invoke-virtual {p0, v1}, Lorg/json/JSONObject;->optLong(Ljava/lang/String;)J

    move-result-wide v1

    iput-wide v1, v0, Lcom/jo0sef/flow/Job;->knownSize:J

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v1

    iput-wide v1, v0, Lcom/jo0sef/flow/Job;->date:J

    const-string v1, "headers"

    invoke-virtual {p0, v1}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object p0

    if-eqz p0, :cond_0

    invoke-virtual {p0}, Lorg/json/JSONObject;->keys()Ljava/util/Iterator;

    move-result-object v1

    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_0

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/String;

    iget-object v3, v0, Lcom/jo0sef/flow/Job;->headers:Ljava/util/Map;

    invoke-virtual {p0, v2}, Lorg/json/JSONObject;->opt(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v4

    invoke-static {v4}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v4

    invoke-interface {v3, v2, v4}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_0

    :cond_0
    return-object v0
.end method

.method static writeAt(Lcom/jo0sef/flow/Job;Ljava/io/InputStream;Ljava/nio/channels/FileChannel;J)V
    .locals 7
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    const/high16 v0, 0x10000

    new-array v0, v0, [B

    const-wide/16 v1, 0x0

    .line 282
    :goto_0
    :try_start_0
    iget-boolean v3, p0, Lcom/jo0sef/flow/Job;->cancel:Z

    if-nez v3, :cond_0

    invoke-virtual {p1, v0}, Ljava/io/InputStream;->read([B)I

    move-result v3

    if-lez v3, :cond_0

    const/4 v4, 0x0

    invoke-static {v0, v4, v3}, Ljava/nio/ByteBuffer;->wrap([BII)Ljava/nio/ByteBuffer;

    move-result-object v4

    invoke-virtual {p2, v4, p3, p4}, Ljava/nio/channels/FileChannel;->write(Ljava/nio/ByteBuffer;J)I

    int-to-long v3, v3

    add-long/2addr p3, v3

    add-long/2addr v1, v3

    monitor-enter p0
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    :try_start_1
    iget-wide v5, p0, Lcom/jo0sef/flow/Job;->got:J

    add-long/2addr v5, v3

    iput-wide v5, p0, Lcom/jo0sef/flow/Job;->got:J

    monitor-exit p0

    goto :goto_0

    :catchall_0
    move-exception p2

    monitor-exit p0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    :try_start_2
    throw p2
    :try_end_2
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_0
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    .line 284
    :cond_0
    invoke-virtual {p1}, Ljava/io/InputStream;->close()V

    return-void

    :catchall_1
    move-exception p0

    goto :goto_1

    :catch_0
    move-exception p2

    .line 283
    :try_start_3
    monitor-enter p0
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    :try_start_4
    iget-wide p3, p0, Lcom/jo0sef/flow/Job;->got:J

    sub-long/2addr p3, v1

    iput-wide p3, p0, Lcom/jo0sef/flow/Job;->got:J

    monitor-exit p0
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_2

    :try_start_5
    throw p2
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_1

    :catchall_2
    move-exception p2

    :try_start_6
    monitor-exit p0
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_2

    :try_start_7
    throw p2
    :try_end_7
    .catchall {:try_start_7 .. :try_end_7} :catchall_1

    .line 284
    :goto_1
    invoke-virtual {p1}, Ljava/io/InputStream;->close()V

    throw p0
.end method
