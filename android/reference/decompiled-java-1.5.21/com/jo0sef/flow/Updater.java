package com.jo0sef.flow;
/* JADX INFO: Access modifiers changed from: package-private */
/* loaded from: classes.dex */
public final class Updater {
    static final java.lang.String API = "https://api.github.com/repos/Jo0sef/Flow/releases?per_page=30";
    static boolean busy;
    static final android.os.Handler main = new android.os.Handler(android.os.Looper.getMainLooper());

    /* JADX INFO: Access modifiers changed from: package-private */
    /* loaded from: classes.dex */
    public interface CB {
        void on(java.lang.String str, java.lang.String str2, java.lang.String str3, java.lang.String str4);
    }

    Updater() {
    }

    /* JADX INFO: Access modifiers changed from: package-private */
    public static java.lang.String myVersion() {
        try {
            return com.jo0sef.flow.S.ctx.getPackageManager().getPackageInfo(com.jo0sef.flow.S.ctx.getPackageName(), 0).versionName;
        } catch (java.lang.Exception unused) {
            return "0";
        }
    }

    static int[] parts(java.lang.String str) {
        java.lang.String[] split = str.replaceAll("[^0-9.]", "").split("\\.");
        int[] iArr = new int[3];
        for (int i = 0; i < 3 && i < split.length; i++) {
            try {
                iArr[i] = java.lang.Integer.parseInt(split[i]);
            } catch (java.lang.Exception unused) {
            }
        }
        return iArr;
    }

    static boolean newer(java.lang.String str, java.lang.String str2) {
        int[] parts = parts(str);
        int[] parts2 = parts(str2);
        for (int i = 0; i < 3; i++) {
            int i2 = parts[i];
            int i3 = parts2[i];
            if (i2 != i3) {
                return i2 > i3;
            }
        }
        return false;
    }

    /* JADX INFO: Access modifiers changed from: package-private */
    public static long myCode() {
        try {
            return com.jo0sef.flow.S.ctx.getPackageManager().getPackageInfo(com.jo0sef.flow.S.ctx.getPackageName(), 0).versionCode;
        } catch (java.lang.Exception unused) {
            return 0L;
        }
    }

    /* JADX INFO: Access modifiers changed from: package-private */
    public static java.lang.String lastResult() {
        long j = com.jo0sef.flow.S.sp.getLong("upd_time", 0L);
        if (j == 0) {
            return com.jo0sef.flow.S.l("not checked yet", "لسه مفحصش");
        }
        java.lang.String format = new java.text.SimpleDateFormat("MMM d, HH:mm", java.util.Locale.US).format(new java.util.Date(j));
        java.lang.String string = com.jo0sef.flow.S.sp.getString("upd_result", "");
        return string + "  ·  " + format;
    }

    static void check(final com.jo0sef.flow.Updater.CB cb) {
        new java.lang.Thread(new java.lang.Runnable() { // from class: com.jo0sef.flow.Updater$$ExternalSyntheticLambda1
            @Override // java.lang.Runnable
            public final void run() {
                com.jo0sef.flow.Updater.lambda$check$1(com.jo0sef.flow.Updater.CB.this);
            }
        }).start();
    }

