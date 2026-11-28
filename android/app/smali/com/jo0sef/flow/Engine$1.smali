.class Lcom/jo0sef/flow/Engine$1;
.super Landroid/webkit/WebViewClient;
.source "Engine.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/jo0sef/flow/Engine;->load()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# direct methods
.method constructor <init>()V
    .locals 0

    .line 80
    invoke-direct {p0}, Landroid/webkit/WebViewClient;-><init>()V

    return-void
.end method

.method static synthetic lambda$onPageFinished$0(Ljava/lang/String;)V
    .locals 1

    const/4 p0, 0x1

    .line 82
    sput-boolean p0, Lcom/jo0sef/flow/Engine;->ready:Z

    new-instance p0, Ljava/util/ArrayList;

    sget-object v0, Lcom/jo0sef/flow/Engine;->queued:Ljava/util/List;

    invoke-direct {p0, v0}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    sget-object v0, Lcom/jo0sef/flow/Engine;->queued:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->clear()V

    invoke-interface {p0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :goto_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Runnable;

    invoke-interface {v0}, Ljava/lang/Runnable;->run()V

    goto :goto_0

    :cond_0
    return-void
.end method


# virtual methods
.method public onPageFinished(Landroid/webkit/WebView;Ljava/lang/String;)V
    .locals 1

    .line 82
    new-instance p2, Ljava/lang/StringBuilder;

    const-string v0, "var __cbs={},__n=0;function http(o){return new Promise(function(res,rej){var id=++__n;__cbs[id]=[res,rej];Native.http(id,JSON.stringify(o));});}function __httpDone(id,json){var c=__cbs[id];delete __cbs[id];if(!c)return;var r=JSON.parse(json);if(r.error)c[1](new Error(r.error));else c[0](r);}\n"

    invoke-direct {p2, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    sget-object v0, Lcom/jo0sef/flow/Engine;->script:Ljava/lang/String;

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    new-instance v0, Lcom/jo0sef/flow/Engine$1$$ExternalSyntheticLambda0;

    invoke-direct {v0}, Lcom/jo0sef/flow/Engine$1$$ExternalSyntheticLambda0;-><init>()V

    invoke-virtual {p1, p2, v0}, Landroid/webkit/WebView;->evaluateJavascript(Ljava/lang/String;Landroid/webkit/ValueCallback;)V

    return-void
.end method
