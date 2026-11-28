package com.jo0sef.flow;
/* JADX INFO: Access modifiers changed from: package-private */
/* loaded from: classes.dex */
public final class Engine {
    static final java.lang.String BOOT = "var __cbs={},__n=0;function http(o){return new Promise(function(res,rej){var id=++__n;__cbs[id]=[res,rej];Native.http(id,JSON.stringify(o));});}function __httpDone(id,json){var c=__cbs[id];delete __cbs[id];if(!c)return;var r=JSON.parse(json);if(r.error)c[1](new Error(r.error));else c[0](r);}\n";
    static final int NATIVE_LEVEL = 1;
    static final java.lang.String UA = "Mozilla/5.0 (Linux; Android 13; Pixel 7) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/120.0.0.0 Mobile Safari/537.36";
    static android.content.Context ctx;
    static boolean ready;
    static int reqN;
    static int version;
    static android.webkit.WebView wv;
    static android.os.Handler main = new android.os.Handler(android.os.Looper.getMainLooper());
    static java.lang.String script = "";
    static final java.util.concurrent.ExecutorService io = java.util.concurrent.Executors.newCachedThreadPool();
    static final java.util.Map<java.lang.Integer, com.jo0sef.flow.Engine.Result> pending = new java.util.HashMap();
    static final java.util.List<java.lang.Runnable> queued = new java.util.ArrayList();

    /* loaded from: classes.dex */
    interface Cb {
        void on(java.lang.String str, boolean z);
    }

    /* JADX INFO: Access modifiers changed from: package-private */
    /* loaded from: classes.dex */
    public interface Done {
        void on(java.lang.String str, boolean z);
    }

    /* JADX INFO: Access modifiers changed from: package-private */
    /* loaded from: classes.dex */
    public interface Result {
        void on(org.json.JSONObject jSONObject, java.lang.String str);
    }

    /* JADX INFO: Access modifiers changed from: package-private */
    public static /* synthetic */ void lambda$updateIfDue$3(java.lang.String str, boolean z) {
    }

    Engine() {
    }

    /* JADX INFO: Access modifiers changed from: package-private */
    public static void init(android.content.Context context) {
        ctx = context.getApplicationContext();
        try {
            java.net.CookieHandler.setDefault(new java.net.CookieManager());
        } catch (java.lang.Exception unused) {
        }
        main.post(new com.jo0sef.flow.Engine$$ExternalSyntheticLambda2());
    }

    static java.io.File userFile() {
        return new java.io.File(com.jo0sef.flow.S.supportDir(), "extractors.js");
    }

    static java.io.File prevFile() {
        return new java.io.File(com.jo0sef.flow.S.supportDir(), "extractors.prev.js");
    }

    static java.lang.String readAsset() {
        try {
            java.io.InputStream open = ctx.getAssets().open("extractors.js");
            java.lang.String str = new java.lang.String(readAll(open), "UTF-8");
            open.close();
            return str;
        } catch (java.lang.Exception unused) {
            return "";
        }
    }

    static byte[] readAll(java.io.InputStream inputStream) throws java.lang.Exception {
        java.io.ByteArrayOutputStream byteArrayOutputStream = new java.io.ByteArrayOutputStream();
        byte[] bArr = new byte[16384];
        while (true) {
            int read = inputStream.read(bArr);
            if (read <= 0) {
                return byteArrayOutputStream.toByteArray();
            }
            byteArrayOutputStream.write(bArr, 0, read);
        }
    }

    static int versionOf(java.lang.String str) {
        java.util.regex.Matcher matcher = java.util.regex.Pattern.compile("FLOW_VERSION\\s*=\\s*(\\d+)").matcher(str);
        if (matcher.find()) {
            return java.lang.Integer.parseInt(matcher.group(1));
        }
        return 0;
    }

    static int minNative(java.lang.String str) {
        java.util.regex.Matcher matcher = java.util.regex.Pattern.compile("FLOW_MIN_NATIVE\\s*=\\s*(\\d+)").matcher(str);
        if (matcher.find()) {
            return java.lang.Integer.parseInt(matcher.group(1));
        }
        return 0;
    }

