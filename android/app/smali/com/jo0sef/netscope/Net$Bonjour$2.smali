.class Lcom/jo0sef/netscope/Net$Bonjour$2;
.super Ljava/lang/Object;
.source "Net.java"

# interfaces
.implements Landroid/net/nsd/NsdManager$ResolveListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/jo0sef/netscope/Net$Bonjour;->pump()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/jo0sef/netscope/Net$Bonjour;


# direct methods
.method constructor <init>(Lcom/jo0sef/netscope/Net$Bonjour;)V
    .locals 0

    .line 291
    iput-object p1, p0, Lcom/jo0sef/netscope/Net$Bonjour$2;->this$0:Lcom/jo0sef/netscope/Net$Bonjour;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onResolveFailed(Landroid/net/nsd/NsdServiceInfo;I)V
    .locals 1

    .line 292
    iget-object p1, p0, Lcom/jo0sef/netscope/Net$Bonjour$2;->this$0:Lcom/jo0sef/netscope/Net$Bonjour;

    iget-object p1, p1, Lcom/jo0sef/netscope/Net$Bonjour;->queue:Ljava/util/LinkedList;

    monitor-enter p1

    :try_start_0
    iget-object p2, p0, Lcom/jo0sef/netscope/Net$Bonjour$2;->this$0:Lcom/jo0sef/netscope/Net$Bonjour;

    const/4 v0, 0x0

    iput-boolean v0, p2, Lcom/jo0sef/netscope/Net$Bonjour;->resolving:Z

    monitor-exit p1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    iget-object p1, p0, Lcom/jo0sef/netscope/Net$Bonjour$2;->this$0:Lcom/jo0sef/netscope/Net$Bonjour;

    invoke-virtual {p1}, Lcom/jo0sef/netscope/Net$Bonjour;->pump()V

    return-void

    :catchall_0
    move-exception p2

    :try_start_1
    monitor-exit p1
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw p2
.end method

.method public onServiceResolved(Landroid/net/nsd/NsdServiceInfo;)V
    .locals 6

    .line 295
    :try_start_0
    invoke-virtual {p1}, Landroid/net/nsd/NsdServiceInfo;->getHost()Ljava/net/InetAddress;

    move-result-object v0

    .line 296
    instance-of v1, v0, Ljava/net/Inet4Address;

    if-eqz v1, :cond_3

    .line 297
    invoke-virtual {v0}, Ljava/net/InetAddress;->getHostAddress()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/jo0sef/netscope/Net;->ipLong(Ljava/lang/String;)J

    move-result-wide v0

    .line 298
    invoke-virtual {p1}, Landroid/net/nsd/NsdServiceInfo;->getServiceType()Ljava/lang/String;

    move-result-object v2

    if-nez v2, :cond_0

    const-string v2, ""

    goto :goto_0

    :cond_0
    invoke-virtual {p1}, Landroid/net/nsd/NsdServiceInfo;->getServiceType()Ljava/lang/String;

    move-result-object v2

    .line 299
    :goto_0
    iget-object v3, p0, Lcom/jo0sef/netscope/Net$Bonjour$2;->this$0:Lcom/jo0sef/netscope/Net$Bonjour;

    iget-object v3, v3, Lcom/jo0sef/netscope/Net$Bonjour;->names:Ljava/util/Map;

    invoke-static {v0, v1}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v4

    invoke-virtual {p1}, Landroid/net/nsd/NsdServiceInfo;->getServiceName()Ljava/lang/String;

    move-result-object v5

    if-nez v5, :cond_1

    const-string p1, ""

    goto :goto_1

    :cond_1
    invoke-virtual {p1}, Landroid/net/nsd/NsdServiceInfo;->getServiceName()Ljava/lang/String;

    move-result-object p1

    :goto_1
    invoke-interface {v3, v4, p1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 300
    iget-object p1, p0, Lcom/jo0sef/netscope/Net$Bonjour$2;->this$0:Lcom/jo0sef/netscope/Net$Bonjour;

    iget-object p1, p1, Lcom/jo0sef/netscope/Net$Bonjour;->types:Ljava/util/Map;

    invoke-static {v0, v1}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v3

    invoke-interface {p1, v3}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/util/Set;

    if-nez p1, :cond_2

    .line 301
    new-instance p1, Ljava/util/HashSet;

    invoke-direct {p1}, Ljava/util/HashSet;-><init>()V

    invoke-static {p1}, Ljava/util/Collections;->synchronizedSet(Ljava/util/Set;)Ljava/util/Set;

    move-result-object p1

    iget-object v3, p0, Lcom/jo0sef/netscope/Net$Bonjour$2;->this$0:Lcom/jo0sef/netscope/Net$Bonjour;

    iget-object v3, v3, Lcom/jo0sef/netscope/Net$Bonjour;->types:Ljava/util/Map;

    invoke-static {v0, v1}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v0

    invoke-interface {v3, v0, p1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 302
    :cond_2
    invoke-interface {p1, v2}, Ljava/util/Set;->add(Ljava/lang/Object;)Z
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 305
    :catch_0
    :cond_3
    iget-object p1, p0, Lcom/jo0sef/netscope/Net$Bonjour$2;->this$0:Lcom/jo0sef/netscope/Net$Bonjour;

    iget-object p1, p1, Lcom/jo0sef/netscope/Net$Bonjour;->queue:Ljava/util/LinkedList;

    monitor-enter p1

    :try_start_1
    iget-object v0, p0, Lcom/jo0sef/netscope/Net$Bonjour$2;->this$0:Lcom/jo0sef/netscope/Net$Bonjour;

    const/4 v1, 0x0

    iput-boolean v1, v0, Lcom/jo0sef/netscope/Net$Bonjour;->resolving:Z

    monitor-exit p1
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    iget-object p1, p0, Lcom/jo0sef/netscope/Net$Bonjour$2;->this$0:Lcom/jo0sef/netscope/Net$Bonjour;

    invoke-virtual {p1}, Lcom/jo0sef/netscope/Net$Bonjour;->pump()V

    return-void

    :catchall_0
    move-exception v0

    :try_start_2
    monitor-exit p1
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    throw v0
.end method
