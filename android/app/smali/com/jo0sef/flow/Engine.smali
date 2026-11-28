.class final Lcom/jo0sef/flow/Engine;
.super Ljava/lang/Object;
.source "Engine.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/jo0sef/flow/Engine$Bridge;,
        Lcom/jo0sef/flow/Engine$Result;,
        Lcom/jo0sef/flow/Engine$Done;,
        Lcom/jo0sef/flow/Engine$Cb;
    }
.end annotation


# static fields
.field static final BOOT:Ljava/lang/String; = "var __cbs={},__n=0;function http(o){return new Promise(function(res,rej){var id=++__n;__cbs[id]=[res,rej];Native.http(id,JSON.stringify(o));});}function __httpDone(id,json){var c=__cbs[id];delete __cbs[id];if(!c)return;var r=JSON.parse(json);if(r.error)c[1](new Error(r.error));else c[0](r);}\n"

.field static final NATIVE_LEVEL:I = 0x1

.field static final UA:Ljava/lang/String; = "Mozilla/5.0 (Linux; Android 13; Pixel 7) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/120.0.0.0 Mobile Safari/537.36"

.field static ctx:Landroid/content/Context;

.field static final io:Ljava/util/concurrent/ExecutorService;

.field static main:Landroid/os/Handler;

.field static final pending:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/Integer;",
            "Lcom/jo0sef/flow/Engine$Result;",
            ">;"
        }
    .end annotation
.end field

.field static final queued:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ljava/lang/Runnable;",
            ">;"
        }
    .end annotation
.end field

.field static ready:Z

.field static reqN:I

.field static script:Ljava/lang/String;

.field static version:I

.field static wv:Landroid/webkit/WebView;


# direct methods
.method static constructor <clinit>()V
    .locals 2

    .line 43
    new-instance v0, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    sput-object v0, Lcom/jo0sef/flow/Engine;->main:Landroid/os/Handler;

    const-string v0, ""

    .line 44
    sput-object v0, Lcom/jo0sef/flow/Engine;->script:Ljava/lang/String;

    .line 45
    invoke-static {}, Ljava/util/concurrent/Executors;->newCachedThreadPool()Ljava/util/concurrent/ExecutorService;

    move-result-object v0

    sput-object v0, Lcom/jo0sef/flow/Engine;->io:Ljava/util/concurrent/ExecutorService;

    .line 46
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    sput-object v0, Lcom/jo0sef/flow/Engine;->pending:Ljava/util/Map;

    .line 47
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    sput-object v0, Lcom/jo0sef/flow/Engine;->queued:Ljava/util/List;

    return-void
.end method