    static java.lang.String chooseScript() {
        java.lang.String str;
        java.lang.String readAsset = readAsset();
        if (userFile().exists()) {
            str = new java.lang.String(readAll(new java.io.FileInputStream(userFile())), "UTF-8");
            return (!str.isEmpty() || versionOf(str) <= versionOf(readAsset) || minNative(str) > 1 || java.lang.String.valueOf(versionOf(str)).equals(com.jo0sef.flow.S.sp.getString("engine_bad", ""))) ? readAsset : str;
        }
        str = "";
        if (str.isEmpty()) {
        }
    }

    /* JADX INFO: Access modifiers changed from: package-private */
    public static void load() {
        ready = false;
        java.lang.String chooseScript = chooseScript();
        script = chooseScript;
        version = versionOf(chooseScript);
        if (wv == null) {
            android.webkit.WebView webView = new android.webkit.WebView(ctx);
            wv = webView;
            webView.getSettings().setJavaScriptEnabled(true);
            wv.addJavascriptInterface(new com.jo0sef.flow.Engine.Bridge(), "Native");
            wv.setWebViewClient(new com.jo0sef.flow.Engine.AnonymousClass1());
        }
        wv.loadDataWithBaseURL("https://flow.local/", "<html><body></body></html>", "text/html", "UTF-8", null);
    }

    /* JADX INFO: Access modifiers changed from: package-private */
    /* renamed from: com.jo0sef.flow.Engine$1  reason: invalid class name */
    /* loaded from: classes.dex */
    public class AnonymousClass1 extends android.webkit.WebViewClient {
        AnonymousClass1() {
        }

        /* JADX INFO: Access modifiers changed from: package-private */
        public static /* synthetic */ void lambda$onPageFinished$0(java.lang.String str) {
            com.jo0sef.flow.Engine.ready = true;
            java.util.ArrayList<java.lang.Runnable> arrayList = new java.util.ArrayList(com.jo0sef.flow.Engine.queued);
            com.jo0sef.flow.Engine.queued.clear();
            for (java.lang.Runnable runnable : arrayList) {
                runnable.run();
            }
        }

        @Override // android.webkit.WebViewClient
        public void onPageFinished(android.webkit.WebView webView, java.lang.String str) {
            webView.evaluateJavascript(com.jo0sef.flow.Engine.BOOT + com.jo0sef.flow.Engine.script, new android.webkit.ValueCallback() { // from class: com.jo0sef.flow.Engine$1$$ExternalSyntheticLambda0
                @Override // android.webkit.ValueCallback
                public final void onReceiveValue(java.lang.Object obj) {
                    com.jo0sef.flow.Engine.AnonymousClass1.lambda$onPageFinished$0((java.lang.String) obj);
                }
            });
        }
    }

    /* JADX INFO: Access modifiers changed from: package-private */
    /* loaded from: classes.dex */
    public static class Bridge {
        Bridge() {
        }

        @android.webkit.JavascriptInterface
        public void http(final int i, final java.lang.String str) {
            com.jo0sef.flow.Engine.io.execute(new java.lang.Runnable() { // from class: com.jo0sef.flow.Engine$Bridge$$ExternalSyntheticLambda0
                @Override // java.lang.Runnable
                public final void run() {
                    com.jo0sef.flow.Engine.doHttp(i, str);
                }
            });
        }

        @android.webkit.JavascriptInterface
        public void done(final int i, final java.lang.String str) {
            com.jo0sef.flow.Engine.main.post(new java.lang.Runnable() { // from class: com.jo0sef.flow.Engine$Bridge$$ExternalSyntheticLambda1
                @Override // java.lang.Runnable
                public final void run() {
                    com.jo0sef.flow.Engine.finish(i, str, null);
                }
            });
        }

        @android.webkit.JavascriptInterface
        public void fail(final int i, final java.lang.String str) {
            com.jo0sef.flow.Engine.main.post(new java.lang.Runnable() { // from class: com.jo0sef.flow.Engine$Bridge$$ExternalSyntheticLambda2
                @Override // java.lang.Runnable
                public final void run() {
                    com.jo0sef.flow.Engine.finish(i, null, str);
                }
            });
        }
    }

