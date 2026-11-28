.class Lcom/jo0sef/flow/IgWeb$1;
.super Landroid/webkit/WebViewClient;
.source "IgWeb.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/jo0sef/flow/IgWeb;->fetch(Landroid/content/Context;Ljava/lang/String;Lcom/jo0sef/flow/Engine$Result;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$finish:Ljava/lang/Runnable;

.field final synthetic val$found:[Ljava/lang/String;


# direct methods
.method constructor <init>([Ljava/lang/String;Ljava/lang/Runnable;)V
    .locals 0

    .line 42
    iput-object p1, p0, Lcom/jo0sef/flow/IgWeb$1;->val$found:[Ljava/lang/String;

    iput-object p2, p0, Lcom/jo0sef/flow/IgWeb$1;->val$finish:Ljava/lang/Runnable;

    invoke-direct {p0}, Landroid/webkit/WebViewClient;-><init>()V

    return-void
.end method


# virtual methods
.method public shouldInterceptRequest(Landroid/webkit/WebView;Landroid/webkit/WebResourceRequest;)Landroid/webkit/WebResourceResponse;
    .locals 3

    .line 44
    invoke-interface {p2}, Landroid/webkit/WebResourceRequest;->getUrl()Landroid/net/Uri;

    move-result-object p1

    invoke-virtual {p1}, Landroid/net/Uri;->toString()Ljava/lang/String;

    move-result-object p1

    .line 45
    iget-object p2, p0, Lcom/jo0sef/flow/IgWeb$1;->val$found:[Ljava/lang/String;

    const/4 v0, 0x0

    aget-object p2, p2, v0

    if-nez p2, :cond_2

    const-string p2, ".mp4"

    invoke-virtual {p1, p2}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result p2

    if-nez p2, :cond_0

    const-string p2, "/o1/v/t"

    invoke-virtual {p1, p2}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result p2

    if-eqz p2, :cond_2

    :cond_0
    const-string p2, "cdninstagram"

    invoke-virtual {p1, p2}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result p2

    if-nez p2, :cond_1

    const-string p2, "fbcdn"

    invoke-virtual {p1, p2}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result p2

    if-eqz p2, :cond_2

    :cond_1
    iget-object p2, p0, Lcom/jo0sef/flow/IgWeb$1;->val$found:[Ljava/lang/String;

    const-string v1, "[&?]bytestart=\\d+"

    const-string v2, ""

    invoke-virtual {p1, v1, v2}, Ljava/lang/String;->replaceAll(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    const-string v1, "[&?]byteend=\\d+"

    invoke-virtual {p1, v1, v2}, Ljava/lang/String;->replaceAll(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    aput-object p1, p2, v0

    sget-object p1, Lcom/jo0sef/flow/IgWeb;->main:Landroid/os/Handler;

    iget-object p2, p0, Lcom/jo0sef/flow/IgWeb$1;->val$finish:Ljava/lang/Runnable;

    invoke-virtual {p1, p2}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    :cond_2
    const/4 p1, 0x0

    return-object p1
.end method
