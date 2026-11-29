.class final Lcom/jo0sef/flow/Player;
.super Ljava/lang/Object;
.source "Player.java"


# static fields
.field static am:Landroid/media/AudioManager; = null

.field static audio:Z

.field static cover:Landroid/graphics/Bitmap; = null

.field static error:Z

.field static final focus:Landroid/media/AudioManager$OnAudioFocusChangeListener;

.field static generation:I

.field static final listeners:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ljava/lang/Runnable;",
            ">;"
        }
    .end annotation
.end field

.field static loop:Z

.field static final main:Landroid/os/Handler;

.field static mp:Landroid/media/MediaPlayer; = null

.field static onSize:Ljava/lang/Runnable; = null

.field static path:Ljava/lang/String;

.field static prepared:Z

.field static speed:F

.field static surface:Landroid/view/Surface; = null

.field static switching:Z

.field static title:Ljava/lang/String;

.field static vh:I

.field static vw:I


# direct methods
.method static constructor <clinit>()V
    .locals 2

    .line 21
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    sput-object v0, Lcom/jo0sef/flow/Player;->listeners:Ljava/util/List;

    new-instance v0, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    sput-object v0, Lcom/jo0sef/flow/Player;->main:Landroid/os/Handler;

    .line 51
    new-instance v0, Lcom/jo0sef/flow/Player$$ExternalSyntheticLambda6;

    invoke-direct {v0}, Lcom/jo0sef/flow/Player$$ExternalSyntheticLambda6;-><init>()V

    sput-object v0, Lcom/jo0sef/flow/Player;->focus:Landroid/media/AudioManager$OnAudioFocusChangeListener;

    return-void
.end method

.method constructor <init>()V
    .locals 0

    .line 19
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const-string v0, ""

    sput-object v0, Lcom/jo0sef/flow/Player;->path:Ljava/lang/String;

    sput-object v0, Lcom/jo0sef/flow/Player;->title:Ljava/lang/String;

    const/high16 v0, 0x3f800000    # 1.0f

    sput v0, Lcom/jo0sef/flow/Player;->speed:F

    return-void
.end method

.method static active()Z
    .locals 1

    .line 24
    sget-object v0, Lcom/jo0sef/flow/Player;->mp:Landroid/media/MediaPlayer;

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method static changed()V
    .locals 2

    .line 28
    new-instance v0, Ljava/util/ArrayList;

    sget-object v1, Lcom/jo0sef/flow/Player;->listeners:Ljava/util/List;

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

    invoke-static {v0}, Lcom/jo0sef/flow/PlayService;->sync(Landroid/content/Context;)V

    return-void
.end method

.method static dur()I
    .locals 3

    const/4 v0, 0x0

    .line 27
    :try_start_0
    sget-object v1, Lcom/jo0sef/flow/Player;->mp:Landroid/media/MediaPlayer;

    if-eqz v1, :cond_0

    sget-boolean v2, Lcom/jo0sef/flow/Player;->prepared:Z

    if-eqz v2, :cond_0

    invoke-virtual {v1}, Landroid/media/MediaPlayer;->getDuration()I

    move-result v0
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    :catch_0
    :cond_0
    return v0
.end method