    /* JADX INFO: Access modifiers changed from: package-private */
    public static void finish(int i, java.lang.String str, java.lang.String str2) {
        com.jo0sef.flow.Engine.Result remove = pending.remove(java.lang.Integer.valueOf(i));
        if (remove == null) {
            return;
        }
        if (str2 != null) {
            if (str2.matches("(?s).*(ReferenceError|SyntaxError|TypeError|is not defined|is not a function|Cannot read).*")) {
                maybeRollback();
            }
            remove.on(null, str2);
            return;
        }
        if (str != null) {
            try {
                if (!str.equals("null") && !str.equals("undefined")) {
                    remove.on(new org.json.JSONObject(str), null);
                    return;
                }
            } catch (java.lang.Exception unused) {
                remove.on(null, "Bad extractor result");
                return;
            }
        }
        remove.on(null, null);
    }

    static void maybeRollback() {
        if (!script.equals(readAsset()) && com.jo0sef.flow.S.sp.getBoolean("engine_fresh", false)) {
            com.jo0sef.flow.S.sp.edit().putString("engine_bad", java.lang.String.valueOf(version)).putBoolean("engine_fresh", false).apply();
            try {
                if (prevFile().exists()) {
                    copy(prevFile(), userFile());
                } else {
                    userFile().delete();
                }
            } catch (java.lang.Exception unused) {
            }
            main.post(new com.jo0sef.flow.Engine$$ExternalSyntheticLambda2());
        }
    }

    static void copy(java.io.File file, java.io.File file2) throws java.lang.Exception {
        java.io.FileInputStream fileInputStream = new java.io.FileInputStream(file);
        java.io.FileOutputStream fileOutputStream = new java.io.FileOutputStream(file2);
        byte[] bArr = new byte[16384];
        while (true) {
            int read = fileInputStream.read(bArr);
            if (read <= 0) {
                fileInputStream.close();
                fileOutputStream.close();
                return;
            }
            fileOutputStream.write(bArr, 0, read);
        }
    }

    /* JADX INFO: Access modifiers changed from: package-private */
    public static void extract(final java.lang.String str, final com.jo0sef.flow.Engine.Result result) {
        java.lang.Runnable runnable = new java.lang.Runnable() { // from class: com.jo0sef.flow.Engine$$ExternalSyntheticLambda6
            @Override // java.lang.Runnable
            public final void run() {
                com.jo0sef.flow.Engine.lambda$extract$1(com.jo0sef.flow.Engine.Result.this, str);
            }
        };
        if (ready) {
            runnable.run();
        } else {
            queued.add(runnable);
        }
    }

    /* JADX INFO: Access modifiers changed from: package-private */
    public static /* synthetic */ void lambda$extract$1(com.jo0sef.flow.Engine.Result result, java.lang.String str) {
        final int i = reqN + 1;
        reqN = i;
        pending.put(java.lang.Integer.valueOf(i), result);
        wv.evaluateJavascript("flowExtract(" + org.json.JSONObject.quote(str) + ").then(function(r){Native.done(" + i + ",JSON.stringify(r===undefined?null:r));}).catch(function(e){Native.fail(" + i + ",String((e&&e.message)||e));});", null);
        main.postDelayed(new java.lang.Runnable() { // from class: com.jo0sef.flow.Engine$$ExternalSyntheticLambda5
            @Override // java.lang.Runnable
            public final void run() {
                com.jo0sef.flow.Engine.lambda$extract$0(i);
            }
        }, 90000L);
    }

    /* JADX INFO: Access modifiers changed from: package-private */
    public static /* synthetic */ void lambda$extract$0(int i) {
        com.jo0sef.flow.Engine.Result remove = pending.remove(java.lang.Integer.valueOf(i));
        if (remove != null) {
            remove.on(null, com.jo0sef.flow.S.l("The site took too long to answer.", "الموقع اتأخر في الرد."));
        }
    }

