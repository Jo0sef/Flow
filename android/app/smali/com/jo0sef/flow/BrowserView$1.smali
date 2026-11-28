.class Lcom/jo0sef/flow/BrowserView$1;
.super Landroid/webkit/WebViewClient;
.source "BrowserView.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/jo0sef/flow/BrowserView;-><init>(Lcom/jo0sef/flow/MainActivity;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/jo0sef/flow/BrowserView;


# direct methods
.method constructor <init>(Lcom/jo0sef/flow/BrowserView;)V
    .locals 0

    .line 27
    iput-object p1, p0, Lcom/jo0sef/flow/BrowserView$1;->this$0:Lcom/jo0sef/flow/BrowserView;

    invoke-direct {p0}, Landroid/webkit/WebViewClient;-><init>()V

    return-void
.end method


# virtual methods
.method public onPageFinished(Landroid/webkit/WebView;Ljava/lang/String;)V
    .locals 0

    .line 30
    iget-object p1, p0, Lcom/jo0sef/flow/BrowserView$1;->this$0:Lcom/jo0sef/flow/BrowserView;

    invoke-virtual {p1}, Lcom/jo0sef/flow/BrowserView;->upd()V

    return-void
.end method

.method public onPageStarted(Landroid/webkit/WebView;Ljava/lang/String;Landroid/graphics/Bitmap;)V
    .locals 0

    .line 29
    iget-object p1, p0, Lcom/jo0sef/flow/BrowserView$1;->this$0:Lcom/jo0sef/flow/BrowserView;

    invoke-virtual {p1}, Lcom/jo0sef/flow/BrowserView;->upd()V

    return-void
.end method

.method public shouldOverrideUrlLoading(Landroid/webkit/WebView;Landroid/webkit/WebResourceRequest;)Z
    .locals 0

    .line 28
    invoke-interface {p2}, Landroid/webkit/WebResourceRequest;->getUrl()Landroid/net/Uri;

    move-result-object p1

    invoke-virtual {p1}, Landroid/net/Uri;->toString()Ljava/lang/String;

    move-result-object p1

    const-string p2, "http"

    invoke-virtual {p1, p2}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result p1

    if-eqz p1, :cond_0

    const/4 p1, 0x0

    return p1

    :cond_0
    const/4 p1, 0x1

    return p1
.end method