.method constructor <init>()V
    .locals 0

    .line 32
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static chooseScript()Ljava/lang/String;
    .locals 6

    .line 68
    invoke-static {}, Lcom/jo0sef/flow/Engine;->readAsset()Ljava/lang/String;

    move-result-object v0

    const-string v1, ""

    .line 69
    :try_start_0
    invoke-static {}, Lcom/jo0sef/flow/Engine;->userFile()Ljava/io/File;

    move-result-object v2

    invoke-virtual {v2}, Ljava/io/File;->exists()Z

    move-result v2

    if-eqz v2, :cond_0

    new-instance v2, Ljava/lang/String;

    new-instance v3, Ljava/io/FileInputStream;

    invoke-static {}, Lcom/jo0sef/flow/Engine;->userFile()Ljava/io/File;

    move-result-object v4

    invoke-direct {v3, v4}, Ljava/io/FileInputStream;-><init>(Ljava/io/File;)V

    invoke-static {v3}, Lcom/jo0sef/flow/Engine;->readAll(Ljava/io/InputStream;)[B

    move-result-object v3

    const-string v4, "UTF-8"

    invoke-direct {v2, v3, v4}, Ljava/lang/String;-><init>([BLjava/lang/String;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    :cond_0
    move-object v2, v1

    .line 70
    :goto_0
    invoke-virtual {v2}, Ljava/lang/String;->isEmpty()Z

    move-result v3

    if-nez v3, :cond_1

    invoke-static {v2}, Lcom/jo0sef/flow/Engine;->versionOf(Ljava/lang/String;)I

    move-result v3

    invoke-static {v0}, Lcom/jo0sef/flow/Engine;->versionOf(Ljava/lang/String;)I

    move-result v4

    if-le v3, v4, :cond_1

    invoke-static {v2}, Lcom/jo0sef/flow/Engine;->minNative(Ljava/lang/String;)I

    move-result v3

    const/4 v4, 0x1

    if-gt v3, v4, :cond_1

    invoke-static {v2}, Lcom/jo0sef/flow/Engine;->versionOf(Ljava/lang/String;)I

    move-result v3

    invoke-static {v3}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v3

    sget-object v4, Lcom/jo0sef/flow/S;->sp:Landroid/content/SharedPreferences;

    const-string v5, "engine_bad"

    invoke-interface {v4, v5, v1}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v3, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_1

    return-object v2

    :cond_1
    return-object v0
.end method

.method static copy(Ljava/io/File;Ljava/io/File;)V
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 115
    new-instance v0, Ljava/io/FileInputStream;

    invoke-direct {v0, p0}, Ljava/io/FileInputStream;-><init>(Ljava/io/File;)V

    new-instance p0, Ljava/io/FileOutputStream;

    invoke-direct {p0, p1}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;)V

    const/16 p1, 0x4000

    new-array p1, p1, [B

    .line 116
    :goto_0
    invoke-virtual {v0, p1}, Ljava/io/InputStream;->read([B)I

    move-result v1

    if-lez v1, :cond_0

    const/4 v2, 0x0

    invoke-virtual {p0, p1, v2, v1}, Ljava/io/OutputStream;->write([BII)V

    goto :goto_0

    :cond_0
    invoke-virtual {v0}, Ljava/io/InputStream;->close()V

    invoke-virtual {p0}, Ljava/io/OutputStream;->close()V

    return-void
.end method

.method static doHttp(ILjava/lang/String;)V
    .locals 12

    const-string v0, "headers"

    const-string v1, "GET"

    const-string v2, "url"

    .line 134
    :try_start_0
    new-instance v3, Lorg/json/JSONObject;

    invoke-direct {v3, p1}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    .line 135
    new-instance p1, Ljava/net/URL;

    invoke-virtual {v3, v2}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-direct {p1, v4}, Ljava/net/URL;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1}, Ljava/net/URL;->openConnection()Ljava/net/URLConnection;

    move-result-object p1

    check-cast p1, Ljava/net/HttpURLConnection;

    const/4 v4, 0x1

    .line 136
    invoke-virtual {p1, v4}, Ljava/net/HttpURLConnection;->setInstanceFollowRedirects(Z)V

    const-string v5, "method"

    .line 137
    invoke-virtual {v3, v5, v1}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {p1, v5}, Ljava/net/HttpURLConnection;->setRequestMethod(Ljava/lang/String;)V

    const-string v6, "timeout"

    const-wide/high16 v7, 0x4034000000000000L    # 20.0

    .line 138
    invoke-virtual {v3, v6, v7, v8}, Lorg/json/JSONObject;->optDouble(Ljava/lang/String;D)D

    move-result-wide v6

    const-wide v8, 0x408f400000000000L    # 1000.0

    mul-double/2addr v6, v8

    double-to-int v6, v6

    invoke-virtual {p1, v6}, Ljava/net/HttpURLConnection;->setConnectTimeout(I)V

    const/16 v7, 0x3a98

    invoke-static {v6, v7}, Ljava/lang/Math;->max(II)I

    move-result v6

    invoke-virtual {p1, v6}, Ljava/net/HttpURLConnection;->setReadTimeout(I)V

    .line 139
    invoke-virtual {v3, v0}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v6

    const/4 v7, 0x0

    if-eqz v6, :cond_1

    .line 140
    invoke-virtual {v6}, Lorg/json/JSONObject;->keys()Ljava/util/Iterator;

    move-result-object v8

    move v9, v7

    :cond_0
    :goto_0
    invoke-interface {v8}, Ljava/util/Iterator;->hasNext()Z

    move-result v10

    if-eqz v10, :cond_2

    invoke-interface {v8}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v10

    check-cast v10, Ljava/lang/String;

    invoke-virtual {v6, v10}, Lorg/json/JSONObject;->get(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v11

    invoke-static {v11}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v11

    invoke-virtual {p1, v10, v11}, Ljava/net/HttpURLConnection;->setRequestProperty(Ljava/lang/String;Ljava/lang/String;)V

    const-string v11, "user-agent"

    invoke-virtual {v10, v11}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v10

    if-eqz v10, :cond_0

    move v9, v4

    goto :goto_0

    :cond_1
    move v9, v7

    :cond_2
    if-nez v9, :cond_3

    const-string v6, "User-Agent"

    const-string v8, "Mozilla/5.0 (Linux; Android 13; Pixel 7) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/120.0.0.0 Mobile Safari/537.36"

    .line 141
    invoke-virtual {p1, v6, v8}, Ljava/net/HttpURLConnection;->setRequestProperty(Ljava/lang/String;Ljava/lang/String;)V

    :cond_3
    const-string v6, "body"

    const/4 v8, 0x0

    .line 142
    invoke-virtual {v3, v6, v8}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    const-string v6, "UTF-8"

    if-eqz v3, :cond_4

    :try_start_1
    const-string v8, "null"

    .line 143
    invoke-virtual {v3, v8}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v8

    if-nez v8, :cond_4

    invoke-virtual {v5, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_4

    invoke-virtual {p1, v4}, Ljava/net/HttpURLConnection;->setDoOutput(Z)V

    invoke-virtual {p1}, Ljava/net/HttpURLConnection;->getOutputStream()Ljava/io/OutputStream;

    move-result-object v1

    invoke-virtual {v3, v6}, Ljava/lang/String;->getBytes(Ljava/lang/String;)[B

    move-result-object v3

    invoke-virtual {v1, v3}, Ljava/io/OutputStream;->write([B)V

    invoke-virtual {v1}, Ljava/io/OutputStream;->close()V

    .line 144
    :cond_4
    invoke-virtual {p1}, Ljava/net/HttpURLConnection;->getResponseCode()I

    move-result v1

    const/16 v3, 0x190

    if-lt v1, v3, :cond_5

    .line 145
    invoke-virtual {p1}, Ljava/net/HttpURLConnection;->getErrorStream()Ljava/io/InputStream;

    move-result-object v3

    goto :goto_1

    :cond_5
    invoke-virtual {p1}, Ljava/net/HttpURLConnection;->getInputStream()Ljava/io/InputStream;

    move-result-object v3

    :goto_1
    if-nez v3, :cond_6

    new-array v3, v7, [B

    goto :goto_2

    :cond_6
    const/high16 v4, 0xc00000

    .line 146
    invoke-static {v3, v4}, Lcom/jo0sef/flow/Engine;->readCapped(Ljava/io/InputStream;I)[B

    move-result-object v3

    .line 147
    :goto_2
    new-instance v4, Lorg/json/JSONObject;

    invoke-direct {v4}, Lorg/json/JSONObject;-><init>()V

    const-string v5, "status"

    invoke-virtual {v4, v5, v1}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    const-string v1, "text"

    new-instance v5, Ljava/lang/String;

    invoke-direct {v5, v3, v6}, Ljava/lang/String;-><init>([BLjava/lang/String;)V

    invoke-virtual {v4, v1, v5}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    invoke-virtual {p1}, Ljava/net/HttpURLConnection;->getURL()Ljava/net/URL;

    move-result-object v1

    invoke-virtual {v1}, Ljava/net/URL;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v4, v2, v1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 148
    new-instance v1, Lorg/json/JSONObject;

    invoke-direct {v1}, Lorg/json/JSONObject;-><init>()V

    .line 149
    invoke-virtual {p1}, Ljava/net/HttpURLConnection;->getHeaderFields()Ljava/util/Map;

    move-result-object p1

    invoke-interface {p1}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object p1

    invoke-interface {p1}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_3
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_8

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/util/Map$Entry;

    .line 150
    invoke-interface {v2}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v3

    if-nez v3, :cond_7

    goto :goto_3

    :cond_7
    const-string v3, ", "

    invoke-interface {v2}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/lang/Iterable;

    invoke-static {v3, v5}, Lcom/jo0sef/flow/Covers$$ExternalSyntheticBackport0;->m(Ljava/lang/CharSequence;Ljava/lang/Iterable;)Ljava/lang/String;

    move-result-object v3

    invoke-interface {v2}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/lang/String;

    invoke-virtual {v1, v5, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    invoke-interface {v2}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/String;

    sget-object v5, Ljava/util/Locale;->US:Ljava/util/Locale;

    invoke-virtual {v2, v5}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    goto :goto_3

    .line 152
    :cond_8
    invoke-virtual {v4, v0, v1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    invoke-virtual {v4}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    move-result-object p1
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_0

    goto :goto_5

    :catch_0
    move-exception p1

    .line 154
    :try_start_2
    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0}, Lorg/json/JSONObject;-><init>()V

    const-string v1, "error"

    invoke-virtual {p1}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object v2

    if-nez v2, :cond_9

    invoke-virtual {p1}, Ljava/lang/Exception;->toString()Ljava/lang/String;

    move-result-object p1

    goto :goto_4

    :cond_9
    invoke-virtual {p1}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object p1

    :goto_4
    invoke-static {p1}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, v1, p1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    move-result-object p1

    invoke-virtual {p1}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    move-result-object p1
    :try_end_2
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_1

    goto :goto_5

    :catch_1
    const-string p1, "{\"error\":\"network\"}"

    .line 157
    :goto_5
    sget-object v0, Lcom/jo0sef/flow/Engine;->main:Landroid/os/Handler;

    new-instance v1, Lcom/jo0sef/flow/Engine$$ExternalSyntheticLambda0;

    invoke-direct {v1, p0, p1}, Lcom/jo0sef/flow/Engine$$ExternalSyntheticLambda0;-><init>(ILjava/lang/String;)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void
.end method

.method static extract(Ljava/lang/String;Lcom/jo0sef/flow/Engine$Result;)V
    .locals 1

    .line 121
    new-instance v0, Lcom/jo0sef/flow/Engine$$ExternalSyntheticLambda6;

    invoke-direct {v0, p1, p0}, Lcom/jo0sef/flow/Engine$$ExternalSyntheticLambda6;-><init>(Lcom/jo0sef/flow/Engine$Result;Ljava/lang/String;)V

    .line 127
    sget-boolean p0, Lcom/jo0sef/flow/Engine;->ready:Z

    if-eqz p0, :cond_0

    invoke-interface {v0}, Ljava/lang/Runnable;->run()V

    goto :goto_0

    :cond_0
    sget-object p0, Lcom/jo0sef/flow/Engine;->queued:Ljava/util/List;

    invoke-interface {p0, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :goto_0
    return-void
.end method

.method static finish(ILjava/lang/String;Ljava/lang/String;)V
    .locals 1

    .line 96
    sget-object v0, Lcom/jo0sef/flow/Engine;->pending:Ljava/util/Map;

    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p0

    invoke-interface {v0, p0}, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/jo0sef/flow/Engine$Result;

    if-nez p0, :cond_0

    return-void

    :cond_0
    const/4 v0, 0x0

    if-eqz p2, :cond_2

    const-string p1, "(?s).*(ReferenceError|SyntaxError|TypeError|is not defined|is not a function|Cannot read).*"

    .line 98
    invoke-virtual {p2, p1}, Ljava/lang/String;->matches(Ljava/lang/String;)Z

    move-result p1

    if-eqz p1, :cond_1

    invoke-static {}, Lcom/jo0sef/flow/Engine;->maybeRollback()V

    .line 99
    :cond_1
    invoke-interface {p0, v0, p2}, Lcom/jo0sef/flow/Engine$Result;->on(Lorg/json/JSONObject;Ljava/lang/String;)V

    return-void

    :cond_2
    if-eqz p1, :cond_4

    :try_start_0
    const-string p2, "null"

    .line 102
    invoke-virtual {p1, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p2

    if-nez p2, :cond_4

    const-string p2, "undefined"

    invoke-virtual {p1, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p2

    if-eqz p2, :cond_3

    goto :goto_0

    .line 103
    :cond_3
    new-instance p2, Lorg/json/JSONObject;

    invoke-direct {p2, p1}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    invoke-interface {p0, p2, v0}, Lcom/jo0sef/flow/Engine$Result;->on(Lorg/json/JSONObject;Ljava/lang/String;)V

    goto :goto_1

    .line 102
    :cond_4
    :goto_0
    invoke-interface {p0, v0, v0}, Lcom/jo0sef/flow/Engine$Result;->on(Lorg/json/JSONObject;Ljava/lang/String;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return-void

    :catch_0
    const-string p1, "Bad extractor result"

    .line 104
    invoke-interface {p0, v0, p1}, Lcom/jo0sef/flow/Engine$Result;->on(Lorg/json/JSONObject;Ljava/lang/String;)V

    :goto_1
    return-void
.end method

.method static init(Landroid/content/Context;)V
    .locals 1

    .line 50
    invoke-virtual {p0}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object p0

    sput-object p0, Lcom/jo0sef/flow/Engine;->ctx:Landroid/content/Context;

    .line 51
    :try_start_0
    new-instance p0, Ljava/net/CookieManager;

    invoke-direct {p0}, Ljava/net/CookieManager;-><init>()V

    invoke-static {p0}, Ljava/net/CookieHandler;->setDefault(Ljava/net/CookieHandler;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 52
    :catch_0
    sget-object p0, Lcom/jo0sef/flow/Engine;->main:Landroid/os/Handler;

    new-instance v0, Lcom/jo0sef/flow/Engine$$ExternalSyntheticLambda2;

    invoke-direct {v0}, Lcom/jo0sef/flow/Engine$$ExternalSyntheticLambda2;-><init>()V

    invoke-virtual {p0, v0}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void
.end method

.method static synthetic lambda$doHttp$2(ILjava/lang/String;)V
    .locals 3

    .line 157
    sget-object v0, Lcom/jo0sef/flow/Engine;->wv:Landroid/webkit/WebView;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "__httpDone("

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p0, ","

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {p1}, Lorg/json/JSONObject;->quote(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p0, ");"

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const/4 p1, 0x0

    invoke-virtual {v0, p0, p1}, Landroid/webkit/WebView;->evaluateJavascript(Ljava/lang/String;Landroid/webkit/ValueCallback;)V

    return-void
.end method

.method static synthetic lambda$extract$0(I)V
    .locals 2

    .line 125
    sget-object v0, Lcom/jo0sef/flow/Engine;->pending:Ljava/util/Map;

    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p0

    invoke-interface {v0, p0}, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/jo0sef/flow/Engine$Result;

    if-eqz p0, :cond_0

    const-string v0, "The site took too long to answer."

    const-string v1, "\u0627\u0644\u0645\u0648\u0642\u0639 \u0627\u062a\u0623\u062e\u0631 \u0641\u064a \u0627\u0644\u0631\u062f."

    invoke-static {v0, v1}, Lcom/jo0sef/flow/S;->l(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const/4 v1, 0x0

    invoke-interface {p0, v1, v0}, Lcom/jo0sef/flow/Engine$Result;->on(Lorg/json/JSONObject;Ljava/lang/String;)V

    :cond_0
    return-void
.end method

.method static synthetic lambda$extract$1(Lcom/jo0sef/flow/Engine$Result;Ljava/lang/String;)V
    .locals 3

    .line 122
    sget v0, Lcom/jo0sef/flow/Engine;->reqN:I

    add-int/lit8 v0, v0, 0x1

    sput v0, Lcom/jo0sef/flow/Engine;->reqN:I

    sget-object v1, Lcom/jo0sef/flow/Engine;->pending:Ljava/util/Map;

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-interface {v1, v2, p0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 123
    new-instance p0, Ljava/lang/StringBuilder;

    const-string v1, "flowExtract("

    invoke-direct {p0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-static {p1}, Lorg/json/JSONObject;->quote(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, ").then(function(r){Native.done("

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p1, ",JSON.stringify(r===undefined?null:r));}).catch(function(e){Native.fail("

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p1, ",String((e&&e.message)||e));});"

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    .line 124
    sget-object p1, Lcom/jo0sef/flow/Engine;->wv:Landroid/webkit/WebView;

    const/4 v1, 0x0

    invoke-virtual {p1, p0, v1}, Landroid/webkit/WebView;->evaluateJavascript(Ljava/lang/String;Landroid/webkit/ValueCallback;)V

    .line 125
    sget-object p0, Lcom/jo0sef/flow/Engine;->main:Landroid/os/Handler;

    new-instance p1, Lcom/jo0sef/flow/Engine$$ExternalSyntheticLambda5;

    invoke-direct {p1, v0}, Lcom/jo0sef/flow/Engine$$ExternalSyntheticLambda5;-><init>(I)V

    const-wide/32 v0, 0x15f90

    invoke-virtual {p0, p1, v0, v1}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    return-void
.end method

.method static synthetic lambda$updateIfDue$3(Ljava/lang/String;Z)V
    .locals 0

    return-void
.end method

.method static synthetic lambda$updateInner$4(Lcom/jo0sef/flow/Engine$Done;Ljava/lang/String;ILjava/lang/Boolean;)V
    .locals 3

    .line 201
    invoke-virtual {p3}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p3

    const/4 v0, 0x0

    if-nez p3, :cond_0

    const-string p1, "The new extractors failed their self-test, kept the old ones."

    const-string p2, "\u0623\u062f\u0648\u0627\u062a \u0627\u0644\u0627\u0633\u062a\u062e\u0631\u0627\u062c \u0627\u0644\u062c\u062f\u064a\u062f\u0629 \u0641\u0634\u0644\u062a \u0641\u064a \u0627\u0644\u0627\u062e\u062a\u0628\u0627\u0631\u060c \u0641\u0636\u0644\u062a \u0639\u0644\u0649 \u0627\u0644\u0642\u062f\u064a\u0645\u0629."

    invoke-static {p1, p2}, Lcom/jo0sef/flow/S;->l(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-interface {p0, p1, v0}, Lcom/jo0sef/flow/Engine$Done;->on(Ljava/lang/String;Z)V

    return-void

    .line 203
    :cond_0
    :try_start_0
    invoke-static {}, Lcom/jo0sef/flow/Engine;->userFile()Ljava/io/File;

    move-result-object p3

    invoke-virtual {p3}, Ljava/io/File;->exists()Z

    move-result p3

    if-eqz p3, :cond_1

    invoke-static {}, Lcom/jo0sef/flow/Engine;->userFile()Ljava/io/File;

    move-result-object p3

    invoke-static {}, Lcom/jo0sef/flow/Engine;->prevFile()Ljava/io/File;

    move-result-object v1

    invoke-static {p3, v1}, Lcom/jo0sef/flow/Engine;->copy(Ljava/io/File;Ljava/io/File;)V

    .line 204
    :cond_1
    new-instance p3, Ljava/io/FileOutputStream;

    invoke-static {}, Lcom/jo0sef/flow/Engine;->userFile()Ljava/io/File;

    move-result-object v1

    invoke-direct {p3, v1}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;)V

    const-string v1, "UTF-8"

    invoke-virtual {p1, v1}, Ljava/lang/String;->getBytes(Ljava/lang/String;)[B

    move-result-object p1

    invoke-virtual {p3, p1}, Ljava/io/FileOutputStream;->write([B)V

    invoke-virtual {p3}, Ljava/io/FileOutputStream;->close()V

    .line 205
    sget-object p1, Lcom/jo0sef/flow/S;->sp:Landroid/content/SharedPreferences;

    invoke-interface {p1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    const-string p3, "engine_fresh"

    const/4 v1, 0x1

    invoke-interface {p1, p3, v1}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    invoke-interface {p1}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 206
    invoke-static {}, Lcom/jo0sef/flow/Engine;->load()V

    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-string p3, "Updated to version "

    const-string v2, "\u0627\u062a\u062d\u062f\u0651\u062b \u0644\u0644\u0625\u0635\u062f\u0627\u0631 "

    invoke-static {p3, v2}, Lcom/jo0sef/flow/S;->l(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p3

    invoke-virtual {p1, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p2, "."

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-interface {p0, p1, v1}, Lcom/jo0sef/flow/Engine$Done;->on(Ljava/lang/String;Z)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    const-string p1, "Could not save the update."

    const-string p2, "\u0645\u0639\u0631\u0641\u062a\u0634 \u0623\u062d\u0641\u0638 \u0627\u0644\u062a\u062d\u062f\u064a\u062b."

    .line 207
    invoke-static {p1, p2}, Lcom/jo0sef/flow/S;->l(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-interface {p0, p1, v0}, Lcom/jo0sef/flow/Engine$Done;->on(Ljava/lang/String;Z)V

    :goto_0
    return-void
.end method

.method static synthetic lambda$updateInner$5(Ljava/lang/String;Lcom/jo0sef/flow/Engine$Done;)V
    .locals 6

    .line 194
    sget-object v0, Lcom/jo0sef/flow/S;->sp:Landroid/content/SharedPreferences;

    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    const-string v1, "engine_checked"

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v2

    invoke-interface {v0, v1, v2, v3}, Landroid/content/SharedPreferences$Editor;->putLong(Ljava/lang/String;J)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->apply()V

    const/4 v0, 0x0

    if-nez p0, :cond_0

    const-string p0, "Could not reach the update server."

    const-string v1, "\u0645\u0639\u0631\u0641\u062a\u0634 \u0623\u0648\u0635\u0644 \u0644\u0633\u064a\u0631\u0641\u0631 \u0627\u0644\u062a\u062d\u062f\u064a\u062b."

    .line 195
    invoke-static {p0, v1}, Lcom/jo0sef/flow/S;->l(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    invoke-interface {p1, p0, v0}, Lcom/jo0sef/flow/Engine$Done;->on(Ljava/lang/String;Z)V

    return-void

    .line 196
    :cond_0
    invoke-static {p0}, Lcom/jo0sef/flow/Engine;->versionOf(Ljava/lang/String;)I

    move-result v1

    .line 197
    sget v2, Lcom/jo0sef/flow/Engine;->version:I

    const/4 v3, 0x1

    if-gt v1, v2, :cond_1

    const-string p0, "Extractors are up to date."

    const-string v0, "\u0623\u062f\u0648\u0627\u062a \u0627\u0644\u0627\u0633\u062a\u062e\u0631\u0627\u062c \u0645\u062d\u062f\u0651\u062b\u0629."

    invoke-static {p0, v0}, Lcom/jo0sef/flow/S;->l(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    invoke-interface {p1, p0, v3}, Lcom/jo0sef/flow/Engine$Done;->on(Ljava/lang/String;Z)V

    return-void

    .line 198
    :cond_1
    invoke-static {p0}, Lcom/jo0sef/flow/Engine;->minNative(Ljava/lang/String;)I

    move-result v2

    if-le v2, v3, :cond_2

    const-string p0, "This update needs a newer app."

    const-string v1, "\u0627\u0644\u062a\u062d\u062f\u064a\u062b \u062f\u0647 \u0645\u062d\u062a\u0627\u062c \u0646\u0633\u062e\u0629 \u062a\u0637\u0628\u064a\u0642 \u0623\u062d\u062f\u062b."

    invoke-static {p0, v1}, Lcom/jo0sef/flow/S;->l(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    invoke-interface {p1, p0, v0}, Lcom/jo0sef/flow/Engine$Done;->on(Ljava/lang/String;Z)V

    return-void

    .line 199
    :cond_2
    invoke-static {v1}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v2

    sget-object v3, Lcom/jo0sef/flow/S;->sp:Landroid/content/SharedPreferences;

    const-string v4, "engine_bad"

    const-string v5, ""

    invoke-interface {v3, v4, v5}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_3

    const-string p0, "That version failed before, skipped."

    const-string v1, "\u0627\u0644\u0646\u0633\u062e\u0629 \u062f\u064a \u0641\u0634\u0644\u062a \u0642\u0628\u0644 \u0643\u062f\u0647\u060c \u0627\u062a\u062c\u0627\u0647\u0644\u062a."

    invoke-static {p0, v1}, Lcom/jo0sef/flow/S;->l(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    invoke-interface {p1, p0, v0}, Lcom/jo0sef/flow/Engine$Done;->on(Ljava/lang/String;Z)V

    return-void

    .line 200
    :cond_3
    new-instance v0, Lcom/jo0sef/flow/Engine$$ExternalSyntheticLambda3;

    invoke-direct {v0, p1, p0, v1}, Lcom/jo0sef/flow/Engine$$ExternalSyntheticLambda3;-><init>(Lcom/jo0sef/flow/Engine$Done;Ljava/lang/String;I)V

    invoke-static {p0, v0}, Lcom/jo0sef/flow/Engine;->validate(Ljava/lang/String;Landroid/webkit/ValueCallback;)V

    return-void
.end method

.method static synthetic lambda$updateInner$6(Lcom/jo0sef/flow/Engine$Done;)V
    .locals 4

    .line 180
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 181
    sget-object v1, Lcom/jo0sef/flow/S;->sp:Landroid/content/SharedPreferences;

    const-string v2, "engine_url"

    const-string v3, ""

    invoke-interface {v1, v2, v3}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/String;->isEmpty()Z

    move-result v2

    if-nez v2, :cond_0

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :cond_0
    const-string v1, "https://raw.githubusercontent.com/Jo0sef/Flow/main/extractors.js"

    .line 182
    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    const-string v1, "https://cdn.jsdelivr.net/gh/Jo0sef/Flow@main/extractors.js"

    .line 183
    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    const-string v1, "https://jo0sef.github.io/Flow/extractors.js"

    .line 184
    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 186
    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :catch_0
    :cond_1
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_2

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    .line 188
    :try_start_0
    new-instance v2, Ljava/net/URL;

    invoke-direct {v2, v1}, Ljava/net/URL;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2}, Ljava/net/URL;->openConnection()Ljava/net/URLConnection;

    move-result-object v1

    check-cast v1, Ljava/net/HttpURLConnection;

    const/16 v2, 0x1f40

    invoke-virtual {v1, v2}, Ljava/net/HttpURLConnection;->setConnectTimeout(I)V

    const/16 v2, 0x2ee0

    invoke-virtual {v1, v2}, Ljava/net/HttpURLConnection;->setReadTimeout(I)V

    const-string v2, "User-Agent"

    const-string v3, "Mozilla/5.0 (Linux; Android 13; Pixel 7) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/120.0.0.0 Mobile Safari/537.36"

    invoke-virtual {v1, v2, v3}, Ljava/net/HttpURLConnection;->setRequestProperty(Ljava/lang/String;Ljava/lang/String;)V

    const/4 v2, 0x0

    invoke-virtual {v1, v2}, Ljava/net/HttpURLConnection;->setUseCaches(Z)V

    .line 189
    invoke-virtual {v1}, Ljava/net/HttpURLConnection;->getResponseCode()I

    move-result v2

    const/16 v3, 0xc8

    if-ne v2, v3, :cond_1

    new-instance v2, Ljava/lang/String;

    invoke-virtual {v1}, Ljava/net/HttpURLConnection;->getInputStream()Ljava/io/InputStream;

    move-result-object v1

    const/high16 v3, 0x200000

    invoke-static {v1, v3}, Lcom/jo0sef/flow/Engine;->readCapped(Ljava/io/InputStream;I)[B

    move-result-object v1

    const-string v3, "UTF-8"

    invoke-direct {v2, v1, v3}, Ljava/lang/String;-><init>([BLjava/lang/String;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :cond_2
    const/4 v2, 0x0

    .line 193
    :goto_0
    sget-object v0, Lcom/jo0sef/flow/Engine;->main:Landroid/os/Handler;

    new-instance v1, Lcom/jo0sef/flow/Engine$$ExternalSyntheticLambda1;

    invoke-direct {v1, v2, p0}, Lcom/jo0sef/flow/Engine$$ExternalSyntheticLambda1;-><init>(Ljava/lang/String;Lcom/jo0sef/flow/Engine$Done;)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void
.end method

.method static load()V
    .locals 8

    const/4 v0, 0x0

    .line 75
    sput-boolean v0, Lcom/jo0sef/flow/Engine;->ready:Z

    invoke-static {}, Lcom/jo0sef/flow/Engine;->chooseScript()Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/jo0sef/flow/Engine;->script:Ljava/lang/String;

    invoke-static {v0}, Lcom/jo0sef/flow/Engine;->versionOf(Ljava/lang/String;)I

    move-result v0

    sput v0, Lcom/jo0sef/flow/Engine;->version:I

    .line 76
    sget-object v0, Lcom/jo0sef/flow/Engine;->wv:Landroid/webkit/WebView;

    if-nez v0, :cond_0

    .line 77
    new-instance v0, Landroid/webkit/WebView;

    sget-object v1, Lcom/jo0sef/flow/Engine;->ctx:Landroid/content/Context;

    invoke-direct {v0, v1}, Landroid/webkit/WebView;-><init>(Landroid/content/Context;)V

    sput-object v0, Lcom/jo0sef/flow/Engine;->wv:Landroid/webkit/WebView;

    .line 78
    invoke-virtual {v0}, Landroid/webkit/WebView;->getSettings()Landroid/webkit/WebSettings;

    move-result-object v0

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Landroid/webkit/WebSettings;->setJavaScriptEnabled(Z)V

    .line 79
    sget-object v0, Lcom/jo0sef/flow/Engine;->wv:Landroid/webkit/WebView;

    new-instance v1, Lcom/jo0sef/flow/Engine$Bridge;

    invoke-direct {v1}, Lcom/jo0sef/flow/Engine$Bridge;-><init>()V

    const-string v2, "Native"

    invoke-virtual {v0, v1, v2}, Landroid/webkit/WebView;->addJavascriptInterface(Ljava/lang/Object;Ljava/lang/String;)V

    .line 80
    sget-object v0, Lcom/jo0sef/flow/Engine;->wv:Landroid/webkit/WebView;

    new-instance v1, Lcom/jo0sef/flow/Engine$1;

    invoke-direct {v1}, Lcom/jo0sef/flow/Engine$1;-><init>()V

    invoke-virtual {v0, v1}, Landroid/webkit/WebView;->setWebViewClient(Landroid/webkit/WebViewClient;)V

    .line 86
    :cond_0
    sget-object v2, Lcom/jo0sef/flow/Engine;->wv:Landroid/webkit/WebView;

    const-string v3, "https://flow.local/"

    const-string v4, "<html><body></body></html>"

    const-string v5, "text/html"

    const-string v6, "UTF-8"

    const/4 v7, 0x0

    invoke-virtual/range {v2 .. v7}, Landroid/webkit/WebView;->loadDataWithBaseURL(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method static maybeRollback()V
    .locals 5

    .line 108
    sget-object v0, Lcom/jo0sef/flow/Engine;->script:Ljava/lang/String;

    invoke-static {}, Lcom/jo0sef/flow/Engine;->readAsset()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    return-void

    .line 109
    :cond_0
    sget-object v0, Lcom/jo0sef/flow/S;->sp:Landroid/content/SharedPreferences;

    const-string v1, "engine_fresh"

    const/4 v2, 0x0

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v0

    if-nez v0, :cond_1

    return-void

    .line 110
    :cond_1
    sget-object v0, Lcom/jo0sef/flow/S;->sp:Landroid/content/SharedPreferences;

    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    sget v3, Lcom/jo0sef/flow/Engine;->version:I

    invoke-static {v3}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v3

    const-string v4, "engine_bad"

    invoke-interface {v0, v4, v3}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 111
    :try_start_0
    invoke-static {}, Lcom/jo0sef/flow/Engine;->prevFile()Ljava/io/File;

    move-result-object v0

    invoke-virtual {v0}, Ljava/io/File;->exists()Z

    move-result v0

    if-eqz v0, :cond_2

    invoke-static {}, Lcom/jo0sef/flow/Engine;->prevFile()Ljava/io/File;

    move-result-object v0

    invoke-static {}, Lcom/jo0sef/flow/Engine;->userFile()Ljava/io/File;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/jo0sef/flow/Engine;->copy(Ljava/io/File;Ljava/io/File;)V

    goto :goto_0

    :cond_2
    invoke-static {}, Lcom/jo0sef/flow/Engine;->userFile()Ljava/io/File;

    move-result-object v0

    invoke-virtual {v0}, Ljava/io/File;->delete()Z
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 112
    :catch_0
    :goto_0
    sget-object v0, Lcom/jo0sef/flow/Engine;->main:Landroid/os/Handler;

    new-instance v1, Lcom/jo0sef/flow/Engine$$ExternalSyntheticLambda2;

    invoke-direct {v1}, Lcom/jo0sef/flow/Engine$$ExternalSyntheticLambda2;-><init>()V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void
.end method

.method static minNative(Ljava/lang/String;)I
    .locals 1

    const-string v0, "FLOW_MIN_NATIVE\\s*=\\s*(\\d+)"

    .line 65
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

    invoke-static {p0}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result p0

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    return p0
.end method

.method static prevFile()Ljava/io/File;
    .locals 3

    .line 55
    new-instance v0, Ljava/io/File;

    invoke-static {}, Lcom/jo0sef/flow/S;->supportDir()Ljava/io/File;

    move-result-object v1

    const-string v2, "extractors.prev.js"

    invoke-direct {v0, v1, v2}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    return-object v0
.end method

.method static readAll(Ljava/io/InputStream;)[B
    .locals 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 61
    new-instance v0, Ljava/io/ByteArrayOutputStream;

    invoke-direct {v0}, Ljava/io/ByteArrayOutputStream;-><init>()V

    const/16 v1, 0x4000

    new-array v1, v1, [B

    .line 62
    :goto_0
    invoke-virtual {p0, v1}, Ljava/io/InputStream;->read([B)I

    move-result v2

    if-lez v2, :cond_0

    const/4 v3, 0x0

    invoke-virtual {v0, v1, v3, v2}, Ljava/io/ByteArrayOutputStream;->write([BII)V

    goto :goto_0

    :cond_0
    invoke-virtual {v0}, Ljava/io/ByteArrayOutputStream;->toByteArray()[B

    move-result-object p0

    return-object p0
.end method

.method static readAsset()Ljava/lang/String;
    .locals 4

    .line 58
    :try_start_0
    sget-object v0, Lcom/jo0sef/flow/Engine;->ctx:Landroid/content/Context;

    invoke-virtual {v0}, Landroid/content/Context;->getAssets()Landroid/content/res/AssetManager;

    move-result-object v0

    const-string v1, "extractors.js"

    invoke-virtual {v0, v1}, Landroid/content/res/AssetManager;->open(Ljava/lang/String;)Ljava/io/InputStream;

    move-result-object v0

    new-instance v1, Ljava/lang/String;

    invoke-static {v0}, Lcom/jo0sef/flow/Engine;->readAll(Ljava/io/InputStream;)[B

    move-result-object v2

    const-string v3, "UTF-8"

    invoke-direct {v1, v2, v3}, Ljava/lang/String;-><init>([BLjava/lang/String;)V

    invoke-virtual {v0}, Ljava/io/InputStream;->close()V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return-object v1

    :catch_0
    const-string v0, ""

    return-object v0
.end method

.method static readCapped(Ljava/io/InputStream;I)[B
    .locals 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 160
    new-instance v0, Ljava/io/ByteArrayOutputStream;

    invoke-direct {v0}, Ljava/io/ByteArrayOutputStream;-><init>()V

    const/16 v1, 0x4000

    new-array v1, v1, [B

    .line 161
    :cond_0
    invoke-virtual {p0, v1}, Ljava/io/InputStream;->read([B)I

    move-result v2

    if-lez v2, :cond_1

    const/4 v3, 0x0

    invoke-virtual {v0, v1, v3, v2}, Ljava/io/ByteArrayOutputStream;->write([BII)V

    invoke-virtual {v0}, Ljava/io/ByteArrayOutputStream;->size()I

    move-result v2

    if-le v2, p1, :cond_0

    .line 162
    :cond_1
    invoke-virtual {p0}, Ljava/io/InputStream;->close()V

    invoke-virtual {v0}, Ljava/io/ByteArrayOutputStream;->toByteArray()[B

    move-result-object p0

    return-object p0
.end method

.method static status()Ljava/lang/String;
    .locals 5

    .line 167
    sget-object v0, Lcom/jo0sef/flow/S;->sp:Landroid/content/SharedPreferences;

    const-string v1, "engine_checked"

    const-wide/16 v2, 0x0

    invoke-interface {v0, v1, v2, v3}, Landroid/content/SharedPreferences;->getLong(Ljava/lang/String;J)J

    move-result-wide v0

    cmp-long v2, v0, v2

    if-nez v2, :cond_0

    const-string v0, "never checked"

    const-string v1, "\u0639\u0645\u0631\u0647 \u0645\u0627 \u0627\u062a\u0641\u062d\u0635"

    .line 168
    invoke-static {v0, v1}, Lcom/jo0sef/flow/S;->l(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    goto :goto_0

    :cond_0
    new-instance v2, Ljava/text/SimpleDateFormat;

    const-string v3, "MMM d, HH:mm"

    sget-object v4, Ljava/util/Locale;->US:Ljava/util/Locale;

    invoke-direct {v2, v3, v4}, Ljava/text/SimpleDateFormat;-><init>(Ljava/lang/String;Ljava/util/Locale;)V

    new-instance v3, Ljava/util/Date;

    invoke-direct {v3, v0, v1}, Ljava/util/Date;-><init>(J)V

    invoke-virtual {v2, v3}, Ljava/text/SimpleDateFormat;->format(Ljava/util/Date;)Ljava/lang/String;

    move-result-object v0

    .line 169
    :goto_0
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Version "

    const-string v3, "\u0627\u0644\u0625\u0635\u062f\u0627\u0631 "

    invoke-static {v2, v3}, Lcom/jo0sef/flow/S;->l(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    sget v2, Lcom/jo0sef/flow/Engine;->version:I

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, "  \u00b7  "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method static update(Lcom/jo0sef/flow/Engine$Done;)V
    .locals 0

    .line 177
    invoke-static {p0}, Lcom/jo0sef/flow/Engine;->updateInner(Lcom/jo0sef/flow/Engine$Done;)V

    return-void
.end method

.method static updateIfDue()V
    .locals 6

    .line 172
    sget-object v0, Lcom/jo0sef/flow/S;->sp:Landroid/content/SharedPreferences;

    const-string v1, "autoengine"

    const/4 v2, 0x1

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v0

    if-nez v0, :cond_0

    return-void

    .line 173
    :cond_0
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    sget-object v2, Lcom/jo0sef/flow/S;->sp:Landroid/content/SharedPreferences;

    const-string v3, "engine_checked"

    const-wide/16 v4, 0x0

    invoke-interface {v2, v3, v4, v5}, Landroid/content/SharedPreferences;->getLong(Ljava/lang/String;J)J

    move-result-wide v2

    sub-long/2addr v0, v2

    const-wide/32 v2, 0x36ee80

    cmp-long v0, v0, v2

    if-gez v0, :cond_1

    return-void

    .line 174
    :cond_1
    new-instance v0, Lcom/jo0sef/flow/Engine$$ExternalSyntheticLambda4;

    invoke-direct {v0}, Lcom/jo0sef/flow/Engine$$ExternalSyntheticLambda4;-><init>()V

    invoke-static {v0}, Lcom/jo0sef/flow/Engine;->update(Lcom/jo0sef/flow/Engine$Done;)V

    return-void
.end method

.method static updateInner(Lcom/jo0sef/flow/Engine$Done;)V
    .locals 2

    .line 179
    sget-object v0, Lcom/jo0sef/flow/Engine;->io:Ljava/util/concurrent/ExecutorService;

    new-instance v1, Lcom/jo0sef/flow/Engine$$ExternalSyntheticLambda7;

    invoke-direct {v1, p0}, Lcom/jo0sef/flow/Engine$$ExternalSyntheticLambda7;-><init>(Lcom/jo0sef/flow/Engine$Done;)V

    invoke-interface {v0, v1}, Ljava/util/concurrent/ExecutorService;->execute(Ljava/lang/Runnable;)V

    return-void
.end method

.method static userFile()Ljava/io/File;
    .locals 3

    .line 54
    new-instance v0, Ljava/io/File;

    invoke-static {}, Lcom/jo0sef/flow/S;->supportDir()Ljava/io/File;

    move-result-object v1

    const-string v2, "extractors.js"

    invoke-direct {v0, v1, v2}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    return-object v0
.end method

.method static validate(Ljava/lang/String;Landroid/webkit/ValueCallback;)V
    .locals 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Landroid/webkit/ValueCallback<",
            "Ljava/lang/Boolean;",
            ">;)V"
        }
    .end annotation

    .line 213
    new-instance v0, Landroid/webkit/WebView;

    sget-object v1, Lcom/jo0sef/flow/Engine;->ctx:Landroid/content/Context;

    invoke-direct {v0, v1}, Landroid/webkit/WebView;-><init>(Landroid/content/Context;)V

    invoke-virtual {v0}, Landroid/webkit/WebView;->getSettings()Landroid/webkit/WebSettings;

    move-result-object v1

    const/4 v2, 0x1

    invoke-virtual {v1, v2}, Landroid/webkit/WebSettings;->setJavaScriptEnabled(Z)V

    .line 214
    new-instance v1, Lcom/jo0sef/flow/Engine$Bridge;

    invoke-direct {v1}, Lcom/jo0sef/flow/Engine$Bridge;-><init>()V

    const-string v2, "Native"

    invoke-virtual {v0, v1, v2}, Landroid/webkit/WebView;->addJavascriptInterface(Ljava/lang/Object;Ljava/lang/String;)V

    .line 215
    new-instance v1, Lcom/jo0sef/flow/Engine$2;

    invoke-direct {v1, p0, p1}, Lcom/jo0sef/flow/Engine$2;-><init>(Ljava/lang/String;Landroid/webkit/ValueCallback;)V

    invoke-virtual {v0, v1}, Landroid/webkit/WebView;->setWebViewClient(Landroid/webkit/WebViewClient;)V

    const-string v1, "https://flow.local/"

    const-string v2, "<html></html>"

    const-string v3, "text/html"

    const-string v4, "UTF-8"

    const/4 v5, 0x0

    .line 223
    invoke-virtual/range {v0 .. v5}, Landroid/webkit/WebView;->loadDataWithBaseURL(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method static versionOf(Ljava/lang/String;)I
    .locals 1

    const-string v0, "FLOW_VERSION\\s*=\\s*(\\d+)"

    .line 64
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

    invoke-static {p0}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result p0

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    return p0
.end method