    /* JADX INFO: Access modifiers changed from: package-private */
    public static void doHttp(final int i, java.lang.String str) {
        final java.lang.String str2;
        boolean z;
        try {
            org.json.JSONObject jSONObject = new org.json.JSONObject(str);
            java.net.HttpURLConnection httpURLConnection = (java.net.HttpURLConnection) new java.net.URL(jSONObject.getString("url")).openConnection();
            httpURLConnection.setInstanceFollowRedirects(true);
            java.lang.String optString = jSONObject.optString("method", "GET");
            httpURLConnection.setRequestMethod(optString);
            int optDouble = (int) (jSONObject.optDouble("timeout", 20.0d) * 1000.0d);
            httpURLConnection.setConnectTimeout(optDouble);
            httpURLConnection.setReadTimeout(java.lang.Math.max(optDouble, 15000));
            org.json.JSONObject optJSONObject = jSONObject.optJSONObject("headers");
            if (optJSONObject != null) {
                java.util.Iterator<java.lang.String> keys = optJSONObject.keys();
                z = false;
                while (keys.hasNext()) {
                    java.lang.String next = keys.next();
                    httpURLConnection.setRequestProperty(next, java.lang.String.valueOf(optJSONObject.get(next)));
                    if (next.equalsIgnoreCase("user-agent")) {
                        z = true;
                    }
                }
            } else {
                z = false;
            }
            if (!z) {
                httpURLConnection.setRequestProperty("User-Agent", UA);
            }
            java.lang.String optString2 = jSONObject.optString("body", null);
            if (optString2 != null && !optString2.equals("null") && !optString.equals("GET")) {
                httpURLConnection.setDoOutput(true);
                java.io.OutputStream outputStream = httpURLConnection.getOutputStream();
                outputStream.write(optString2.getBytes("UTF-8"));
                outputStream.close();
            }
            int responseCode = httpURLConnection.getResponseCode();
            java.io.InputStream errorStream = responseCode >= 400 ? httpURLConnection.getErrorStream() : httpURLConnection.getInputStream();
            byte[] readCapped = errorStream == null ? new byte[0] : readCapped(errorStream, 12582912);
            org.json.JSONObject jSONObject2 = new org.json.JSONObject();
            jSONObject2.put("status", responseCode);
            jSONObject2.put("text", new java.lang.String(readCapped, "UTF-8"));
            jSONObject2.put("url", httpURLConnection.getURL().toString());
            org.json.JSONObject jSONObject3 = new org.json.JSONObject();
            for (java.util.Map.Entry<java.lang.String, java.util.List<java.lang.String>> entry : httpURLConnection.getHeaderFields().entrySet()) {
                if (entry.getKey() != null) {
                    java.lang.String m = com.jo0sef.flow.Covers$$ExternalSyntheticBackport0.m(", ", entry.getValue());
                    jSONObject3.put(entry.getKey(), m);
                    jSONObject3.put(entry.getKey().toLowerCase(java.util.Locale.US), m);
                }
            }
            jSONObject2.put("headers", jSONObject3);
            str2 = jSONObject2.toString();
        } catch (java.lang.Exception e) {
            try {
                str2 = new org.json.JSONObject().put("error", java.lang.String.valueOf(e.getMessage() == null ? e.toString() : e.getMessage())).toString();
            } catch (java.lang.Exception unused) {
                str2 = "{\"error\":\"network\"}";
            }
        }
        main.post(new java.lang.Runnable() { // from class: com.jo0sef.flow.Engine$$ExternalSyntheticLambda0
            @Override // java.lang.Runnable
            public final void run() {
                com.jo0sef.flow.Engine.lambda$doHttp$2(i, str2);
            }
        });
    }

    /* JADX INFO: Access modifiers changed from: package-private */
    public static /* synthetic */ void lambda$doHttp$2(int i, java.lang.String str) {
        android.webkit.WebView webView = wv;
        webView.evaluateJavascript("__httpDone(" + i + "," + org.json.JSONObject.quote(str) + ");", null);
    }

    static byte[] readCapped(java.io.InputStream inputStream, int i) throws java.lang.Exception {
        java.io.ByteArrayOutputStream byteArrayOutputStream = new java.io.ByteArrayOutputStream();
        byte[] bArr = new byte[16384];
        do {
            int read = inputStream.read(bArr);
            if (read <= 0) {
                break;
            }
            byteArrayOutputStream.write(bArr, 0, read);
        } while (byteArrayOutputStream.size() <= i);
        inputStream.close();
        return byteArrayOutputStream.toByteArray();
    }

    /* JADX INFO: Access modifiers changed from: package-private */
    public static java.lang.String status() {
        long j = com.jo0sef.flow.S.sp.getLong("engine_checked", 0L);
        java.lang.String l = j == 0 ? com.jo0sef.flow.S.l("never checked", "عمره ما اتفحص") : new java.text.SimpleDateFormat("MMM d, HH:mm", java.util.Locale.US).format(new java.util.Date(j));
        return com.jo0sef.flow.S.l("Version ", "الإصدار ") + version + "  ·  " + l;
    }

