package com.jo0sef.flow;
/* JADX INFO: Access modifiers changed from: package-private */
/* loaded from: classes.dex */
public final class IgWeb {
    static final java.lang.String UA = "Mozilla/5.0 (iPhone; CPU iPhone OS 16_0 like Mac OS X) AppleWebKit/605.1.15 (KHTML, like Gecko) Version/16.0 Mobile/15E148 Safari/604.1";
    static final android.os.Handler main = new android.os.Handler(android.os.Looper.getMainLooper());

    IgWeb() {
    }

    static java.lang.String code(java.lang.String str) {
        java.util.regex.Matcher matcher = java.util.regex.Pattern.compile("instagram\\.com/(?:[A-Za-z0-9_.]+/)?(?:p|reel|reels|tv)/([A-Za-z0-9_-]+)").matcher(str);
        if (matcher.find()) {
            return matcher.group(1);
        }
        return null;
    }

    /* JADX INFO: Access modifiers changed from: package-private */
    public static void fetch(android.content.Context context, java.lang.String str, final com.jo0sef.flow.Engine.Result result) {
        final java.lang.String code = code(str);
        if (code == null) {
            result.on(null, null);
            return;
        }
        final java.lang.String[] strArr = {"https://www.instagram.com/p/" + code + "/embed/captioned/", "https://www.instagram.com/reel/" + code + "/embed/", "https://www.instagram.com/reel/" + code + "/"};
        final android.webkit.WebView webView = new android.webkit.WebView(context);
        final boolean[] zArr = {false};
        final java.lang.String[] strArr2 = {null};
        final int[] iArr = {0};
        final int[] iArr2 = {0};
        android.webkit.WebSettings settings = webView.getSettings();
        settings.setJavaScriptEnabled(true);
        settings.setDomStorageEnabled(true);
        settings.setUserAgentString(UA);
        settings.setMediaPlaybackRequiresUserGesture(true);
        final java.lang.Runnable runnable = new java.lang.Runnable() { // from class: com.jo0sef.flow.IgWeb$$ExternalSyntheticLambda1
            @Override // java.lang.Runnable
            public final void run() {
                com.jo0sef.flow.IgWeb.lambda$fetch$0(zArr, webView, strArr2, result, code);
            }
        };
        webView.setWebViewClient(new android.webkit.WebViewClient() { // from class: com.jo0sef.flow.IgWeb.1
            @Override // android.webkit.WebViewClient
            public android.webkit.WebResourceResponse shouldInterceptRequest(android.webkit.WebView webView2, android.webkit.WebResourceRequest webResourceRequest) {
                java.lang.String uri = webResourceRequest.getUrl().toString();
                if (strArr2[0] == null) {
                    if (uri.contains(".mp4") || uri.contains("/o1/v/t")) {
                        if (uri.contains("cdninstagram") || uri.contains("fbcdn")) {
                            strArr2[0] = uri.replaceAll("[&?]bytestart=\\d+", "").replaceAll("[&?]byteend=\\d+", "");
                            com.jo0sef.flow.IgWeb.main.post(runnable);
                            return null;
                        }
                        return null;
                    }
                    return null;
                }
                return null;
            }
        });
        final java.lang.Runnable[] runnableArr = {new java.lang.Runnable() { // from class: com.jo0sef.flow.IgWeb$$ExternalSyntheticLambda2
            @Override // java.lang.Runnable
            public final void run() {
                com.jo0sef.flow.IgWeb.lambda$fetch$2(zArr, webView, strArr2, runnable, iArr2, iArr, strArr, runnableArr);
            }
        }};
        webView.loadUrl(strArr[0]);
        main.postDelayed(runnableArr[0], 1500L);
    }

