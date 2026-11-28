.class final Lcom/jo0sef/flow/IgWeb;
.super Ljava/lang/Object;
.source "IgWeb.java"


# static fields
.field static final UA:Ljava/lang/String; = "Mozilla/5.0 (iPhone; CPU iPhone OS 16_0 like Mac OS X) AppleWebKit/605.1.15 (KHTML, like Gecko) Version/16.0 Mobile/15E148 Safari/604.1"

.field static final main:Landroid/os/Handler;


# direct methods
.method static constructor <clinit>()V
    .locals 2

    .line 19
    new-instance v0, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    sput-object v0, Lcom/jo0sef/flow/IgWeb;->main:Landroid/os/Handler;

    return-void
.end method

.method constructor <init>()V
    .locals 0

    .line 17
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static code(Ljava/lang/String;)Ljava/lang/String;
    .locals 1

    const-string v0, "instagram\\.com/(?:[A-Za-z0-9_.]+/)?(?:p|reel|reels|tv)/([A-Za-z0-9_-]+)"

    .line 20
    invoke-static {v0}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v0

    invoke-virtual {v0, p0}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object p0

    invoke-virtual {p0}, Ljava/util/regex/Matcher;->find()Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    invoke-virtual {p0, v0}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object p0

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    return-object p0
.end method