    /* JADX INFO: Access modifiers changed from: package-private */
    public static void updateIfDue() {
        if (com.jo0sef.flow.S.sp.getBoolean("autoengine", true) && java.lang.System.currentTimeMillis() - com.jo0sef.flow.S.sp.getLong("engine_checked", 0L) >= 3600000) {
            update(new com.jo0sef.flow.Engine.Done() { // from class: com.jo0sef.flow.Engine$$ExternalSyntheticLambda4
                @Override // com.jo0sef.flow.Engine.Done
                public final void on(java.lang.String str, boolean z) {
                    com.jo0sef.flow.Engine.lambda$updateIfDue$3(str, z);
                }
            });
        }
    }

    /* JADX INFO: Access modifiers changed from: package-private */
    public static void update(com.jo0sef.flow.Engine.Done done) {
        updateInner(done);
    }

    static void updateInner(final com.jo0sef.flow.Engine.Done done) {
        io.execute(new java.lang.Runnable() { // from class: com.jo0sef.flow.Engine$$ExternalSyntheticLambda7
            @Override // java.lang.Runnable
            public final void run() {
                com.jo0sef.flow.Engine.lambda$updateInner$6(com.jo0sef.flow.Engine.Done.this);
            }
        });
    }

    /* JADX INFO: Access modifiers changed from: package-private */
    public static /* synthetic */ void lambda$updateInner$6(final com.jo0sef.flow.Engine.Done done) {
        final java.lang.String str;
        java.net.HttpURLConnection httpURLConnection;
        java.util.ArrayList arrayList = new java.util.ArrayList();
        java.lang.String string = com.jo0sef.flow.S.sp.getString("engine_url", "");
        if (!string.isEmpty()) {
            arrayList.add(string);
        }
        arrayList.add("https://raw.githubusercontent.com/Jo0sef/Flow/main/extractors.js");
        arrayList.add("https://cdn.jsdelivr.net/gh/Jo0sef/Flow@main/extractors.js");
        arrayList.add("https://jo0sef.github.io/Flow/extractors.js");
        java.util.Iterator it = arrayList.iterator();
        while (true) {
            if (!it.hasNext()) {
                str = null;
                break;
            }
            try {
                httpURLConnection = (java.net.HttpURLConnection) new java.net.URL((java.lang.String) it.next()).openConnection();
                httpURLConnection.setConnectTimeout(8000);
                httpURLConnection.setReadTimeout(12000);
                httpURLConnection.setRequestProperty("User-Agent", UA);
                httpURLConnection.setUseCaches(false);
            } catch (java.lang.Exception unused) {
            }
            if (httpURLConnection.getResponseCode() == 200) {
                str = new java.lang.String(readCapped(httpURLConnection.getInputStream(), 2097152), "UTF-8");
                break;
            }
            continue;
        }
        main.post(new java.lang.Runnable() { // from class: com.jo0sef.flow.Engine$$ExternalSyntheticLambda1
            @Override // java.lang.Runnable
            public final void run() {
                com.jo0sef.flow.Engine.lambda$updateInner$5(str, done);
            }
        });
    }

    /* JADX INFO: Access modifiers changed from: package-private */
    public static /* synthetic */ void lambda$updateInner$5(final java.lang.String str, final com.jo0sef.flow.Engine.Done done) {
        com.jo0sef.flow.S.sp.edit().putLong("engine_checked", java.lang.System.currentTimeMillis()).apply();
        if (str == null) {
            done.on(com.jo0sef.flow.S.l("Could not reach the update server.", "معرفتش أوصل لسيرفر التحديث."), false);
            return;
        }
        final int versionOf = versionOf(str);
        if (versionOf <= version) {
            done.on(com.jo0sef.flow.S.l("Extractors are up to date.", "أدوات الاستخراج محدّثة."), true);
        } else if (minNative(str) > 1) {
            done.on(com.jo0sef.flow.S.l("This update needs a newer app.", "التحديث ده محتاج نسخة تطبيق أحدث."), false);
        } else if (java.lang.String.valueOf(versionOf).equals(com.jo0sef.flow.S.sp.getString("engine_bad", ""))) {
            done.on(com.jo0sef.flow.S.l("That version failed before, skipped.", "النسخة دي فشلت قبل كده، اتجاهلت."), false);
        } else {
            validate(str, new android.webkit.ValueCallback() { // from class: com.jo0sef.flow.Engine$$ExternalSyntheticLambda3
                @Override // android.webkit.ValueCallback
                public final void onReceiveValue(java.lang.Object obj) {
                    com.jo0sef.flow.Engine.lambda$updateInner$4(com.jo0sef.flow.Engine.Done.this, str, versionOf, (java.lang.Boolean) obj);
                }
            });
        }
    }

