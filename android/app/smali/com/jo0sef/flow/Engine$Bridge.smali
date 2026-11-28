.class Lcom/jo0sef/flow/Engine$Bridge;
.super Ljava/lang/Object;
.source "Engine.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/jo0sef/flow/Engine;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x8
    name = "Bridge"
.end annotation


# direct methods
.method constructor <init>()V
    .locals 0

    .line 89
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static synthetic lambda$done$1(ILjava/lang/String;)V
    .locals 1

    const/4 v0, 0x0

    .line 91
    invoke-static {p0, p1, v0}, Lcom/jo0sef/flow/Engine;->finish(ILjava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method static synthetic lambda$fail$2(ILjava/lang/String;)V
    .locals 1

    const/4 v0, 0x0

    .line 92
    invoke-static {p0, v0, p1}, Lcom/jo0sef/flow/Engine;->finish(ILjava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method static synthetic lambda$http$0(ILjava/lang/String;)V
    .locals 0

    .line 90
    invoke-static {p0, p1}, Lcom/jo0sef/flow/Engine;->doHttp(ILjava/lang/String;)V

    return-void
.end method


# virtual methods
.method public done(ILjava/lang/String;)V
    .locals 2
    .annotation runtime Landroid/webkit/JavascriptInterface;
    .end annotation

    .line 91
    sget-object v0, Lcom/jo0sef/flow/Engine;->main:Landroid/os/Handler;

    new-instance v1, Lcom/jo0sef/flow/Engine$Bridge$$ExternalSyntheticLambda1;

    invoke-direct {v1, p1, p2}, Lcom/jo0sef/flow/Engine$Bridge$$ExternalSyntheticLambda1;-><init>(ILjava/lang/String;)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void
.end method

.method public fail(ILjava/lang/String;)V
    .locals 2
    .annotation runtime Landroid/webkit/JavascriptInterface;
    .end annotation

    .line 92
    sget-object v0, Lcom/jo0sef/flow/Engine;->main:Landroid/os/Handler;

    new-instance v1, Lcom/jo0sef/flow/Engine$Bridge$$ExternalSyntheticLambda2;

    invoke-direct {v1, p1, p2}, Lcom/jo0sef/flow/Engine$Bridge$$ExternalSyntheticLambda2;-><init>(ILjava/lang/String;)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void
.end method

.method public http(ILjava/lang/String;)V
    .locals 2
    .annotation runtime Landroid/webkit/JavascriptInterface;
    .end annotation

    .line 90
    sget-object v0, Lcom/jo0sef/flow/Engine;->io:Ljava/util/concurrent/ExecutorService;

    new-instance v1, Lcom/jo0sef/flow/Engine$Bridge$$ExternalSyntheticLambda0;

    invoke-direct {v1, p1, p2}, Lcom/jo0sef/flow/Engine$Bridge$$ExternalSyntheticLambda0;-><init>(ILjava/lang/String;)V

    invoke-interface {v0, v1}, Ljava/util/concurrent/ExecutorService;->execute(Ljava/lang/Runnable;)V

    return-void
.end method