    /* JADX INFO: Access modifiers changed from: package-private */
    public static /* synthetic */ void lambda$check$1(final com.jo0sef.flow.Updater.CB cb) {
        final java.lang.String valueOf;
        final java.lang.String str;
        final java.lang.String str2;
        final java.lang.String str3;
        java.lang.String str4;
        java.lang.String str5;
        java.lang.String str6;
        java.net.HttpURLConnection httpURLConnection;
        try {
            httpURLConnection = (java.net.HttpURLConnection) new java.net.URL(API).openConnection();
            httpURLConnection.setConnectTimeout(10000);
            httpURLConnection.setReadTimeout(15000);
            httpURLConnection.setRequestProperty("Accept", "application/vnd.github+json");
            httpURLConnection.setRequestProperty("User-Agent", "FlowAndroid");
        } catch (java.lang.Exception e) {
            valueOf = java.lang.String.valueOf(e.getMessage());
            str = null;
            str2 = null;
            str3 = null;
        }
        if (httpURLConnection.getResponseCode() != 200) {
            throw new java.lang.Exception("HTTP " + httpURLConnection.getResponseCode());
        }
        java.io.ByteArrayOutputStream byteArrayOutputStream = new java.io.ByteArrayOutputStream();
        java.io.InputStream inputStream = httpURLConnection.getInputStream();
        byte[] bArr = new byte[8192];
        while (true) {
            int read = inputStream.read(bArr);
            if (read <= 0) {
                break;
            }
            byteArrayOutputStream.write(bArr, 0, read);
        }
        org.json.JSONArray jSONArray = new org.json.JSONArray(byteArrayOutputStream.toString("UTF-8"));
        java.lang.String str7 = null;
        java.lang.String str8 = null;
        str3 = null;
        for (int i = 0; i < jSONArray.length(); i++) {
            org.json.JSONObject jSONObject = jSONArray.getJSONObject(i);
            if (!jSONObject.optBoolean("draft") && !jSONObject.optBoolean("prerelease")) {
                java.lang.String optString = jSONObject.optString("tag_name");
                org.json.JSONArray optJSONArray = jSONObject.optJSONArray("assets");
                java.lang.String str9 = null;
                if (optJSONArray != null) {
                    for (int i2 = 0; i2 < optJSONArray.length(); i2++) {
                        org.json.JSONObject jSONObject2 = optJSONArray.getJSONObject(i2);
                        java.lang.String lowerCase = jSONObject2.optString("name").toLowerCase();
                        if (lowerCase.endsWith(".apk") && (str9 == null || lowerCase.contains("android"))) {
                            str9 = jSONObject2.optString("browser_download_url");
                        }
                    }
                }
                if (str9 != null && (str7 == null || newer(optString, str7))) {
                    str3 = jSONObject.optString("body");
                    str7 = optString;
                    str8 = str9;
                }
            }
        }
        if (str7 == null || !newer(str7, myVersion())) {
            str7 = null;
            str8 = null;
            str3 = null;
        }
        valueOf = null;
        str2 = str8;
        str = str7;
        android.content.SharedPreferences.Editor putLong = com.jo0sef.flow.S.sp.edit().putLong("upd_time", java.lang.System.currentTimeMillis());
        if (valueOf != null) {
            str4 = "could not check";
            str5 = "معرفتش أفحص";
        } else if (str != null) {
            str6 = com.jo0sef.flow.S.l("new version ", "إصدار جديد ") + str;
            putLong.putString("upd_result", str6).apply();
            main.post(new java.lang.Runnable() { // from class: com.jo0sef.flow.Updater$$ExternalSyntheticLambda2
                @Override // java.lang.Runnable
                public final void run() {
                    com.jo0sef.flow.Updater.CB.this.on(str, str2, str3, valueOf);
                }
            });
        } else {
            str4 = "up to date";
            str5 = "محدّث";
        }
        str6 = com.jo0sef.flow.S.l(str4, str5);
        putLong.putString("upd_result", str6).apply();
        main.post(new java.lang.Runnable() { // from class: com.jo0sef.flow.Updater$$ExternalSyntheticLambda2
            @Override // java.lang.Runnable
            public final void run() {
                com.jo0sef.flow.Updater.CB.this.on(str, str2, str3, valueOf);
            }
        });
    }

    /* JADX INFO: Access modifiers changed from: package-private */
    public static void auto(final android.app.Activity activity) {
        if (!com.jo0sef.flow.S.sp.getBoolean("autoupdate", true) || busy) {
            return;
        }
        long currentTimeMillis = java.lang.System.currentTimeMillis();
        if (currentTimeMillis - com.jo0sef.flow.S.sp.getLong("upd_last", 0L) < 43200000) {
            return;
        }
        com.jo0sef.flow.S.sp.edit().putLong("upd_last", currentTimeMillis).apply();
        check(new com.jo0sef.flow.Updater.CB() { // from class: com.jo0sef.flow.Updater$$ExternalSyntheticLambda4
            @Override // com.jo0sef.flow.Updater.CB
            public final void on(java.lang.String str, java.lang.String str2, java.lang.String str3, java.lang.String str4) {
                com.jo0sef.flow.Updater.lambda$auto$2(activity, str, str2, str3, str4);
            }
        });
    }