    /* JADX INFO: Access modifiers changed from: package-private */
    public static /* synthetic */ void lambda$updateInner$4(com.jo0sef.flow.Engine.Done done, java.lang.String str, int i, java.lang.Boolean bool) {
        if (!bool.booleanValue()) {
            done.on(com.jo0sef.flow.S.l("The new extractors failed their self-test, kept the old ones.", "أدوات الاستخراج الجديدة فشلت في الاختبار، فضلت على القديمة."), false);
            return;
        }
        try {
            if (userFile().exists()) {
                copy(userFile(), prevFile());
            }
            java.io.FileOutputStream fileOutputStream = new java.io.FileOutputStream(userFile());
            fileOutputStream.write(str.getBytes("UTF-8"));
            fileOutputStream.close();
            com.jo0sef.flow.S.sp.edit().putBoolean("engine_fresh", true).apply();
            load();
            done.on(com.jo0sef.flow.S.l("Updated to version ", "اتحدّث للإصدار ") + i + ".", true);
        } catch (java.lang.Exception unused) {
            done.on(com.jo0sef.flow.S.l("Could not save the update.", "معرفتش أحفظ التحديث."), false);
        }
    }

    static void validate(java.lang.String str, android.webkit.ValueCallback<java.lang.Boolean> valueCallback) {
        android.webkit.WebView webView = new android.webkit.WebView(ctx);
        webView.getSettings().setJavaScriptEnabled(true);
        webView.addJavascriptInterface(new com.jo0sef.flow.Engine.Bridge(), "Native");
        webView.setWebViewClient(new com.jo0sef.flow.Engine.AnonymousClass2(str, valueCallback));
        webView.loadDataWithBaseURL("https://flow.local/", "<html></html>", "text/html", "UTF-8", null);
    }

    /* JADX INFO: Access modifiers changed from: package-private */
    /* renamed from: com.jo0sef.flow.Engine$2  reason: invalid class name */
    /* loaded from: classes.dex */
    public class AnonymousClass2 extends android.webkit.WebViewClient {
        final /* synthetic */ android.webkit.ValueCallback val$cb;
        final /* synthetic */ java.lang.String val$t;

        AnonymousClass2(java.lang.String str, android.webkit.ValueCallback valueCallback) {
            this.val$t = str;
            this.val$cb = valueCallback;
        }

        @Override // android.webkit.WebViewClient
        public void onPageFinished(final android.webkit.WebView webView, java.lang.String str) {
            final java.lang.String str2 = this.val$t;
            final android.webkit.ValueCallback valueCallback = this.val$cb;
            webView.evaluateJavascript(com.jo0sef.flow.Engine.BOOT, new android.webkit.ValueCallback() { // from class: com.jo0sef.flow.Engine$2$$ExternalSyntheticLambda0
                @Override // android.webkit.ValueCallback
                public final void onReceiveValue(java.lang.Object obj) {
                    java.lang.String str3 = (java.lang.String) obj;
                    r1.evaluateJavascript("(function(){try{" + str2 + "\n;return typeof flowExtract==='function'&&flowSelfTest()===true;}catch(e){return false;}})()", new android.webkit.ValueCallback() { // from class: com.jo0sef.flow.Engine$2$$ExternalSyntheticLambda1
                        @Override // android.webkit.ValueCallback
                        public final void onReceiveValue(java.lang.Object obj2) {
                            com.jo0sef.flow.Engine.AnonymousClass2.lambda$onPageFinished$0(r1, r2, (java.lang.String) obj2);
                        }
                    });
                }
            });
        }

        /* JADX INFO: Access modifiers changed from: package-private */
        public static /* synthetic */ void lambda$onPageFinished$0(android.webkit.ValueCallback valueCallback, android.webkit.WebView webView, java.lang.String str) {
            valueCallback.onReceiveValue(java.lang.Boolean.valueOf("true".equals(str)));
            webView.destroy();
        }
    }
}
