.class final Lcom/jo0sef/flow/Thumbs;
.super Ljava/lang/Object;
.source "Thumbs.java"


# static fields
.field static final NONE:Landroid/graphics/Bitmap;

.field static final cache:Landroid/util/LruCache;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroid/util/LruCache<",
            "Ljava/lang/String;",
            "Landroid/graphics/Bitmap;",
            ">;"
        }
    .end annotation
.end field

.field static final main:Landroid/os/Handler;

.field static final pool:Ljava/util/concurrent/ExecutorService;


# direct methods
.method static constructor <clinit>()V
    .locals 2

    .line 15
    new-instance v0, Lcom/jo0sef/flow/Thumbs$1;

    const/high16 v1, 0x3c00000

    invoke-direct {v0, v1}, Lcom/jo0sef/flow/Thumbs$1;-><init>(I)V

    sput-object v0, Lcom/jo0sef/flow/Thumbs;->cache:Landroid/util/LruCache;

    const/4 v0, 0x2

    .line 16
    invoke-static {v0}, Ljava/util/concurrent/Executors;->newFixedThreadPool(I)Ljava/util/concurrent/ExecutorService;

    move-result-object v0

    sput-object v0, Lcom/jo0sef/flow/Thumbs;->pool:Ljava/util/concurrent/ExecutorService;

    .line 17
    new-instance v0, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    sput-object v0, Lcom/jo0sef/flow/Thumbs;->main:Landroid/os/Handler;

    const/4 v0, 0x1

    .line 18
    sget-object v1, Landroid/graphics/Bitmap$Config;->ALPHA_8:Landroid/graphics/Bitmap$Config;

    invoke-static {v0, v0, v1}, Landroid/graphics/Bitmap;->createBitmap(IILandroid/graphics/Bitmap$Config;)Landroid/graphics/Bitmap;

    move-result-object v0

    sput-object v0, Lcom/jo0sef/flow/Thumbs;->NONE:Landroid/graphics/Bitmap;

    return-void
.end method

.method constructor <init>()V
    .locals 0

    .line 14
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static clear()V
    .locals 1

    .line 24
    sget-object v0, Lcom/jo0sef/flow/Thumbs;->cache:Landroid/util/LruCache;

    invoke-virtual {v0}, Landroid/util/LruCache;->evictAll()V

    return-void
.end method

.method static decodeFile(Ljava/io/File;I)Landroid/graphics/Bitmap;
    .locals 4

    .line 48
    new-instance v0, Landroid/graphics/BitmapFactory$Options;

    invoke-direct {v0}, Landroid/graphics/BitmapFactory$Options;-><init>()V

    const/4 v1, 0x1

    iput-boolean v1, v0, Landroid/graphics/BitmapFactory$Options;->inJustDecodeBounds:Z

    invoke-virtual {p0}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v2

    invoke-static {v2, v0}, Landroid/graphics/BitmapFactory;->decodeFile(Ljava/lang/String;Landroid/graphics/BitmapFactory$Options;)Landroid/graphics/Bitmap;

    .line 49
    :goto_0
    iget v2, v0, Landroid/graphics/BitmapFactory$Options;->outWidth:I

    mul-int/lit8 v3, v1, 0x2

    div-int/2addr v2, v3

    if-lt v2, p1, :cond_0

    iget v2, v0, Landroid/graphics/BitmapFactory$Options;->outHeight:I

    div-int/2addr v2, v3

    if-lt v2, p1, :cond_0

    move v1, v3

    goto :goto_0

    .line 50
    :cond_0
    new-instance p1, Landroid/graphics/BitmapFactory$Options;

    invoke-direct {p1}, Landroid/graphics/BitmapFactory$Options;-><init>()V

    iput v1, p1, Landroid/graphics/BitmapFactory$Options;->inSampleSize:I

    invoke-virtual {p0}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0, p1}, Landroid/graphics/BitmapFactory;->decodeFile(Ljava/lang/String;Landroid/graphics/BitmapFactory$Options;)Landroid/graphics/Bitmap;

    move-result-object p0

    return-object p0
.end method

