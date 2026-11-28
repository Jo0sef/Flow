.class Lcom/jo0sef/flow/Engine$2;
.super Landroid/webkit/WebViewClient;
.source "Engine.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/jo0sef/flow/Engine;->validate(Ljava/lang/String;Landroid/webkit/ValueCallback;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$cb:Landroid/webkit/ValueCallback;

.field final synthetic val$t:Ljava/lang/String;


# direct methods
.method constructor <init>(Ljava/lang/String;Landroid/webkit/ValueCallback;)V
    .locals 0

    .line 215
    iput-object p1, p0, Lcom/jo0sef/flow/Engine$2;->val$t:Ljava/lang/String;

    iput-object p2, p0, Lcom/jo0sef/flow/Engine$2;->val$cb:Landroid/webkit/ValueCallback;

    invoke-direct {p0}, Landroid/webkit/WebViewClient;-><init>()V

    return-void
.end method

.method static synthetic lambda$onPageFinished$0(Landroid/webkit/ValueCallback;Landroid/webkit/WebView;Ljava/lang/String;)V
    .locals 1

    const-string v0, "true"

    .line 219
    invoke-virtual {v0, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p2

    invoke-static {p2}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p2

    invoke-interface {p0, p2}, Landroid/webkit/ValueCallback;->onReceiveValue(Ljava/lang/Object;)V

    invoke-virtual {p1}, Landroid/webkit/WebView;->destroy()V

    return-void
.end method

.method static synthetic lambda$onPageFinished$1(Ljava/lang/String;Landroid/webkit/WebView;Landroid/webkit/ValueCallback;Ljava/lang/String;)V
    .locals 1

    .line 218
    new-instance p3, Ljava/lang/StringBuilder;

    const-string v0, "(function(){try{"

    invoke-direct {p3, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p3, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p0, "\n;return typeof flowExtract===\'function\'&&flowSelfTest()===true;}catch(e){return false;}})()"

    invoke-virtual {p3, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    .line 219
    new-instance p3, Lcom/jo0sef/flow/Engine$2$$ExternalSyntheticLambda1;

    invoke-direct {p3, p2, p1}, Lcom/jo0sef/flow/Engine$2$$ExternalSyntheticLambda1;-><init>(Landroid/webkit/ValueCallback;Landroid/webkit/WebView;)V

    invoke-virtual {p1, p0, p3}, Landroid/webkit/WebView;->evaluateJavascript(Ljava/lang/String;Landroid/webkit/ValueCallback;)V

    return-void
.end method


# virtual methods
.method public onPageFinished(Landroid/webkit/WebView;Ljava/lang/String;)V
    .locals 2

    .line 217
    iget-object p2, p0, Lcom/jo0sef/flow/Engine$2;->val$t:Ljava/lang/String;

    iget-object v0, p0, Lcom/jo0sef/flow/Engine$2;->val$cb:Landroid/webkit/ValueCallback;

    new-instance v1, Lcom/jo0sef/flow/Engine$2$$ExternalSyntheticLambda0;

    invoke-direct {v1, p2, p1, v0}, Lcom/jo0sef/flow/Engine$2$$ExternalSyntheticLambda0;-><init>(Ljava/lang/String;Landroid/webkit/WebView;Landroid/webkit/ValueCallback;)V

    const-string p2, "var __cbs={},__n=0;function http(o){return new Promise(function(res,rej){var id=++__n;__cbs[id]=[res,rej];Native.http(id,JSON.stringify(o));});}function __httpDone(id,json){var c=__cbs[id];delete __cbs[id];if(!c)return;var r=JSON.parse(json);if(r.error)c[1](new Error(r.error));else c[0](r);}\n"

    invoke-virtual {p1, p2, v1}, Landroid/webkit/WebView;->evaluateJavascript(Ljava/lang/String;Landroid/webkit/ValueCallback;)V

    return-void
.end method