    /* JADX INFO: Access modifiers changed from: package-private */
    public static /* synthetic */ void lambda$auto$2(android.app.Activity activity, java.lang.String str, java.lang.String str2, java.lang.String str3, java.lang.String str4) {
        if (str == null || activity.isFinishing()) {
            return;
        }
        prompt(activity, str, str2);
    }

    static void prompt(final android.app.Activity activity, java.lang.String str, final java.lang.String str2) {
        android.app.AlertDialog.Builder message = com.jo0sef.flow.Ui.builder(activity).setTitle(com.jo0sef.flow.S.l("Update available", "في تحديث جديد")).setMessage(com.jo0sef.flow.S.l("Flow " + str + " is available. Download and install it now?", "فلو " + str + " متاح. تحمّله وتثبّته دلوقتي؟"));
        message.setPositiveButton(com.jo0sef.flow.S.l("Update", "حدّث"), new android.content.DialogInterface.OnClickListener() { // from class: com.jo0sef.flow.Updater$$ExternalSyntheticLambda6
            @Override // android.content.DialogInterface.OnClickListener
            public final void onClick(android.content.DialogInterface dialogInterface, int i) {
                com.jo0sef.flow.Updater.download(activity, str2);
            }
        });
        message.setNegativeButton(com.jo0sef.flow.S.l("Later", "بعدين"), (android.content.DialogInterface.OnClickListener) null);
        com.jo0sef.flow.Ui.show(message.create());
    }

    /* JADX INFO: Access modifiers changed from: package-private */
    public static void download(final android.app.Activity activity, final java.lang.String str) {
        if (android.os.Build.VERSION.SDK_INT >= 26 && !activity.getPackageManager().canRequestPackageInstalls()) {
            com.jo0sef.flow.Ui.toast(activity, com.jo0sef.flow.S.l("Allow installing from Flow, then tap Update again.", "اسمح بالتثبيت من فلو وبعدين اضغط حدّث تاني."));
            try {
                activity.startActivity(new android.content.Intent("android.settings.MANAGE_UNKNOWN_APP_SOURCES", android.net.Uri.parse("package:" + activity.getPackageName())));
                return;
            } catch (java.lang.Exception unused) {
                return;
            }
        }
        busy = true;
        final android.app.AlertDialog busy2 = com.jo0sef.flow.Ui.busy(activity, com.jo0sef.flow.S.l("Downloading the update...", "بنزّل التحديث..."));
        new java.lang.Thread(new java.lang.Runnable() { // from class: com.jo0sef.flow.Updater$$ExternalSyntheticLambda3
            @Override // java.lang.Runnable
            public final void run() {
                com.jo0sef.flow.Updater.lambda$download$5(str, busy2, activity);
            }
        }).start();
    }

    /* JADX INFO: Access modifiers changed from: package-private */
    public static /* synthetic */ void lambda$download$5(java.lang.String str, final android.app.AlertDialog alertDialog, final android.app.Activity activity) {
        final java.lang.String valueOf;
        java.net.HttpURLConnection httpURLConnection;
        final java.io.File file = new java.io.File(com.jo0sef.flow.S.ctx.getCacheDir(), "Flow-update.apk");
        try {
            httpURLConnection = (java.net.HttpURLConnection) new java.net.URL(str).openConnection();
            httpURLConnection.setConnectTimeout(15000);
            httpURLConnection.setReadTimeout(30000);
            httpURLConnection.setInstanceFollowRedirects(true);
            httpURLConnection.setRequestProperty("User-Agent", "FlowAndroid");
        } catch (java.lang.Exception e) {
            valueOf = java.lang.String.valueOf(e.getMessage());
            file.delete();
        }
        if (httpURLConnection.getResponseCode() != 200) {
            throw new java.lang.Exception("HTTP " + httpURLConnection.getResponseCode());
        }
        java.io.InputStream inputStream = httpURLConnection.getInputStream();
        java.io.FileOutputStream fileOutputStream = new java.io.FileOutputStream(file);
        byte[] bArr = new byte[65536];
        while (true) {
            int read = inputStream.read(bArr);
            if (read <= 0) {
                break;
            }
            fileOutputStream.write(bArr, 0, read);
        }
        fileOutputStream.close();
        if (inputStream != null) {
            inputStream.close();
        }
        valueOf = null;
        main.post(new java.lang.Runnable() { // from class: com.jo0sef.flow.Updater$$ExternalSyntheticLambda5
            @Override // java.lang.Runnable
            public final void run() {
                com.jo0sef.flow.Updater.lambda$download$4(alertDialog, valueOf, activity, file);
            }
        });
    }