.method static into(Landroid/widget/ImageView;Ljava/io/File;I)V
    .locals 8

    .line 28
    invoke-virtual {p1}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Landroid/widget/ImageView;->setTag(Ljava/lang/Object;)V

    .line 29
    invoke-static {p1}, Lcom/jo0sef/flow/Thumbs;->key(Ljava/io/File;)Ljava/lang/String;

    move-result-object v5

    sget-object v0, Lcom/jo0sef/flow/Thumbs;->cache:Landroid/util/LruCache;

    invoke-virtual {v0, v5}, Landroid/util/LruCache;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/graphics/Bitmap;

    if-eqz v0, :cond_1

    .line 30
    sget-object p1, Lcom/jo0sef/flow/Thumbs;->NONE:Landroid/graphics/Bitmap;

    if-eq v0, p1, :cond_0

    invoke-virtual {p0, v0}, Landroid/widget/ImageView;->setImageBitmap(Landroid/graphics/Bitmap;)V

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    invoke-virtual {p0, p1}, Landroid/widget/ImageView;->setImageDrawable(Landroid/graphics/drawable/Drawable;)V

    :goto_0
    return-void

    .line 31
    :cond_1
    invoke-virtual {p1}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v4

    .line 32
    sget-object v0, Lcom/jo0sef/flow/Thumbs;->pool:Ljava/util/concurrent/ExecutorService;

    new-instance v7, Lcom/jo0sef/flow/Thumbs$$ExternalSyntheticLambda0;

    move-object v1, v7

    move v2, p2

    move-object v3, p1

    move-object v6, p0

    invoke-direct/range {v1 .. v6}, Lcom/jo0sef/flow/Thumbs$$ExternalSyntheticLambda0;-><init>(ILjava/io/File;Ljava/lang/String;Ljava/lang/String;Landroid/widget/ImageView;)V

    invoke-interface {v0, v7}, Ljava/util/concurrent/ExecutorService;->execute(Ljava/lang/Runnable;)V

    return-void
.end method

.method static key(Ljava/io/File;)Ljava/lang/String;
    .locals 5

    .line 21
    invoke-virtual {p0}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/jo0sef/flow/Covers;->sidecar(Ljava/lang/String;)Ljava/io/File;

    move-result-object v0

    .line 22
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p0}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, "|"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/io/File;->lastModified()J

    move-result-wide v3

    invoke-virtual {v1, v3, v4}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/io/File;->exists()Z

    move-result p0

    if-eqz p0, :cond_0

    invoke-virtual {v0}, Ljava/io/File;->lastModified()J

    move-result-wide v2

    goto :goto_0

    :cond_0
    const-wide/16 v2, 0x0

    :goto_0
    invoke-virtual {v1, v2, v3}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method static synthetic lambda$into$0(Ljava/lang/String;Landroid/widget/ImageView;Landroid/graphics/Bitmap;)V
    .locals 1

    .line 43
    invoke-virtual {p1}, Landroid/widget/ImageView;->getTag()Ljava/lang/Object;

    move-result-object v0

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_0

    invoke-virtual {p1, p2}, Landroid/widget/ImageView;->setImageBitmap(Landroid/graphics/Bitmap;)V

    :cond_0
    return-void
.end method

