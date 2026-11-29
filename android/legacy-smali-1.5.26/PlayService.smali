.class public Lcom/jo0sef/flow/PlayService;
.super Landroid/app/Service;
.source "PlayService.java"


# static fields
.field static lastPath:Ljava/lang/String; = ""

.field static running:Z

.field static session:Landroid/media/session/MediaSession;


# direct methods
.method static constructor <clinit>()V
    .locals 0

    return-void
.end method

.method public constructor <init>()V
    .locals 0

    .line 18
    invoke-direct {p0}, Landroid/app/Service;-><init>()V

    return-void
.end method

.method static sync(Landroid/content/Context;)V
    .locals 3

    if-nez p0, :cond_0

    return-void

    .line 23
    :cond_0
    :try_start_0
    invoke-static {}, Lcom/jo0sef/flow/Player;->active()Z

    move-result v0
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    const-class v1, Lcom/jo0sef/flow/PlayService;

    if-eqz v0, :cond_2

    :try_start_1
    new-instance v0, Landroid/content/Intent;

    invoke-direct {v0, p0, v1}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    sget v1, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v2, 0x1a

    if-lt v1, v2, :cond_1

    invoke-virtual {p0, v0}, Landroid/content/Context;->startForegroundService(Landroid/content/Intent;)Landroid/content/ComponentName;

    goto :goto_0

    :cond_1
    invoke-virtual {p0, v0}, Landroid/content/Context;->startService(Landroid/content/Intent;)Landroid/content/ComponentName;

    goto :goto_0

    .line 24
    :cond_2
    sget-boolean v0, Lcom/jo0sef/flow/PlayService;->running:Z

    if-eqz v0, :cond_3

    new-instance v0, Landroid/content/Intent;

    invoke-direct {v0, p0, v1}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    invoke-virtual {p0, v0}, Landroid/content/Context;->stopService(Landroid/content/Intent;)Z
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_0

    :catch_0
    :cond_3
    :goto_0
    return-void
.end method


# virtual methods
.method public onBind(Landroid/content/Intent;)Landroid/os/IBinder;
    .locals 0

    const/4 p1, 0x0

    return-object p1
.end method

.method public onDestroy()V
    .locals 1

    const/4 v0, 0x0

    .line 66
    sput-boolean v0, Lcom/jo0sef/flow/PlayService;->running:Z

    sget-object v0, Lcom/jo0sef/flow/PlayService;->session:Landroid/media/session/MediaSession;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Landroid/media/session/MediaSession;->release()V

    const/4 v0, 0x0

    sput-object v0, Lcom/jo0sef/flow/PlayService;->session:Landroid/media/session/MediaSession;

    :cond_0
    invoke-super {p0}, Landroid/app/Service;->onDestroy()V

    return-void
.end method