    /* JADX INFO: Access modifiers changed from: package-private */
    public static /* synthetic */ void lambda$fetch$0(boolean[] zArr, android.webkit.WebView webView, java.lang.String[] strArr, com.jo0sef.flow.Engine.Result result, java.lang.String str) {
        if (zArr[0]) {
            return;
        }
        zArr[0] = true;
        try {
            webView.stopLoading();
            webView.destroy();
        } catch (java.lang.Exception unused) {
        }
        if (strArr[0] == null) {
            result.on(null, com.jo0sef.flow.S.l("Instagram: no public video was found. The post may be private, deleted, or Instagram asked for a login from this network.", "إنستجرام: مفيش فيديو عام اتلقى. ممكن البوست خاص أو اتمسح أو إنستجرام طلب تسجيل دخول من الشبكة دي."));
            return;
        }
        try {
            org.json.JSONObject put = new org.json.JSONObject().put("id", "ig").put("kind", "muxed").put("label", "Video").put("detail", "MP4").put("ext", "mp4").put("size", 0).put("url", strArr[0]).put("headers", new org.json.JSONObject().put("User-Agent", UA).put("Referer", "https://www.instagram.com/"));
            org.json.JSONObject jSONObject = new org.json.JSONObject();
            result.on(jSONObject.put("title", "Instagram " + str).put("uploader", "").put("thumb", "").put("duration", 0).put("formats", new org.json.JSONArray().put(put)).put("note", com.jo0sef.flow.S.l("Instagram gives one video quality for public posts.", "إنستجرام بيدي جودة واحدة للبوستات العامة.")), null);
        } catch (java.lang.Exception e) {
            result.on(null, java.lang.String.valueOf(e.getMessage()));
        }
    }

    /* JADX INFO: Access modifiers changed from: package-private */
    public static /* synthetic */ void lambda$fetch$2(final boolean[] zArr, final android.webkit.WebView webView, final java.lang.String[] strArr, final java.lang.Runnable runnable, final int[] iArr, final int[] iArr2, final java.lang.String[] strArr2, final java.lang.Runnable[] runnableArr) {
        if (zArr[0]) {
            return;
        }
        webView.evaluateJavascript("(function(){var v=document.querySelector('video');if(v&&(v.currentSrc||v.src)&&(v.currentSrc||v.src).indexOf('http')==0)return v.currentSrc||v.src;var h=document.documentElement.innerHTML.replace(/\\\\+\\//g,'/').replace(/\\\\+\"/g,'\"').replace(/\\\\u0026/g,'&');var m=h.match(/\"video_url\"\\s*:\\s*\"(https:[^\"]+)\"/);if(m)return m[1];m=h.match(/property=\"og:video(?::secure_url)?\"\\s+content=\"([^\"]+)\"/);return m?m[1]:'';})()", new android.webkit.ValueCallback() { // from class: com.jo0sef.flow.IgWeb$$ExternalSyntheticLambda0
            @Override // android.webkit.ValueCallback
            public final void onReceiveValue(java.lang.Object obj) {
                com.jo0sef.flow.IgWeb.lambda$fetch$1(zArr, strArr, runnable, iArr, iArr2, strArr2, webView, runnableArr, (java.lang.String) obj);
            }
        });
    }

    /* JADX INFO: Access modifiers changed from: package-private */
    public static /* synthetic */ void lambda$fetch$1(boolean[] zArr, java.lang.String[] strArr, java.lang.Runnable runnable, int[] iArr, int[] iArr2, java.lang.String[] strArr2, android.webkit.WebView webView, java.lang.Runnable[] runnableArr, java.lang.String str) {
        if (zArr[0]) {
            return;
        }
        java.lang.String replace = str != null ? str.replace("\"", "").replace("\\u0026", "&").replace("\\/", "/") : "";
        if (replace.startsWith("http")) {
            strArr[0] = replace;
            runnable.run();
            return;
        }
        int i = iArr[0] + 1;
        iArr[0] = i;
        if (i % 8 == 0) {
            int i2 = iArr2[0] + 1;
            iArr2[0] = i2;
            if (i2 < strArr2.length) {
                webView.loadUrl(strArr2[i2]);
            }
        }
        if (iArr[0] >= strArr2.length * 8) {
            runnable.run();
        } else {
            main.postDelayed(runnableArr[0], 1000L);
        }
    }
}