.method static synthetic lambda$into$1(ILjava/io/File;Ljava/lang/String;Ljava/lang/String;Landroid/widget/ImageView;)V
    .locals 5

    const/4 v0, 0x1

    const/16 v1, 0xa0

    const/4 v2, 0x0

    if-ne p0, v0, :cond_1

    .line 35
    :try_start_0
    invoke-static {p1}, Lcom/jo0sef/flow/Thumbs;->readHead(Ljava/io/File;)[B

    move-result-object p0

    invoke-static {p0, v1}, Lcom/jo0sef/flow/Covers;->decode([BI)Landroid/graphics/Bitmap;

    move-result-object v2

    if-eqz v2, :cond_0

    goto :goto_1

    :cond_0
    invoke-static {p1, v1}, Lcom/jo0sef/flow/Thumbs;->decodeFile(Ljava/io/File;I)Landroid/graphics/Bitmap;

    move-result-object p0

    :goto_0
    move-object v2, p0

    goto :goto_1

    :cond_1
    const/16 p1, 0xc8

    const/4 v0, 0x2

    if-ne p0, v0, :cond_3

    .line 37
    invoke-static {p2}, Lcom/jo0sef/flow/Covers;->sidecar(Ljava/lang/String;)Ljava/io/File;

    move-result-object p0

    .line 38
    invoke-virtual {p0}, Ljava/io/File;->exists()Z

    move-result v3

    if-eqz v3, :cond_2

    invoke-static {p0}, Lcom/jo0sef/flow/Thumbs;->readFile(Ljava/io/File;)[B

    move-result-object p0

    invoke-static {p0, v1}, Lcom/jo0sef/flow/Covers;->decode([BI)Landroid/graphics/Bitmap;

    move-result-object v2

    :cond_2
    if-nez v2, :cond_4

    .line 39
    new-instance p0, Landroid/media/MediaMetadataRetriever;

    invoke-direct {p0}, Landroid/media/MediaMetadataRetriever;-><init>()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    :try_start_1
    invoke-virtual {p0, p2}, Landroid/media/MediaMetadataRetriever;->setDataSource(Ljava/lang/String;)V

    const-wide/32 v3, 0xf4240

    invoke-virtual {p0, v3, v4, v0}, Landroid/media/MediaMetadataRetriever;->getFrameAtTime(JI)Landroid/graphics/Bitmap;

    move-result-object v2
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    :try_start_2
    invoke-virtual {p0}, Landroid/media/MediaMetadataRetriever;->release()V

    if-eqz v2, :cond_4

    invoke-static {v2, p1}, Lcom/jo0sef/flow/Thumbs;->scale(Landroid/graphics/Bitmap;I)Landroid/graphics/Bitmap;

    move-result-object p0

    goto :goto_0

    :catchall_0
    move-exception p1

    invoke-virtual {p0}, Landroid/media/MediaMetadataRetriever;->release()V

    throw p1

    :cond_3
    const/4 v0, 0x3

    if-ne p0, v0, :cond_4

    .line 40
    invoke-static {p2, p1}, Lcom/jo0sef/flow/Covers;->load(Ljava/lang/String;I)Landroid/graphics/Bitmap;

    move-result-object v2
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    .line 42
    :catchall_1
    :cond_4
    :goto_1
    sget-object p0, Lcom/jo0sef/flow/Thumbs;->cache:Landroid/util/LruCache;

    if-nez v2, :cond_5

    sget-object p1, Lcom/jo0sef/flow/Thumbs;->NONE:Landroid/graphics/Bitmap;

    goto :goto_2

    :cond_5
    move-object p1, v2

    :goto_2
    invoke-virtual {p0, p3, p1}, Landroid/util/LruCache;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    if-eqz v2, :cond_6

    .line 43
    sget-object p0, Lcom/jo0sef/flow/Thumbs;->main:Landroid/os/Handler;

    new-instance p1, Lcom/jo0sef/flow/Thumbs$$ExternalSyntheticLambda1;

    invoke-direct {p1, p2, p4, v2}, Lcom/jo0sef/flow/Thumbs$$ExternalSyntheticLambda1;-><init>(Ljava/lang/String;Landroid/widget/ImageView;Landroid/graphics/Bitmap;)V

    invoke-virtual {p0, p1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    :cond_6
    return-void
.end method

.method static readFile(Ljava/io/File;)[B
    .locals 4

    .line 53
    :try_start_0
    new-instance v0, Ljava/io/FileInputStream;

    invoke-direct {v0, p0}, Ljava/io/FileInputStream;-><init>(Ljava/io/File;)V

    invoke-virtual {p0}, Ljava/io/File;->length()J

    move-result-wide v1

    long-to-int p0, v1

    new-array v1, p0, [B

    const/4 v2, 0x0

    :goto_0
    if-ge v2, p0, :cond_1

    sub-int v3, p0, v2

    invoke-virtual {v0, v1, v2, v3}, Ljava/io/FileInputStream;->read([BII)I

    move-result v3

    if-gez v3, :cond_0

    goto :goto_1

    :cond_0
    add-int/2addr v2, v3

    goto :goto_0

    :cond_1
    :goto_1
    invoke-virtual {v0}, Ljava/io/FileInputStream;->close()V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return-object v1

    :catch_0
    const/4 p0, 0x0

    return-object p0
.end method

.method static readHead(Ljava/io/File;)[B
    .locals 0

    const/4 p0, 0x0

    return-object p0
.end method

.method static scale(Landroid/graphics/Bitmap;I)Landroid/graphics/Bitmap;
    .locals 3

    .line 46
    invoke-virtual {p0}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v0

    invoke-virtual {p0}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v1

    invoke-static {v0, v1}, Ljava/lang/Math;->max(II)I

    move-result v2

    if-gt v2, p1, :cond_0

    goto :goto_0

    :cond_0
    mul-int/2addr v0, p1

    div-int/2addr v0, v2

    mul-int/2addr v1, p1

    div-int/2addr v1, v2

    const/4 p1, 0x1

    invoke-static {p0, v0, v1, p1}, Landroid/graphics/Bitmap;->createScaledBitmap(Landroid/graphics/Bitmap;IIZ)Landroid/graphics/Bitmap;

    move-result-object p0

    :goto_0
    return-object p0
.end method