.method static synthetic lambda$nextOf$9(Ljava/util/Set;ILjava/util/Map;Ljava/io/File;Ljava/io/File;)I
    .locals 4

    .line 72
    invoke-static {p3}, Lcom/jo0sef/flow/FilesScreen;->rel(Ljava/io/File;)Ljava/lang/String;

    move-result-object v0

    invoke-interface {p0, v0}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v0

    invoke-static {p4}, Lcom/jo0sef/flow/FilesScreen;->rel(Ljava/io/File;)Ljava/lang/String;

    move-result-object v1

    invoke-interface {p0, v1}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result p0

    const/4 v1, 0x1

    if-eq v0, p0, :cond_1

    if-eqz v0, :cond_0

    const/4 v1, -0x1

    :cond_0
    return v1

    :cond_1
    const/4 p0, 0x0

    if-eq p1, v1, :cond_6

    const/4 v0, 0x2

    if-eq p1, v0, :cond_5

    const/4 v0, 0x3

    if-eq p1, v0, :cond_4

    const/4 p0, 0x4

    if-eq p1, p0, :cond_3

    const/4 p0, 0x5

    if-eq p1, p0, :cond_2

    .line 75
    invoke-virtual {p3}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p4}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object p1

    goto :goto_0

    .line 74
    :cond_2
    invoke-interface {p2, p3}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, [J

    aget-wide v2, p0, v1

    invoke-interface {p2, p4}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, [J

    aget-wide p1, p0, v1

    goto :goto_1

    .line 75
    :cond_3
    invoke-virtual {p4}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p3}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object p1

    :goto_0
    invoke-virtual {p0, p1}, Ljava/lang/String;->compareToIgnoreCase(Ljava/lang/String;)I

    move-result p0

    goto :goto_3

    .line 74
    :cond_4
    invoke-interface {p2, p3}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, [J

    aget-wide v0, p1, p0

    invoke-interface {p2, p4}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, [J

    aget-wide p0, p1, p0

    goto :goto_2

    :cond_5
    invoke-interface {p2, p4}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, [J

    aget-wide v2, p0, v1

    invoke-interface {p2, p3}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, [J

    aget-wide p1, p0, v1

    :goto_1
    invoke-static {v2, v3, p1, p2}, Ljava/lang/Long;->compare(JJ)I

    move-result p0

    goto :goto_3

    :cond_6
    invoke-interface {p2, p4}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, [J

    aget-wide v0, p1, p0

    invoke-interface {p2, p3}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, [J

    aget-wide p0, p1, p0

    :goto_2
    invoke-static {v0, v1, p0, p1}, Ljava/lang/Long;->compare(JJ)I

    move-result p0

    :goto_3
    if-eqz p0, :cond_7

    goto :goto_4

    .line 76
    :cond_7
    invoke-virtual {p3}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p4}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Ljava/lang/String;->compareToIgnoreCase(Ljava/lang/String;)I

    move-result p0

    :goto_4
    return p0
.end method

.method static synthetic lambda$start$0(Landroid/media/MediaPlayer;II)V
    .locals 0

    .line 42
    sput p1, Lcom/jo0sef/flow/Player;->vw:I

    sput p2, Lcom/jo0sef/flow/Player;->vh:I

    sget-object p0, Lcom/jo0sef/flow/Player;->onSize:Ljava/lang/Runnable;

    if-eqz p0, :cond_0

    sget-object p1, Lcom/jo0sef/flow/Player;->main:Landroid/os/Handler;

    invoke-virtual {p1, p0}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    :cond_0
    return-void
.end method

.method static synthetic lambda$start$1(ILandroid/media/MediaPlayer;)V
    .locals 2

    .line 43
    sget v0, Lcom/jo0sef/flow/Player;->generation:I

    if-eq p0, v0, :cond_0

    return-void

    :cond_0
    const/4 p0, 0x1

    sput-boolean p0, Lcom/jo0sef/flow/Player;->prepared:Z

    sget-object v0, Lcom/jo0sef/flow/S;->sp:Landroid/content/SharedPreferences;

    const-string v1, "autoplay"

    invoke-interface {v0, v1, p0}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result p0

    if-eqz p0, :cond_1

    invoke-virtual {p1}, Landroid/media/MediaPlayer;->start()V

    :cond_1
    sget p0, Lcom/jo0sef/flow/Player;->speed:F

    const/high16 p1, 0x3f800000    # 1.0f

    cmpl-float p1, p0, p1

    if-eqz p1, :cond_2

    invoke-static {p0}, Lcom/jo0sef/flow/Player;->setSpeed(F)V

    :cond_2
    invoke-static {}, Lcom/jo0sef/flow/Player;->changed()V

    return-void
.end method

.method static synthetic lambda$start$2(ILjava/io/File;)V
    .locals 1

    .line 44
    sget v0, Lcom/jo0sef/flow/Player;->generation:I

    if-eq p0, v0, :cond_0

    return-void

    :cond_0
    const/4 p0, 0x1

    sput-boolean p0, Lcom/jo0sef/flow/Player;->switching:Z

    const/4 p0, 0x0

    :try_start_0
    sget-object v0, Lcom/jo0sef/flow/S;->ctx:Landroid/content/Context;

    invoke-static {v0, p1}, Lcom/jo0sef/flow/Player;->start(Landroid/content/Context;Ljava/io/File;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    sput-boolean p0, Lcom/jo0sef/flow/Player;->switching:Z

    return-void

    :catchall_0
    move-exception p1

    sput-boolean p0, Lcom/jo0sef/flow/Player;->switching:Z

    throw p1
.end method

.method static synthetic lambda$start$3(ILandroid/media/MediaPlayer;)V
    .locals 2

    .line 44
    sget v0, Lcom/jo0sef/flow/Player;->generation:I

    if-eq p0, v0, :cond_0

    return-void

    :cond_0
    sget-boolean v0, Lcom/jo0sef/flow/Player;->loop:Z

    if-eqz v0, :cond_1

    const/4 p0, 0x0

    invoke-virtual {p1, p0}, Landroid/media/MediaPlayer;->seekTo(I)V

    invoke-virtual {p1}, Landroid/media/MediaPlayer;->start()V

    goto :goto_0

    :cond_1
    sget-object p1, Lcom/jo0sef/flow/Player;->path:Ljava/lang/String;

    invoke-static {p1}, Lcom/jo0sef/flow/Player;->nextOf(Ljava/lang/String;)Ljava/io/File;

    move-result-object p1

    if-eqz p1, :cond_2

    sget-object v0, Lcom/jo0sef/flow/Player;->main:Landroid/os/Handler;

    new-instance v1, Lcom/jo0sef/flow/Player$$ExternalSyntheticLambda8;

    invoke-direct {v1, p0, p1}, Lcom/jo0sef/flow/Player$$ExternalSyntheticLambda8;-><init>(ILjava/io/File;)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void

    :cond_2
    :goto_0
    invoke-static {}, Lcom/jo0sef/flow/Player;->changed()V

    return-void
.end method

.method static synthetic lambda$start$4(ILandroid/media/MediaPlayer;II)Z
    .locals 1

    invoke-static {p2, p3}, Lcom/jo0sef/flow/PlayerView;->onPlayerError(II)Z

    move-result v0

    if-eqz v0, :cond_hook

    const/4 v0, 0x1

    return v0

    :cond_hook

    .line 45
    sget p1, Lcom/jo0sef/flow/Player;->generation:I

    const/4 p2, 0x1

    if-eq p0, p1, :cond_0

    return p2

    :cond_0
    sput-boolean p2, Lcom/jo0sef/flow/Player;->error:Z

    const/4 p0, 0x0

    sput-boolean p0, Lcom/jo0sef/flow/Player;->prepared:Z

    invoke-static {}, Lcom/jo0sef/flow/Player;->changed()V

    return p2
.end method

.method static synthetic lambda$start$5(ILandroid/graphics/Bitmap;)V
    .locals 1

    .line 48
    sget v0, Lcom/jo0sef/flow/Player;->generation:I

    if-ne p0, v0, :cond_0

    sput-object p1, Lcom/jo0sef/flow/Player;->cover:Landroid/graphics/Bitmap;

    invoke-static {}, Lcom/jo0sef/flow/Player;->changed()V

    :cond_0
    return-void
.end method

.method static synthetic lambda$start$6(I)V
    .locals 3

    .line 48
    sget-boolean v0, Lcom/jo0sef/flow/Player;->audio:Z

    if-eqz v0, :cond_0

    sget-object v0, Lcom/jo0sef/flow/Player;->path:Ljava/lang/String;

    const/16 v1, 0x258

    invoke-static {v0, v1}, Lcom/jo0sef/flow/Covers;->load(Ljava/lang/String;I)Landroid/graphics/Bitmap;

    move-result-object v0

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    sget-object v1, Lcom/jo0sef/flow/Player;->main:Landroid/os/Handler;

    new-instance v2, Lcom/jo0sef/flow/Player$$ExternalSyntheticLambda0;

    invoke-direct {v2, p0, v0}, Lcom/jo0sef/flow/Player$$ExternalSyntheticLambda0;-><init>(ILandroid/graphics/Bitmap;)V

    invoke-virtual {v1, v2}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void
.end method

.method static synthetic lambda$static$7()V
    .locals 0

    .line 51
    invoke-static {}, Lcom/jo0sef/flow/Player;->pause()V

    return-void
.end method

.method static synthetic lambda$static$8(I)V
    .locals 1

    const/4 v0, -0x1

    if-eq p0, v0, :cond_0

    const/4 v0, -0x2

    if-ne p0, v0, :cond_1

    .line 51
    :cond_0
    sget-object p0, Lcom/jo0sef/flow/Player;->main:Landroid/os/Handler;

    new-instance v0, Lcom/jo0sef/flow/Player$$ExternalSyntheticLambda9;

    invoke-direct {v0}, Lcom/jo0sef/flow/Player$$ExternalSyntheticLambda9;-><init>()V

    invoke-virtual {p0, v0}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    :cond_1
    return-void
.end method

.method static nextOf(Ljava/lang/String;)Ljava/io/File;
    .locals 12

    const/4 v0, 0x0

    .line 65
    :try_start_0
    new-instance v1, Ljava/io/File;

    invoke-direct {v1, p0}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1}, Ljava/io/File;->getParentFile()Ljava/io/File;

    move-result-object p0

    if-nez p0, :cond_0

    return-object v0

    :cond_0
    invoke-static {v1}, Lcom/jo0sef/flow/S;->kind(Ljava/io/File;)I

    move-result v2

    .line 66
    invoke-virtual {p0}, Ljava/io/File;->listFiles()[Ljava/io/File;

    move-result-object v3

    if-nez v3, :cond_1

    return-object v0

    .line 67
    :cond_1
    invoke-static {}, Lcom/jo0sef/flow/FilesScreen;->pins()Ljava/util/Set;

    move-result-object v4

    invoke-static {p0}, Lcom/jo0sef/flow/FilesScreen;->sortFor(Ljava/io/File;)I

    move-result p0

    .line 68
    new-instance v5, Ljava/util/ArrayList;

    invoke-direct {v5}, Ljava/util/ArrayList;-><init>()V

    .line 69
    array-length v6, v3

    const/4 v7, 0x0

    move v8, v7

    :goto_0
    if-ge v8, v6, :cond_3

    aget-object v9, v3, v8

    invoke-virtual {v9}, Ljava/io/File;->isFile()Z

    move-result v10

    if-eqz v10, :cond_2

    invoke-virtual {v9}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v10

    const-string v11, "."

    invoke-virtual {v10, v11}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v10

    if-nez v10, :cond_2

    invoke-static {v9}, Lcom/jo0sef/flow/S;->kind(Ljava/io/File;)I

    move-result v10

    if-ne v10, v2, :cond_2

    invoke-interface {v5, v9}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :cond_2
    add-int/lit8 v8, v8, 0x1

    goto :goto_0

    .line 70
    :cond_3
    new-instance v2, Ljava/util/HashMap;

    invoke-direct {v2}, Ljava/util/HashMap;-><init>()V

    invoke-interface {v5}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :goto_1
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v6

    const/4 v8, 0x1

    if-eqz v6, :cond_4

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Ljava/io/File;

    const/4 v9, 0x2

    new-array v9, v9, [J

    invoke-virtual {v6}, Ljava/io/File;->lastModified()J

    move-result-wide v10

    aput-wide v10, v9, v7

    invoke-virtual {v6}, Ljava/io/File;->length()J

    move-result-wide v10

    aput-wide v10, v9, v8

    invoke-interface {v2, v6, v9}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_1

    .line 71
    :cond_4
    new-instance v3, Lcom/jo0sef/flow/Player$$ExternalSyntheticLambda7;

    invoke-direct {v3, v4, p0, v2}, Lcom/jo0sef/flow/Player$$ExternalSyntheticLambda7;-><init>(Ljava/util/Set;ILjava/util/Map;)V

    invoke-static {v5, v3}, Ljava/util/Collections;->sort(Ljava/util/List;Ljava/util/Comparator;)V

    .line 78
    :goto_2
    invoke-interface {v5}, Ljava/util/List;->size()I

    move-result p0

    sub-int/2addr p0, v8

    if-ge v7, p0, :cond_6

    invoke-interface {v5, v7}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/io/File;

    invoke-virtual {p0}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v1}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_5

    add-int/2addr v7, v8

    invoke-interface {v5, v7}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/io/File;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return-object p0

    :cond_5
    add-int/lit8 v7, v7, 0x1

    goto :goto_2

    :catch_0
    :cond_6
    return-object v0
.end method

.method static pause()V
    .locals 2

    .line 53
    :try_start_0
    sget-object v0, Lcom/jo0sef/flow/Player;->mp:Landroid/media/MediaPlayer;

    if-eqz v0, :cond_0

    sget-boolean v1, Lcom/jo0sef/flow/Player;->prepared:Z

    if-eqz v1, :cond_0

    invoke-virtual {v0}, Landroid/media/MediaPlayer;->isPlaying()Z

    move-result v0

    if-eqz v0, :cond_0

    sget-object v0, Lcom/jo0sef/flow/Player;->mp:Landroid/media/MediaPlayer;

    invoke-virtual {v0}, Landroid/media/MediaPlayer;->pause()V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    :catch_0
    :cond_0
    invoke-static {}, Lcom/jo0sef/flow/Player;->changed()V

    return-void
.end method

.method static playing()Z
    .locals 3

    const/4 v0, 0x0

    .line 25
    :try_start_0
    sget-object v1, Lcom/jo0sef/flow/Player;->mp:Landroid/media/MediaPlayer;

    if-eqz v1, :cond_0

    sget-boolean v2, Lcom/jo0sef/flow/Player;->prepared:Z

    if-eqz v2, :cond_0

    invoke-virtual {v1}, Landroid/media/MediaPlayer;->isPlaying()Z

    move-result v1
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    if-eqz v1, :cond_0

    const/4 v0, 0x1

    :catch_0
    :cond_0
    return v0
.end method

.method static pos()I
    .locals 3

    const/4 v0, 0x0

    .line 26
    :try_start_0
    sget-object v1, Lcom/jo0sef/flow/Player;->mp:Landroid/media/MediaPlayer;

    if-eqz v1, :cond_0

    sget-boolean v2, Lcom/jo0sef/flow/Player;->prepared:Z

    if-eqz v2, :cond_0

    invoke-virtual {v1}, Landroid/media/MediaPlayer;->getCurrentPosition()I

    move-result v0
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    :catch_0
    :cond_0
    return v0
.end method

.method static seek(I)V
    .locals 2

    .line 54
    :try_start_0
    sget-object v0, Lcom/jo0sef/flow/Player;->mp:Landroid/media/MediaPlayer;

    if-eqz v0, :cond_0

    sget-boolean v1, Lcom/jo0sef/flow/Player;->prepared:Z

    if-eqz v1, :cond_0

    invoke-static {}, Lcom/jo0sef/flow/Player;->dur()I

    move-result v1

    invoke-static {p0, v1}, Ljava/lang/Math;->min(II)I

    move-result p0

    const/4 v1, 0x0

    invoke-static {v1, p0}, Ljava/lang/Math;->max(II)I

    move-result p0

    invoke-virtual {v0, p0}, Landroid/media/MediaPlayer;->seekTo(I)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    :catch_0
    :cond_0
    invoke-static {}, Lcom/jo0sef/flow/Player;->changed()V

    return-void
.end method

.method static setSpeed(F)V
    .locals 2

    .line 57
    sput p0, Lcom/jo0sef/flow/Player;->speed:F

    .line 58
    sget-object v0, Lcom/jo0sef/flow/Player;->mp:Landroid/media/MediaPlayer;

    if-eqz v0, :cond_0

    sget-boolean v1, Lcom/jo0sef/flow/Player;->prepared:Z

    if-eqz v1, :cond_0

    :try_start_0
    invoke-virtual {v0}, Landroid/media/MediaPlayer;->isPlaying()Z

    move-result v0

    new-instance v1, Landroid/media/PlaybackParams;

    invoke-direct {v1}, Landroid/media/PlaybackParams;-><init>()V

    invoke-virtual {v1, p0}, Landroid/media/PlaybackParams;->setSpeed(F)Landroid/media/PlaybackParams;

    sget-object p0, Lcom/jo0sef/flow/Player;->mp:Landroid/media/MediaPlayer;

    invoke-virtual {p0, v1}, Landroid/media/MediaPlayer;->setPlaybackParams(Landroid/media/PlaybackParams;)V

    if-nez v0, :cond_0

    sget-object p0, Lcom/jo0sef/flow/Player;->mp:Landroid/media/MediaPlayer;

    invoke-virtual {p0}, Landroid/media/MediaPlayer;->pause()V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 59
    :catch_0
    :cond_0
    invoke-static {}, Lcom/jo0sef/flow/Player;->changed()V

    return-void
.end method

.method static setSurface(Landroid/view/Surface;)V
    .locals 1

    .line 61
    sput-object p0, Lcom/jo0sef/flow/Player;->surface:Landroid/view/Surface;

    :try_start_0
    sget-object v0, Lcom/jo0sef/flow/Player;->mp:Landroid/media/MediaPlayer;

    if-eqz v0, :cond_0

    invoke-virtual {v0, p0}, Landroid/media/MediaPlayer;->setSurface(Landroid/view/Surface;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    :catch_0
    :cond_0
    return-void
.end method

.method static skip(I)V
    .locals 1

    .line 55
    invoke-static {}, Lcom/jo0sef/flow/Player;->pos()I

    move-result v0

    add-int/2addr v0, p0

    invoke-static {v0}, Lcom/jo0sef/flow/Player;->seek(I)V

    return-void
.end method

.method static start(Landroid/content/Context;Ljava/io/File;)V
    .locals 4

    .line 31
    invoke-static {}, Lcom/jo0sef/flow/Player;->stop()V

    .line 32
    invoke-static {p0}, Lcom/jo0sef/flow/S;->init(Landroid/content/Context;)V

    invoke-virtual {p1}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object p0

    sput-object p0, Lcom/jo0sef/flow/Player;->path:Ljava/lang/String;

    invoke-static {p1}, Lcom/jo0sef/flow/S;->kind(Ljava/io/File;)I

    move-result p0

    const/4 v0, 0x1

    const/4 v1, 0x0

    const/4 v2, 0x3

    if-ne p0, v2, :cond_0

    move p0, v0

    goto :goto_0

    :cond_0
    move p0, v1

    :goto_0
    sput-boolean p0, Lcom/jo0sef/flow/Player;->audio:Z

    invoke-virtual {p1}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lcom/jo0sef/flow/S;->baseName(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lcom/jo0sef/flow/S;->cleanTitle(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    sput-object p0, Lcom/jo0sef/flow/Player;->title:Ljava/lang/String;

    sput-boolean v1, Lcom/jo0sef/flow/Player;->prepared:Z

    sput-boolean v1, Lcom/jo0sef/flow/Player;->error:Z

    const/4 p0, 0x0

    sput-object p0, Lcom/jo0sef/flow/Player;->cover:Landroid/graphics/Bitmap;

    sget-object p0, Lcom/jo0sef/flow/S;->sp:Landroid/content/SharedPreferences;

    const-string p1, "playspeed"

    const/high16 v3, 0x3f800000    # 1.0f

    invoke-interface {p0, p1, v3}, Landroid/content/SharedPreferences;->getFloat(Ljava/lang/String;F)F

    move-result p0

    sput p0, Lcom/jo0sef/flow/Player;->speed:F

    sget-object p0, Lcom/jo0sef/flow/S;->sp:Landroid/content/SharedPreferences;

    const-string p1, "loop"

    invoke-interface {p0, p1, v1}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result p0

    sput-boolean p0, Lcom/jo0sef/flow/Player;->loop:Z

    sput v1, Lcom/jo0sef/flow/Player;->vw:I

    sput v1, Lcom/jo0sef/flow/Player;->vh:I

    .line 33
    sget p0, Lcom/jo0sef/flow/Player;->generation:I

    add-int/2addr p0, v0

    sput p0, Lcom/jo0sef/flow/Player;->generation:I

    .line 34
    sget-object p1, Lcom/jo0sef/flow/S;->ctx:Landroid/content/Context;

    const-string v1, "audio"

    invoke-virtual {p1, v1}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroid/media/AudioManager;

    sput-object p1, Lcom/jo0sef/flow/Player;->am:Landroid/media/AudioManager;

    .line 35
    :try_start_0
    sget-object v1, Lcom/jo0sef/flow/Player;->focus:Landroid/media/AudioManager$OnAudioFocusChangeListener;

    invoke-virtual {p1, v1, v2, v0}, Landroid/media/AudioManager;->requestAudioFocus(Landroid/media/AudioManager$OnAudioFocusChangeListener;II)I
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 36
    :catch_0
    new-instance p1, Lcom/jo0sef/flow/ExoMP;

    invoke-direct {p1}, Lcom/jo0sef/flow/ExoMP;-><init>()V

    sput-object p1, Lcom/jo0sef/flow/Player;->mp:Landroid/media/MediaPlayer;

    .line 38
    :try_start_1
    new-instance v1, Landroid/media/AudioAttributes$Builder;

    invoke-direct {v1}, Landroid/media/AudioAttributes$Builder;-><init>()V

    const/4 v2, 0x2

    invoke-virtual {v1, v2}, Landroid/media/AudioAttributes$Builder;->setContentType(I)Landroid/media/AudioAttributes$Builder;

    move-result-object v1

    invoke-virtual {v1, v0}, Landroid/media/AudioAttributes$Builder;->setUsage(I)Landroid/media/AudioAttributes$Builder;

    move-result-object v1

    invoke-virtual {v1}, Landroid/media/AudioAttributes$Builder;->build()Landroid/media/AudioAttributes;

    move-result-object v1

    invoke-virtual {p1, v1}, Landroid/media/MediaPlayer;->setAudioAttributes(Landroid/media/AudioAttributes;)V

    .line 39
    sget-object p1, Lcom/jo0sef/flow/Player;->mp:Landroid/media/MediaPlayer;

    sget-object v1, Lcom/jo0sef/flow/S;->ctx:Landroid/content/Context;

    invoke-virtual {p1, v1, v0}, Landroid/media/MediaPlayer;->setWakeMode(Landroid/content/Context;I)V

    .line 40
    sget-object p1, Lcom/jo0sef/flow/Player;->mp:Landroid/media/MediaPlayer;

    sget-object v1, Lcom/jo0sef/flow/Player;->path:Ljava/lang/String;

    invoke-virtual {p1, v1}, Landroid/media/MediaPlayer;->setDataSource(Ljava/lang/String;)V

    .line 41
    sget-object p1, Lcom/jo0sef/flow/Player;->surface:Landroid/view/Surface;

    if-eqz p1, :cond_1

    sget-object v1, Lcom/jo0sef/flow/Player;->mp:Landroid/media/MediaPlayer;

    invoke-virtual {v1, p1}, Landroid/media/MediaPlayer;->setSurface(Landroid/view/Surface;)V

    .line 42
    :cond_1
    sget-object p1, Lcom/jo0sef/flow/Player;->mp:Landroid/media/MediaPlayer;

    new-instance v1, Lcom/jo0sef/flow/Player$$ExternalSyntheticLambda1;

    invoke-direct {v1}, Lcom/jo0sef/flow/Player$$ExternalSyntheticLambda1;-><init>()V

    invoke-virtual {p1, v1}, Landroid/media/MediaPlayer;->setOnVideoSizeChangedListener(Landroid/media/MediaPlayer$OnVideoSizeChangedListener;)V

    .line 43
    sget-object p1, Lcom/jo0sef/flow/Player;->mp:Landroid/media/MediaPlayer;

    new-instance v1, Lcom/jo0sef/flow/Player$$ExternalSyntheticLambda2;

    invoke-direct {v1, p0}, Lcom/jo0sef/flow/Player$$ExternalSyntheticLambda2;-><init>(I)V

    invoke-virtual {p1, v1}, Landroid/media/MediaPlayer;->setOnPreparedListener(Landroid/media/MediaPlayer$OnPreparedListener;)V

    .line 44
    sget-object p1, Lcom/jo0sef/flow/Player;->mp:Landroid/media/MediaPlayer;

    new-instance v1, Lcom/jo0sef/flow/Player$$ExternalSyntheticLambda3;

    invoke-direct {v1, p0}, Lcom/jo0sef/flow/Player$$ExternalSyntheticLambda3;-><init>(I)V

    invoke-virtual {p1, v1}, Landroid/media/MediaPlayer;->setOnCompletionListener(Landroid/media/MediaPlayer$OnCompletionListener;)V

    .line 45
    sget-object p1, Lcom/jo0sef/flow/Player;->mp:Landroid/media/MediaPlayer;

    new-instance v1, Lcom/jo0sef/flow/Player$$ExternalSyntheticLambda4;

    invoke-direct {v1, p0}, Lcom/jo0sef/flow/Player$$ExternalSyntheticLambda4;-><init>(I)V

    invoke-virtual {p1, v1}, Landroid/media/MediaPlayer;->setOnErrorListener(Landroid/media/MediaPlayer$OnErrorListener;)V

    .line 46
    sget-object p1, Lcom/jo0sef/flow/Player;->mp:Landroid/media/MediaPlayer;

    invoke-virtual {p1}, Landroid/media/MediaPlayer;->prepareAsync()V
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_1

    goto :goto_1

    .line 47
    :catch_1
    sput-boolean v0, Lcom/jo0sef/flow/Player;->error:Z

    .line 48
    :goto_1
    new-instance p1, Ljava/lang/Thread;

    new-instance v0, Lcom/jo0sef/flow/Player$$ExternalSyntheticLambda5;

    invoke-direct {v0, p0}, Lcom/jo0sef/flow/Player$$ExternalSyntheticLambda5;-><init>(I)V

    invoke-direct {p1, v0}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;)V

    invoke-virtual {p1}, Ljava/lang/Thread;->start()V

    .line 49
    invoke-static {}, Lcom/jo0sef/flow/Player;->changed()V

    return-void
.end method

.method static stop()V
    .locals 2

    .line 84
    sget v0, Lcom/jo0sef/flow/Player;->generation:I

    add-int/lit8 v0, v0, 0x1

    sput v0, Lcom/jo0sef/flow/Player;->generation:I

    .line 85
    sget-object v0, Lcom/jo0sef/flow/Player;->mp:Landroid/media/MediaPlayer;

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    :try_start_0
    invoke-virtual {v0, v1}, Landroid/media/MediaPlayer;->setSurface(Landroid/view/Surface;)V

    sget-object v0, Lcom/jo0sef/flow/Player;->mp:Landroid/media/MediaPlayer;

    invoke-virtual {v0}, Landroid/media/MediaPlayer;->stop()V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    :catch_0
    :try_start_1
    sget-object v0, Lcom/jo0sef/flow/Player;->mp:Landroid/media/MediaPlayer;

    invoke-virtual {v0}, Landroid/media/MediaPlayer;->release()V
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_1

    .line 86
    :catch_1
    :cond_0
    sput-object v1, Lcom/jo0sef/flow/Player;->mp:Landroid/media/MediaPlayer;

    const/4 v0, 0x0

    sput-boolean v0, Lcom/jo0sef/flow/Player;->prepared:Z

    const-string v0, ""

    sput-object v0, Lcom/jo0sef/flow/Player;->path:Ljava/lang/String;

    sput-object v1, Lcom/jo0sef/flow/Player;->cover:Landroid/graphics/Bitmap;

    .line 87
    :try_start_2
    sget-object v0, Lcom/jo0sef/flow/Player;->am:Landroid/media/AudioManager;

    if-eqz v0, :cond_1

    sget-object v1, Lcom/jo0sef/flow/Player;->focus:Landroid/media/AudioManager$OnAudioFocusChangeListener;

    invoke-virtual {v0, v1}, Landroid/media/AudioManager;->abandonAudioFocus(Landroid/media/AudioManager$OnAudioFocusChangeListener;)I
    :try_end_2
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_2

    .line 88
    :catch_2
    :cond_1
    sget-boolean v0, Lcom/jo0sef/flow/Player;->switching:Z

    if-nez v0, :cond_2

    invoke-static {}, Lcom/jo0sef/flow/Player;->changed()V

    :cond_2
    return-void
.end method

.method static toggle()V
    .locals 2

    .line 52
    sget-object v0, Lcom/jo0sef/flow/Player;->mp:Landroid/media/MediaPlayer;

    if-eqz v0, :cond_2

    sget-boolean v1, Lcom/jo0sef/flow/Player;->prepared:Z

    if-nez v1, :cond_0

    goto :goto_1

    :cond_0
    :try_start_0
    invoke-virtual {v0}, Landroid/media/MediaPlayer;->isPlaying()Z

    move-result v0

    if-eqz v0, :cond_1

    sget-object v0, Lcom/jo0sef/flow/Player;->mp:Landroid/media/MediaPlayer;

    invoke-virtual {v0}, Landroid/media/MediaPlayer;->pause()V

    goto :goto_0

    :cond_1
    sget-object v0, Lcom/jo0sef/flow/Player;->mp:Landroid/media/MediaPlayer;

    invoke-virtual {v0}, Landroid/media/MediaPlayer;->start()V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    :catch_0
    :goto_0
    invoke-static {}, Lcom/jo0sef/flow/Player;->changed()V

    :cond_2
    :goto_1
    return-void
.end method