.method public onStartCommand(Landroid/content/Intent;II)I
    .locals 11

    if-nez p1, :cond_0

    const/4 p1, 0x0

    goto :goto_0

    .line 29
    :cond_0
    invoke-virtual {p1}, Landroid/content/Intent;->getAction()Ljava/lang/String;

    move-result-object p1

    :goto_0
    const-string p2, "flow.toggle"

    .line 30
    invoke-virtual {p2, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p3

    const-string v0, "flow.stop"

    const/4 v1, 0x2

    if-eqz p3, :cond_1

    invoke-static {}, Lcom/jo0sef/flow/Player;->toggle()V

    goto :goto_1

    :cond_1
    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_2

    invoke-static {}, Lcom/jo0sef/flow/Player;->stop()V

    invoke-virtual {p0}, Lcom/jo0sef/flow/PlayService;->stopSelf()V

    return v1

    .line 31
    :cond_2
    :goto_1
    invoke-static {}, Lcom/jo0sef/flow/Player;->active()Z

    move-result p1

    const/4 p3, 0x1

    if-nez p1, :cond_3

    invoke-virtual {p0, p3}, Lcom/jo0sef/flow/PlayService;->stopForeground(Z)V

    invoke-virtual {p0}, Lcom/jo0sef/flow/PlayService;->stopSelf()V

    return v1

    .line 32
    :cond_3
    sput-boolean p3, Lcom/jo0sef/flow/PlayService;->running:Z

    const-string p1, "notification"

    .line 33
    invoke-virtual {p0, p1}, Lcom/jo0sef/flow/PlayService;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroid/app/NotificationManager;

    .line 34
    sget v2, Landroid/os/Build$VERSION;->SDK_INT:I

    const-string v3, "play"

    const/16 v4, 0x1a

    if-lt v2, v4, :cond_4

    new-instance v2, Landroid/app/NotificationChannel;

    const-string v5, "Playback"

    invoke-direct {v2, v3, v5, v1}, Landroid/app/NotificationChannel;-><init>(Ljava/lang/String;Ljava/lang/CharSequence;I)V

    invoke-virtual {p1, v2}, Landroid/app/NotificationManager;->createNotificationChannel(Landroid/app/NotificationChannel;)V

    .line 35
    :cond_4
    sget-object p1, Lcom/jo0sef/flow/PlayService;->session:Landroid/media/session/MediaSession;

    const-string v2, "Flow"

    if-nez p1, :cond_5

    .line 36
    new-instance p1, Landroid/media/session/MediaSession;

    invoke-direct {p1, p0, v2}, Landroid/media/session/MediaSession;-><init>(Landroid/content/Context;Ljava/lang/String;)V

    sput-object p1, Lcom/jo0sef/flow/PlayService;->session:Landroid/media/session/MediaSession;

    .line 37
    new-instance v5, Lcom/jo0sef/flow/PlayService$1;

    invoke-direct {v5, p0}, Lcom/jo0sef/flow/PlayService$1;-><init>(Lcom/jo0sef/flow/PlayService;)V

    invoke-virtual {p1, v5}, Landroid/media/session/MediaSession;->setCallback(Landroid/media/session/MediaSession$Callback;)V

    .line 45
    sget-object p1, Lcom/jo0sef/flow/PlayService;->session:Landroid/media/session/MediaSession;

    invoke-virtual {p1, p3}, Landroid/media/session/MediaSession;->setActive(Z)V

    .line 47
    :cond_5
    new-instance p1, Landroid/media/MediaMetadata$Builder;

    invoke-direct {p1}, Landroid/media/MediaMetadata$Builder;-><init>()V

    const-string v5, "android.media.metadata.TITLE"

    sget-object v6, Lcom/jo0sef/flow/Player;->title:Ljava/lang/String;

    invoke-virtual {p1, v5, v6}, Landroid/media/MediaMetadata$Builder;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/media/MediaMetadata$Builder;

    move-result-object p1

    const-string v5, "android.media.metadata.ARTIST"

    invoke-virtual {p1, v5, v2}, Landroid/media/MediaMetadata$Builder;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/media/MediaMetadata$Builder;

    move-result-object p1

    invoke-static {}, Lcom/jo0sef/flow/Player;->dur()I

    move-result v5

    int-to-long v5, v5

    const-string v7, "android.media.metadata.DURATION"

    invoke-virtual {p1, v7, v5, v6}, Landroid/media/MediaMetadata$Builder;->putLong(Ljava/lang/String;J)Landroid/media/MediaMetadata$Builder;

    move-result-object p1

    .line 48
    sget-object v5, Lcom/jo0sef/flow/Player;->cover:Landroid/graphics/Bitmap;

    if-eqz v5, :cond_6

    const-string v5, "android.media.metadata.ALBUM_ART"

    sget-object v6, Lcom/jo0sef/flow/Player;->cover:Landroid/graphics/Bitmap;

    invoke-virtual {p1, v5, v6}, Landroid/media/MediaMetadata$Builder;->putBitmap(Ljava/lang/String;Landroid/graphics/Bitmap;)Landroid/media/MediaMetadata$Builder;

    move-result-object v5

    const-string v6, "android.media.metadata.ART"

    sget-object v7, Lcom/jo0sef/flow/Player;->cover:Landroid/graphics/Bitmap;

    invoke-virtual {v5, v6, v7}, Landroid/media/MediaMetadata$Builder;->putBitmap(Ljava/lang/String;Landroid/graphics/Bitmap;)Landroid/media/MediaMetadata$Builder;

    .line 49
    :cond_6
    sget-object v5, Lcom/jo0sef/flow/PlayService;->session:Landroid/media/session/MediaSession;

    invoke-virtual {p1}, Landroid/media/MediaMetadata$Builder;->build()Landroid/media/MediaMetadata;

    move-result-object p1

    invoke-virtual {v5, p1}, Landroid/media/session/MediaSession;->setMetadata(Landroid/media/MediaMetadata;)V

    .line 50
    invoke-static {}, Lcom/jo0sef/flow/Player;->playing()Z

    move-result p1

    .line 51
    sget-object v5, Lcom/jo0sef/flow/PlayService;->session:Landroid/media/session/MediaSession;

    new-instance v6, Landroid/media/session/PlaybackState$Builder;

    invoke-direct {v6}, Landroid/media/session/PlaybackState$Builder;-><init>()V

    const-wide/16 v7, 0x34f

    invoke-virtual {v6, v7, v8}, Landroid/media/session/PlaybackState$Builder;->setActions(J)Landroid/media/session/PlaybackState$Builder;

    move-result-object v6

    if-eqz p1, :cond_7

    const/4 v7, 0x3

    goto :goto_2

    :cond_7
    move v7, v1

    .line 52
    :goto_2
    invoke-static {}, Lcom/jo0sef/flow/Player;->pos()I

    move-result v8

    int-to-long v8, v8

    if-eqz p1, :cond_8

    sget v10, Lcom/jo0sef/flow/Player;->speed:F

    goto :goto_3

    :cond_8
    const/4 v10, 0x0

    :goto_3
    invoke-virtual {v6, v7, v8, v9, v10}, Landroid/media/session/PlaybackState$Builder;->setState(IJF)Landroid/media/session/PlaybackState$Builder;

    move-result-object v6

    invoke-virtual {v6}, Landroid/media/session/PlaybackState$Builder;->build()Landroid/media/session/PlaybackState;

    move-result-object v6

    .line 51
    invoke-virtual {v5, v6}, Landroid/media/session/MediaSession;->setPlaybackState(Landroid/media/session/PlaybackState;)V

    .line 53
    new-instance v5, Landroid/content/Intent;

    const-class v6, Lcom/jo0sef/flow/MainActivity;

    invoke-direct {v5, p0, v6}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    const/high16 v6, 0x24000000

    invoke-virtual {v5, v6}, Landroid/content/Intent;->setFlags(I)Landroid/content/Intent;

    const/4 v6, 0x0

    const/high16 v7, 0xc000000

    .line 54
    invoke-static {p0, v6, v5, v7}, Landroid/app/PendingIntent;->getActivity(Landroid/content/Context;ILandroid/content/Intent;I)Landroid/app/PendingIntent;

    move-result-object v5

    .line 55
    new-instance v8, Landroid/content/Intent;

    const-class v9, Lcom/jo0sef/flow/PlayService;

    invoke-direct {v8, p0, v9}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    invoke-virtual {v8, p2}, Landroid/content/Intent;->setAction(Ljava/lang/String;)Landroid/content/Intent;

    move-result-object p2

    invoke-static {p0, p3, p2, v7}, Landroid/app/PendingIntent;->getService(Landroid/content/Context;ILandroid/content/Intent;I)Landroid/app/PendingIntent;

    move-result-object p2

    .line 56
    new-instance v8, Landroid/content/Intent;

    invoke-direct {v8, p0, v9}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    invoke-virtual {v8, v0}, Landroid/content/Intent;->setAction(Ljava/lang/String;)Landroid/content/Intent;

    move-result-object v0

    invoke-static {p0, v1, v0, v7}, Landroid/app/PendingIntent;->getService(Landroid/content/Context;ILandroid/content/Intent;I)Landroid/app/PendingIntent;

    move-result-object v0

    .line 57
    sget v7, Landroid/os/Build$VERSION;->SDK_INT:I

    if-lt v7, v4, :cond_9

    new-instance v4, Landroid/app/Notification$Builder;

    invoke-direct {v4, p0, v3}, Landroid/app/Notification$Builder;-><init>(Landroid/content/Context;Ljava/lang/String;)V

    goto :goto_4

    :cond_9
    new-instance v4, Landroid/app/Notification$Builder;

    invoke-direct {v4, p0}, Landroid/app/Notification$Builder;-><init>(Landroid/content/Context;)V

    :goto_4
    const v3, 0x7f020017

    .line 58
    invoke-virtual {v4, v3}, Landroid/app/Notification$Builder;->setSmallIcon(I)Landroid/app/Notification$Builder;

    move-result-object v3

    sget-object v7, Lcom/jo0sef/flow/Player;->title:Ljava/lang/String;

    invoke-virtual {v3, v7}, Landroid/app/Notification$Builder;->setContentTitle(Ljava/lang/CharSequence;)Landroid/app/Notification$Builder;

    move-result-object v3

    invoke-virtual {v3, v2}, Landroid/app/Notification$Builder;->setContentText(Ljava/lang/CharSequence;)Landroid/app/Notification$Builder;

    move-result-object v2

    invoke-virtual {v2, v5}, Landroid/app/Notification$Builder;->setContentIntent(Landroid/app/PendingIntent;)Landroid/app/Notification$Builder;

    move-result-object v2

    invoke-virtual {v2, p1}, Landroid/app/Notification$Builder;->setOngoing(Z)Landroid/app/Notification$Builder;

    move-result-object v2

    invoke-virtual {v2, p3}, Landroid/app/Notification$Builder;->setVisibility(I)Landroid/app/Notification$Builder;

    move-result-object v2

    new-instance v3, Landroid/app/Notification$Action$Builder;

    if-eqz p1, :cond_a

    const v5, 0x7f02001a

    goto :goto_5

    :cond_a
    const v5, 0x7f02001c

    .line 59
    :goto_5
    invoke-static {p0, v5}, Landroid/graphics/drawable/Icon;->createWithResource(Landroid/content/Context;I)Landroid/graphics/drawable/Icon;

    move-result-object v5

    if-eqz p1, :cond_b

    const-string p1, "Pause"

    goto :goto_6

    :cond_b
    const-string p1, "Play"

    :goto_6
    invoke-direct {v3, v5, p1, p2}, Landroid/app/Notification$Action$Builder;-><init>(Landroid/graphics/drawable/Icon;Ljava/lang/CharSequence;Landroid/app/PendingIntent;)V

    invoke-virtual {v3}, Landroid/app/Notification$Action$Builder;->build()Landroid/app/Notification$Action;

    move-result-object p1

    invoke-virtual {v2, p1}, Landroid/app/Notification$Builder;->addAction(Landroid/app/Notification$Action;)Landroid/app/Notification$Builder;

    move-result-object p1

    new-instance p2, Landroid/app/Notification$Action$Builder;

    const v2, 0x7f020007

    .line 60
    invoke-static {p0, v2}, Landroid/graphics/drawable/Icon;->createWithResource(Landroid/content/Context;I)Landroid/graphics/drawable/Icon;

    move-result-object v2

    const-string v3, "Stop"

    invoke-direct {p2, v2, v3, v0}, Landroid/app/Notification$Action$Builder;-><init>(Landroid/graphics/drawable/Icon;Ljava/lang/CharSequence;Landroid/app/PendingIntent;)V

    invoke-virtual {p2}, Landroid/app/Notification$Action$Builder;->build()Landroid/app/Notification$Action;

    move-result-object p2

    invoke-virtual {p1, p2}, Landroid/app/Notification$Builder;->addAction(Landroid/app/Notification$Action;)Landroid/app/Notification$Builder;

    move-result-object p1

    new-instance p2, Landroid/app/Notification$MediaStyle;

    invoke-direct {p2}, Landroid/app/Notification$MediaStyle;-><init>()V

    sget-object v0, Lcom/jo0sef/flow/PlayService;->session:Landroid/media/session/MediaSession;

    .line 61
    invoke-virtual {v0}, Landroid/media/session/MediaSession;->getSessionToken()Landroid/media/session/MediaSession$Token;

    move-result-object v0

    invoke-virtual {p2, v0}, Landroid/app/Notification$MediaStyle;->setMediaSession(Landroid/media/session/MediaSession$Token;)Landroid/app/Notification$MediaStyle;

    move-result-object p2

    filled-new-array {v6, p3}, [I

    move-result-object p3

    invoke-virtual {p2, p3}, Landroid/app/Notification$MediaStyle;->setShowActionsInCompactView([I)Landroid/app/Notification$MediaStyle;

    move-result-object p2

    invoke-virtual {p1, p2}, Landroid/app/Notification$Builder;->setStyle(Landroid/app/Notification$Style;)Landroid/app/Notification$Builder;

    .line 62
    sget-object p1, Lcom/jo0sef/flow/Player;->cover:Landroid/graphics/Bitmap;

    if-eqz p1, :cond_c

    sget-object p1, Lcom/jo0sef/flow/Player;->cover:Landroid/graphics/Bitmap;

    invoke-virtual {v4, p1}, Landroid/app/Notification$Builder;->setLargeIcon(Landroid/graphics/Bitmap;)Landroid/app/Notification$Builder;

    .line 63
    :cond_c
    :try_start_0
    invoke-virtual {v4}, Landroid/app/Notification$Builder;->build()Landroid/app/Notification;

    move-result-object p1

    invoke-virtual {p0, v1, p1}, Lcom/jo0sef/flow/PlayService;->startForeground(ILandroid/app/Notification;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    :catch_0
    return v1
.end method