    /* JADX INFO: Access modifiers changed from: package-private */
    public static /* synthetic */ void lambda$download$4(android.app.AlertDialog alertDialog, java.lang.String str, android.app.Activity activity, java.io.File file) {
        busy = false;
        alertDialog.dismiss();
        if (str != null) {
            com.jo0sef.flow.Ui.toast(activity, com.jo0sef.flow.S.l("Update download failed: ", "فشل تنزيل التحديث: ") + str);
            return;
        }
        quiet(activity);
        try {
            android.content.Intent intent = new android.content.Intent("android.intent.action.VIEW");
            intent.setDataAndType(com.jo0sef.flow.FileProv.uri(file), "application/vnd.android.package-archive");
            intent.addFlags(268435457);
            activity.startActivity(intent);
        } catch (java.lang.Exception unused) {
            com.jo0sef.flow.Ui.toast(activity, com.jo0sef.flow.S.l("Could not open the installer.", "معرفتش أفتح المثبّت."));
        }
    }

    /* JADX INFO: Access modifiers changed from: package-private */
    public static void manual(final android.app.Activity activity) {
        final android.app.AlertDialog busy2 = com.jo0sef.flow.Ui.busy(activity, com.jo0sef.flow.S.l("Checking for updates...", "بدوّر على تحديث..."));
        check(new com.jo0sef.flow.Updater.CB() { // from class: com.jo0sef.flow.Updater$$ExternalSyntheticLambda0
            @Override // com.jo0sef.flow.Updater.CB
            public final void on(java.lang.String str, java.lang.String str2, java.lang.String str3, java.lang.String str4) {
                com.jo0sef.flow.Updater.lambda$manual$6(busy2, activity, str, str2, str3, str4);
            }
        });
    }

    /* JADX INFO: Access modifiers changed from: package-private */
    public static /* synthetic */ void lambda$manual$6(android.app.AlertDialog alertDialog, android.app.Activity activity, java.lang.String str, java.lang.String str2, java.lang.String str3, java.lang.String str4) {
        alertDialog.dismiss();
        if (str4 != null) {
            com.jo0sef.flow.Ui.toast(activity, com.jo0sef.flow.S.l("Could not check: ", "معرفتش أتشيّك: ") + str4);
        } else if (str == null) {
            com.jo0sef.flow.Ui.toast(activity, com.jo0sef.flow.S.l("You have the latest version.", "إنت على آخر نسخة."));
        } else {
            prompt(activity, str, str2);
        }
    }

    static void quiet(android.content.Context context) {
        try {
            com.jo0sef.flow.Player.stop();
        } catch (java.lang.Throwable unused) {
        }
        try {
            context.stopService(new android.content.Intent(context, com.jo0sef.flow.FlowService.class));
        } catch (java.lang.Throwable unused2) {
        }
        try {
            context.stopService(new android.content.Intent(context, com.jo0sef.flow.PlayService.class));
        } catch (java.lang.Throwable unused3) {
        }
        try {
            ((android.app.NotificationManager) context.getSystemService("notification")).cancelAll();
        } catch (java.lang.Throwable unused4) {
        }
    }
}