.method static fetch(Landroid/content/Context;Ljava/lang/String;Lcom/jo0sef/flow/Engine$Result;)V
    .locals 17

    .line 24
    invoke-static/range {p1 .. p1}, Lcom/jo0sef/flow/IgWeb;->code(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    const/4 v0, 0x0

    if-nez v5, :cond_0

    move-object/from16 v4, p2

    .line 25
    invoke-interface {v4, v0, v0}, Lcom/jo0sef/flow/Engine$Result;->on(Lorg/json/JSONObject;Ljava/lang/String;)V

    return-void

    :cond_0
    move-object/from16 v4, p2

    .line 26
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "https://www.instagram.com/p/"

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, "/embed/captioned/"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "https://www.instagram.com/reel/"

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v6, "/embed/"

    invoke-virtual {v2, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v6, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v3, "/"

    invoke-virtual {v6, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    filled-new-array {v1, v2, v3}, [Ljava/lang/String;

    move-result-object v15

    .line 27
    new-instance v14, Landroid/webkit/WebView;

    move-object/from16 v1, p0

    invoke-direct {v14, v1}, Landroid/webkit/WebView;-><init>(Landroid/content/Context;)V

    const/4 v1, 0x1

    new-array v7, v1, [Z

    const/16 v16, 0x0

    aput-boolean v16, v7, v16

    .line 28
    filled-new-array {v0}, [Ljava/lang/String;

    move-result-object v9

    filled-new-array/range {v16 .. v16}, [I

    move-result-object v12

    filled-new-array/range {v16 .. v16}, [I

    move-result-object v11

    .line 29
    invoke-virtual {v14}, Landroid/webkit/WebView;->getSettings()Landroid/webkit/WebSettings;

    move-result-object v0

    invoke-virtual {v0, v1}, Landroid/webkit/WebSettings;->setJavaScriptEnabled(Z)V

    invoke-virtual {v0, v1}, Landroid/webkit/WebSettings;->setDomStorageEnabled(Z)V

    const-string v2, "Mozilla/5.0 (iPhone; CPU iPhone OS 16_0 like Mac OS X) AppleWebKit/605.1.15 (KHTML, like Gecko) Version/16.0 Mobile/15E148 Safari/604.1"

    invoke-virtual {v0, v2}, Landroid/webkit/WebSettings;->setUserAgentString(Ljava/lang/String;)V

    invoke-virtual {v0, v1}, Landroid/webkit/WebSettings;->setMediaPlaybackRequiresUserGesture(Z)V

    new-array v13, v1, [Ljava/lang/Runnable;

    .line 31
    new-instance v10, Lcom/jo0sef/flow/IgWeb$$ExternalSyntheticLambda1;

    move-object v0, v10

    move-object v1, v7

    move-object v2, v14

    move-object v3, v9

    invoke-direct/range {v0 .. v5}, Lcom/jo0sef/flow/IgWeb$$ExternalSyntheticLambda1;-><init>([ZLandroid/webkit/WebView;[Ljava/lang/String;Lcom/jo0sef/flow/Engine$Result;Ljava/lang/String;)V

    .line 42
    new-instance v0, Lcom/jo0sef/flow/IgWeb$1;

    invoke-direct {v0, v9, v10}, Lcom/jo0sef/flow/IgWeb$1;-><init>([Ljava/lang/String;Ljava/lang/Runnable;)V

    invoke-virtual {v14, v0}, Landroid/webkit/WebView;->setWebViewClient(Landroid/webkit/WebViewClient;)V

    .line 49
    new-instance v0, Lcom/jo0sef/flow/IgWeb$$ExternalSyntheticLambda2;

    move-object v6, v0

    move-object v8, v14

    move-object v1, v13

    move-object v13, v15

    move-object v14, v1

    invoke-direct/range {v6 .. v14}, Lcom/jo0sef/flow/IgWeb$$ExternalSyntheticLambda2;-><init>([ZLandroid/webkit/WebView;[Ljava/lang/String;Ljava/lang/Runnable;[I[I[Ljava/lang/String;[Ljava/lang/Runnable;)V

    aput-object v0, v1, v16

    .line 61
    aget-object v0, v15, v16

    invoke-virtual {v2, v0}, Landroid/webkit/WebView;->loadUrl(Ljava/lang/String;)V

    .line 62
    sget-object v0, Lcom/jo0sef/flow/IgWeb;->main:Landroid/os/Handler;

    aget-object v1, v1, v16

    const-wide/16 v2, 0x5dc

    invoke-virtual {v0, v1, v2, v3}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    return-void
.end method

.method static synthetic lambda$fetch$0([ZLandroid/webkit/WebView;[Ljava/lang/String;Lcom/jo0sef/flow/Engine$Result;Ljava/lang/String;)V
    .locals 6

    const-string v0, ""

    const-string v1, "Instagram "

    const/4 v2, 0x0

    .line 32
    aget-boolean v3, p0, v2

    if-eqz v3, :cond_0

    return-void

    :cond_0
    const/4 v3, 0x1

    aput-boolean v3, p0, v2

    .line 33
    :try_start_0
    invoke-virtual {p1}, Landroid/webkit/WebView;->stopLoading()V

    invoke-virtual {p1}, Landroid/webkit/WebView;->destroy()V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 34
    :catch_0
    aget-object p0, p2, v2

    const/4 p1, 0x0

    if-nez p0, :cond_1

    const-string p0, "Instagram: no public video was found. The post may be private, deleted, or Instagram asked for a login from this network."

    const-string p2, "\u0625\u0646\u0633\u062a\u062c\u0631\u0627\u0645: \u0645\u0641\u064a\u0634 \u0641\u064a\u062f\u064a\u0648 \u0639\u0627\u0645 \u0627\u062a\u0644\u0642\u0649. \u0645\u0645\u0643\u0646 \u0627\u0644\u0628\u0648\u0633\u062a \u062e\u0627\u0635 \u0623\u0648 \u0627\u062a\u0645\u0633\u062d \u0623\u0648 \u0625\u0646\u0633\u062a\u062c\u0631\u0627\u0645 \u0637\u0644\u0628 \u062a\u0633\u062c\u064a\u0644 \u062f\u062e\u0648\u0644 \u0645\u0646 \u0627\u0644\u0634\u0628\u0643\u0629 \u062f\u064a."

    invoke-static {p0, p2}, Lcom/jo0sef/flow/S;->l(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    invoke-interface {p3, p1, p0}, Lcom/jo0sef/flow/Engine$Result;->on(Lorg/json/JSONObject;Ljava/lang/String;)V

    return-void

    .line 36
    :cond_1
    :try_start_1
    new-instance p0, Lorg/json/JSONObject;

    invoke-direct {p0}, Lorg/json/JSONObject;-><init>()V

    const-string v3, "id"

    const-string v4, "ig"

    invoke-virtual {p0, v3, v4}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    move-result-object p0

    const-string v3, "kind"

    const-string v4, "muxed"

    invoke-virtual {p0, v3, v4}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    move-result-object p0

    const-string v3, "label"

    const-string v4, "Video"

    invoke-virtual {p0, v3, v4}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    move-result-object p0

    const-string v3, "detail"

    const-string v4, "MP4"

    invoke-virtual {p0, v3, v4}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    move-result-object p0

    const-string v3, "ext"

    const-string v4, "mp4"

    invoke-virtual {p0, v3, v4}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    move-result-object p0

    const-string v3, "size"

    invoke-virtual {p0, v3, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    move-result-object p0

    const-string v3, "url"

    aget-object p2, p2, v2

    invoke-virtual {p0, v3, p2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    move-result-object p0

    const-string p2, "headers"

    new-instance v3, Lorg/json/JSONObject;

    invoke-direct {v3}, Lorg/json/JSONObject;-><init>()V

    const-string v4, "User-Agent"

    const-string v5, "Mozilla/5.0 (iPhone; CPU iPhone OS 16_0 like Mac OS X) AppleWebKit/605.1.15 (KHTML, like Gecko) Version/16.0 Mobile/15E148 Safari/604.1"

    .line 37
    invoke-virtual {v3, v4, v5}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    move-result-object v3

    const-string v4, "Referer"

    const-string v5, "https://www.instagram.com/"

    invoke-virtual {v3, v4, v5}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    move-result-object v3

    invoke-virtual {p0, p2, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    move-result-object p0

    .line 38
    new-instance p2, Lorg/json/JSONObject;

    invoke-direct {p2}, Lorg/json/JSONObject;-><init>()V

    const-string v3, "title"

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v4, p4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p4

    invoke-virtual {p2, v3, p4}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    move-result-object p2

    const-string p4, "uploader"

    invoke-virtual {p2, p4, v0}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    move-result-object p2

    const-string p4, "thumb"

    invoke-virtual {p2, p4, v0}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    move-result-object p2

    const-string p4, "duration"

    invoke-virtual {p2, p4, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    move-result-object p2

    const-string p4, "formats"

    new-instance v0, Lorg/json/JSONArray;

    invoke-direct {v0}, Lorg/json/JSONArray;-><init>()V

    invoke-virtual {v0, p0}, Lorg/json/JSONArray;->put(Ljava/lang/Object;)Lorg/json/JSONArray;

    move-result-object p0

    invoke-virtual {p2, p4, p0}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    move-result-object p0

    const-string p2, "note"

    const-string p4, "Instagram gives one video quality for public posts."

    const-string v0, "\u0625\u0646\u0633\u062a\u062c\u0631\u0627\u0645 \u0628\u064a\u062f\u064a \u062c\u0648\u062f\u0629 \u0648\u0627\u062d\u062f\u0629 \u0644\u0644\u0628\u0648\u0633\u062a\u0627\u062a \u0627\u0644\u0639\u0627\u0645\u0629."

    invoke-static {p4, v0}, Lcom/jo0sef/flow/S;->l(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p4

    invoke-virtual {p0, p2, p4}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    move-result-object p0

    .line 39
    invoke-interface {p3, p0, p1}, Lcom/jo0sef/flow/Engine$Result;->on(Lorg/json/JSONObject;Ljava/lang/String;)V
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_1

    goto :goto_0

    :catch_1
    move-exception p0

    .line 40
    invoke-virtual {p0}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    invoke-interface {p3, p1, p0}, Lcom/jo0sef/flow/Engine$Result;->on(Lorg/json/JSONObject;Ljava/lang/String;)V

    :goto_0
    return-void
.end method

.method static synthetic lambda$fetch$1([Z[Ljava/lang/String;Ljava/lang/Runnable;[I[I[Ljava/lang/String;Landroid/webkit/WebView;[Ljava/lang/Runnable;Ljava/lang/String;)V
    .locals 2

    const/4 v0, 0x0

    .line 52
    aget-boolean p0, p0, v0

    if-eqz p0, :cond_0

    return-void

    :cond_0
    const-string p0, ""

    if-nez p8, :cond_1

    goto :goto_0

    :cond_1
    const-string v1, "\""

    .line 53
    invoke-virtual {p8, v1, p0}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object p0

    const-string p8, "\\u0026"

    const-string v1, "&"

    invoke-virtual {p0, p8, v1}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object p0

    const-string p8, "\\/"

    const-string v1, "/"

    invoke-virtual {p0, p8, v1}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object p0

    :goto_0
    const-string p8, "http"

    .line 54
    invoke-virtual {p0, p8}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result p8

    if-eqz p8, :cond_2

    aput-object p0, p1, v0

    invoke-interface {p2}, Ljava/lang/Runnable;->run()V

    return-void

    .line 55
    :cond_2
    aget p0, p3, v0

    add-int/lit8 p0, p0, 0x1

    aput p0, p3, v0

    .line 56
    rem-int/lit8 p0, p0, 0x8

    if-nez p0, :cond_3

    aget p0, p4, v0

    add-int/lit8 p0, p0, 0x1

    aput p0, p4, v0

    array-length p1, p5

    if-ge p0, p1, :cond_3

    aget-object p0, p5, p0

    invoke-virtual {p6, p0}, Landroid/webkit/WebView;->loadUrl(Ljava/lang/String;)V

    .line 57
    :cond_3
    aget p0, p3, v0

    array-length p1, p5

    mul-int/lit8 p1, p1, 0x8

    if-lt p0, p1, :cond_4

    invoke-interface {p2}, Ljava/lang/Runnable;->run()V

    return-void

    .line 58
    :cond_4
    sget-object p0, Lcom/jo0sef/flow/IgWeb;->main:Landroid/os/Handler;

    aget-object p1, p7, v0

    const-wide/16 p2, 0x3e8

    invoke-virtual {p0, p1, p2, p3}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    return-void
.end method

.method static synthetic lambda$fetch$2([ZLandroid/webkit/WebView;[Ljava/lang/String;Ljava/lang/Runnable;[I[I[Ljava/lang/String;[Ljava/lang/Runnable;)V
    .locals 10

    const/4 v0, 0x0

    .line 50
    aget-boolean v0, p0, v0

    if-eqz v0, :cond_0

    return-void

    .line 51
    :cond_0
    new-instance v0, Lcom/jo0sef/flow/IgWeb$$ExternalSyntheticLambda0;

    move-object v1, v0

    move-object v2, p0

    move-object v3, p2

    move-object v4, p3

    move-object v5, p4

    move-object v6, p5

    move-object/from16 v7, p6

    move-object v8, p1

    move-object/from16 v9, p7

    invoke-direct/range {v1 .. v9}, Lcom/jo0sef/flow/IgWeb$$ExternalSyntheticLambda0;-><init>([Z[Ljava/lang/String;Ljava/lang/Runnable;[I[I[Ljava/lang/String;Landroid/webkit/WebView;[Ljava/lang/Runnable;)V

    const-string v1, "(function(){var v=document.querySelector(\'video\');if(v&&(v.currentSrc||v.src)&&(v.currentSrc||v.src).indexOf(\'http\')==0)return v.currentSrc||v.src;var h=document.documentElement.innerHTML.replace(/\\\\+\\//g,\'/\').replace(/\\\\+\"/g,\'\"\').replace(/\\\\u0026/g,\'&\');var m=h.match(/\"video_url\"\\s*:\\s*\"(https:[^\"]+)\"/);if(m)return m[1];m=h.match(/property=\"og:video(?::secure_url)?\"\\s+content=\"([^\"]+)\"/);return m?m[1]:\'\';})()"

    move-object v2, p1

    invoke-virtual {p1, v1, v0}, Landroid/webkit/WebView;->evaluateJavascript(Ljava/lang/String;Landroid/webkit/ValueCallback;)V

    return-void
.end method
