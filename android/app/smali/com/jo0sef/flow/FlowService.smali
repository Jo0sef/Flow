.class public Lcom/jo0sef/flow/FlowService;
.super Landroid/app/Service;
.source "FlowService.java"


# static fields
.field static running:Z


# instance fields
.field wfl:Landroid/net/wifi/WifiManager$WifiLock;

.field wl:Landroid/os/PowerManager$WakeLock;


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 14
    invoke-direct {p0}, Landroid/app/Service;-><init>()V

    return-void
.end method

.method static ensureLoaded()V
    .locals 0

    return-void
.end method

.method static sync(Landroid/content/Context;)V
    .locals 4

    const-string v0, "battprompt"

    if-nez p0, :cond_0

    return-void

    .line 29
    :cond_0
    invoke-static {}, Lcom/jo0sef/flow/Mgr;->activeCount()I

    move-result v1

    .line 31
    const-class v2, Lcom/jo0sef/flow/FlowService;

    if-lez v1, :cond_3

    :try_start_0
    sget-object v1, Lcom/jo0sef/flow/S;->sp:Landroid/content/SharedPreferences;

    const/4 v3, 0x0

    invoke-interface {v1, v0, v3}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v1

    if-nez v1, :cond_1

    sget-object v1, Lcom/jo0sef/flow/MainActivity;->cur:Lcom/jo0sef/flow/MainActivity;

    if-eqz v1, :cond_1

    sget-object v1, Lcom/jo0sef/flow/S;->sp:Landroid/content/SharedPreferences;

    invoke-interface {v1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v1

    const/4 v3, 0x1

    invoke-interface {v1, v0, v3}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->apply()V

    sget-object v0, Lcom/jo0sef/flow/MainActivity;->cur:Lcom/jo0sef/flow/MainActivity;

    invoke-virtual {v0}, Lcom/jo0sef/flow/MainActivity;->askBattery()V

    :cond_1
    new-instance v0, Landroid/content/Intent;

    invoke-direct {v0, p0, v2}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    sget v1, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v2, 0x1a

    if-lt v1, v2, :cond_2

    invoke-virtual {p0, v0}, Landroid/content/Context;->startForegroundService(Landroid/content/Intent;)Landroid/content/ComponentName;

    goto :goto_0

    :cond_2
    invoke-virtual {p0, v0}, Landroid/content/Context;->startService(Landroid/content/Intent;)Landroid/content/ComponentName;

    goto :goto_0

    .line 32
    :cond_3
    sget-boolean v0, Lcom/jo0sef/flow/FlowService;->running:Z

    if-eqz v0, :cond_4

    new-instance v0, Landroid/content/Intent;

    invoke-direct {v0, p0, v2}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    invoke-virtual {p0, v0}, Landroid/content/Context;->stopService(Landroid/content/Intent;)Z
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    :catch_0
    :cond_4
    :goto_0
    return-void
.end method


# virtual methods
.method locks(Z)V
    .locals 4

    if-eqz p1, :cond_3

    .line 20
    :try_start_0
    iget-object p1, p0, Lcom/jo0sef/flow/FlowService;->wl:Landroid/os/PowerManager$WakeLock;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    const/4 v0, 0x0

    const-string v1, "flow:dl"

    if-nez p1, :cond_0

    :try_start_1
    const-string p1, "power"

    invoke-virtual {p0, p1}, Lcom/jo0sef/flow/FlowService;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroid/os/PowerManager;

    const/4 v2, 0x1

    invoke-virtual {p1, v2, v1}, Landroid/os/PowerManager;->newWakeLock(ILjava/lang/String;)Landroid/os/PowerManager$WakeLock;

    move-result-object p1

    iput-object p1, p0, Lcom/jo0sef/flow/FlowService;->wl:Landroid/os/PowerManager$WakeLock;

    invoke-virtual {p1, v0}, Landroid/os/PowerManager$WakeLock;->setReferenceCounted(Z)V

    .line 21
    :cond_0
    iget-object p1, p0, Lcom/jo0sef/flow/FlowService;->wl:Landroid/os/PowerManager$WakeLock;

    invoke-virtual {p1}, Landroid/os/PowerManager$WakeLock;->isHeld()Z

    move-result p1

    if-nez p1, :cond_1

    iget-object p1, p0, Lcom/jo0sef/flow/FlowService;->wl:Landroid/os/PowerManager$WakeLock;

    const-wide/32 v2, 0x1499700

    invoke-virtual {p1, v2, v3}, Landroid/os/PowerManager$WakeLock;->acquire(J)V

    .line 22
    :cond_1
    iget-object p1, p0, Lcom/jo0sef/flow/FlowService;->wfl:Landroid/net/wifi/WifiManager$WifiLock;

    if-nez p1, :cond_2

    invoke-virtual {p0}, Lcom/jo0sef/flow/FlowService;->getApplicationContext()Landroid/content/Context;

    move-result-object p1

    const-string v2, "wifi"

    invoke-virtual {p1, v2}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroid/net/wifi/WifiManager;

    const/4 v2, 0x3

    invoke-virtual {p1, v2, v1}, Landroid/net/wifi/WifiManager;->createWifiLock(ILjava/lang/String;)Landroid/net/wifi/WifiManager$WifiLock;

    move-result-object p1

    iput-object p1, p0, Lcom/jo0sef/flow/FlowService;->wfl:Landroid/net/wifi/WifiManager$WifiLock;

    invoke-virtual {p1, v0}, Landroid/net/wifi/WifiManager$WifiLock;->setReferenceCounted(Z)V

    .line 23
    :cond_2
    iget-object p1, p0, Lcom/jo0sef/flow/FlowService;->wfl:Landroid/net/wifi/WifiManager$WifiLock;

    invoke-virtual {p1}, Landroid/net/wifi/WifiManager$WifiLock;->isHeld()Z

    move-result p1

    if-nez p1, :cond_5

    iget-object p1, p0, Lcom/jo0sef/flow/FlowService;->wfl:Landroid/net/wifi/WifiManager$WifiLock;

    invoke-virtual {p1}, Landroid/net/wifi/WifiManager$WifiLock;->acquire()V

    goto :goto_0

    .line 24
    :cond_3
    iget-object p1, p0, Lcom/jo0sef/flow/FlowService;->wl:Landroid/os/PowerManager$WakeLock;

    if-eqz p1, :cond_4

    invoke-virtual {p1}, Landroid/os/PowerManager$WakeLock;->isHeld()Z

    move-result p1

    if-eqz p1, :cond_4

    iget-object p1, p0, Lcom/jo0sef/flow/FlowService;->wl:Landroid/os/PowerManager$WakeLock;

    invoke-virtual {p1}, Landroid/os/PowerManager$WakeLock;->release()V

    :cond_4
    iget-object p1, p0, Lcom/jo0sef/flow/FlowService;->wfl:Landroid/net/wifi/WifiManager$WifiLock;

    if-eqz p1, :cond_5

    invoke-virtual {p1}, Landroid/net/wifi/WifiManager$WifiLock;->isHeld()Z

    move-result p1

    if-eqz p1, :cond_5

    iget-object p1, p0, Lcom/jo0sef/flow/FlowService;->wfl:Landroid/net/wifi/WifiManager$WifiLock;

    invoke-virtual {p1}, Landroid/net/wifi/WifiManager$WifiLock;->release()V
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_0

    :catch_0
    :cond_5
    :goto_0
    return-void
.end method

.method public onBind(Landroid/content/Intent;)Landroid/os/IBinder;
    .locals 0

    const/4 p1, 0x0

    return-object p1
.end method

.method public onDestroy()V
    .locals 1

    const/4 v0, 0x0

    .line 51
    sput-boolean v0, Lcom/jo0sef/flow/FlowService;->running:Z

    invoke-virtual {p0, v0}, Lcom/jo0sef/flow/FlowService;->locks(Z)V

    invoke-super {p0}, Landroid/app/Service;->onDestroy()V

    return-void
.end method

.method public onStartCommand(Landroid/content/Intent;II)I
    .locals 12

    const/4 p2, 0x1

    .line 37
    sput-boolean p2, Lcom/jo0sef/flow/FlowService;->running:Z

    invoke-virtual {p0, p2}, Lcom/jo0sef/flow/FlowService;->locks(Z)V

    if-nez p1, :cond_0

    .line 38
    invoke-static {p0}, Lcom/jo0sef/flow/S;->init(Landroid/content/Context;)V

    invoke-static {}, Lcom/jo0sef/flow/Mgr;->load()V

    invoke-static {}, Lcom/jo0sef/flow/Mgr;->resumePending()V

    :cond_0
    const-string p1, "notification"

    .line 39
    invoke-virtual {p0, p1}, Lcom/jo0sef/flow/FlowService;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroid/app/NotificationManager;

    .line 40
    sget p3, Landroid/os/Build$VERSION;->SDK_INT:I

    const/4 v0, 0x2

    const-string v1, "dl"

    const/16 v2, 0x1a

    if-lt p3, v2, :cond_1

    new-instance p3, Landroid/app/NotificationChannel;

    const-string v3, "Downloads"

    invoke-direct {p3, v1, v3, v0}, Landroid/app/NotificationChannel;-><init>(Ljava/lang/String;Ljava/lang/CharSequence;I)V

    invoke-virtual {p1, p3}, Landroid/app/NotificationManager;->createNotificationChannel(Landroid/app/NotificationChannel;)V

    .line 41
    :cond_1
    invoke-static {}, Lcom/jo0sef/flow/Mgr;->activeCount()I

    move-result p1

    .line 42
    sget-object p3, Lcom/jo0sef/flow/Mgr;->jobs:Ljava/util/List;

    invoke-interface {p3}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p3

    const-wide/16 v3, 0x0

    move-wide v5, v3

    move-wide v7, v5

    :cond_2
    :goto_0
    invoke-interface {p3}, Ljava/util/Iterator;->hasNext()Z

    move-result v9

    if-eqz v9, :cond_4

    invoke-interface {p3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v9

    check-cast v9, Lcom/jo0sef/flow/Job;

    iget-boolean v10, v9, Lcom/jo0sef/flow/Job;->hidden:Z

    if-nez v10, :cond_2

    iget v10, v9, Lcom/jo0sef/flow/Job;->state:I

    if-eqz v10, :cond_3

    iget v10, v9, Lcom/jo0sef/flow/Job;->state:I

    if-eq v10, p2, :cond_3

    iget v10, v9, Lcom/jo0sef/flow/Job;->state:I

    const/4 v11, 0x5

    if-ne v10, v11, :cond_2

    :cond_3
    invoke-virtual {v9}, Lcom/jo0sef/flow/Job;->progress()J

    move-result-wide v10

    add-long/2addr v7, v10

    invoke-virtual {v9}, Lcom/jo0sef/flow/Job;->size()J

    move-result-wide v9

    add-long/2addr v5, v9

    goto :goto_0

    .line 43
    :cond_4
    new-instance p3, Landroid/content/Intent;

    const-class v9, Lcom/jo0sef/flow/MainActivity;

    invoke-direct {p3, p0, v9}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    const/high16 v9, 0x24000000

    invoke-virtual {p3, v9}, Landroid/content/Intent;->setFlags(I)Landroid/content/Intent;

    const/high16 v9, 0xc000000

    const/4 v10, 0x0

    .line 44
    invoke-static {p0, v10, p3, v9}, Landroid/app/PendingIntent;->getActivity(Landroid/content/Context;ILandroid/content/Intent;I)Landroid/app/PendingIntent;

    move-result-object p3

    .line 45
    sget v9, Landroid/os/Build$VERSION;->SDK_INT:I

    if-lt v9, v2, :cond_5

    new-instance v2, Landroid/app/Notification$Builder;

    invoke-direct {v2, p0, v1}, Landroid/app/Notification$Builder;-><init>(Landroid/content/Context;Ljava/lang/String;)V

    goto :goto_1

    :cond_5
    new-instance v2, Landroid/app/Notification$Builder;

    invoke-direct {v2, p0}, Landroid/app/Notification$Builder;-><init>(Landroid/content/Context;)V

    :goto_1
    const v1, 0x7f020009

    .line 46
    invoke-virtual {v2, v1}, Landroid/app/Notification$Builder;->setSmallIcon(I)Landroid/app/Notification$Builder;

    move-result-object v1

    const-string v9, "Flow"

    invoke-virtual {v1, v9}, Landroid/app/Notification$Builder;->setContentTitle(Ljava/lang/CharSequence;)Landroid/app/Notification$Builder;

    move-result-object v1

    new-instance v9, Ljava/lang/StringBuilder;

    invoke-direct {v9}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v9, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p1, " "

    invoke-virtual {v9, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, "downloading"

    const-string v11, "\u0628\u064a\u062a\u062d\u0645\u0651\u0644"

    invoke-static {p1, v11}, Lcom/jo0sef/flow/S;->l(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v9, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v9}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v1, p1}, Landroid/app/Notification$Builder;->setContentText(Ljava/lang/CharSequence;)Landroid/app/Notification$Builder;

    move-result-object p1

    invoke-virtual {p1, p3}, Landroid/app/Notification$Builder;->setContentIntent(Landroid/app/PendingIntent;)Landroid/app/Notification$Builder;

    move-result-object p1

    invoke-virtual {p1, p2}, Landroid/app/Notification$Builder;->setOngoing(Z)Landroid/app/Notification$Builder;

    move-result-object p1

    cmp-long p3, v5, v3

    if-lez p3, :cond_6

    const/16 v1, 0x3e8

    goto :goto_2

    :cond_6
    move v1, v10

    :goto_2
    if-lez p3, :cond_7

    const-wide/16 v3, 0x3e8

    mul-long/2addr v7, v3

    .line 47
    div-long/2addr v7, v5

    long-to-int v3, v7

    goto :goto_3

    :cond_7
    move v3, v10

    :goto_3
    if-gtz p3, :cond_8

    move v10, p2

    :cond_8
    invoke-virtual {p1, v1, v3, v10}, Landroid/app/Notification$Builder;->setProgress(IIZ)Landroid/app/Notification$Builder;

    .line 48
    :try_start_0
    invoke-virtual {v2}, Landroid/app/Notification$Builder;->build()Landroid/app/Notification;

    move-result-object p1

    invoke-virtual {p0, p2, p1}, Lcom/jo0sef/flow/FlowService;->startForeground(ILandroid/app/Notification;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    :catch_0
    return v0
.end method

.method public onTaskRemoved(Landroid/content/Intent;)V
    .locals 0

    .line 52
    invoke-super {p0, p1}, Landroid/app/Service;->onTaskRemoved(Landroid/content/Intent;)V

    return-void
.end method
