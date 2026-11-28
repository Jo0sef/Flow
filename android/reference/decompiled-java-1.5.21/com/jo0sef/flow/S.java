package com.jo0sef.flow;
/* JADX INFO: Access modifiers changed from: package-private */
/* loaded from: classes.dex */
public final class S {
    static final java.lang.String CASH_NO = "01551295248";
    static final java.lang.String INSTAPAY_ID = "youssefelbaheriy@instapay";
    static final java.lang.String INSTAPAY_URL = "https://ipn.eg/S/youssefelbaheriy/instapay/0sXT6v";
    static android.content.Context ctx;
    static android.content.SharedPreferences sp;
    static org.json.JSONObject arMap = new org.json.JSONObject();
    static final int[][] PALETTE = {new int[]{-16087809, -10593050}, new int[]{-4236558, -51361}, new int[]{-13577896, -16087809}, new int[]{-24822, -51361}, new int[]{-53931, -39806}, new int[]{-47814, -24822}, new int[]{-10742, -24822}, new int[]{-16718337, -16711780}, new int[]{-7434605, -3684404}};
    static final java.lang.String[] ACCENT_NAMES = {"Ocean", "Violet", "Mint", "Sunset", "Rose", "Crimson", "Gold", "Cyber", "Graphite"};

    S() {
    }

    /* JADX INFO: Access modifiers changed from: package-private */
    public static void init(android.content.Context context) {
        if (ctx != null) {
            return;
        }
        android.content.Context applicationContext = context.getApplicationContext();
        ctx = applicationContext;
        sp = applicationContext.getSharedPreferences("flow", 0);
        try {
            java.io.InputStream open = ctx.getAssets().open("ar.json");
            int available = open.available();
            byte[] bArr = new byte[available];
            int i = 0;
            while (i < available) {
                int read = open.read(bArr, i, available - i);
                if (read < 0) {
                    break;
                }
                i += read;
            }
            open.close();
            arMap = new org.json.JSONObject(new java.lang.String(bArr, 0, i, "UTF-8"));
        } catch (java.lang.Exception unused) {
        }
    }

    /* JADX INFO: Access modifiers changed from: package-private */
    public static boolean isAr() {
        return "ar".equals(sp.getString("lang", "en"));
    }

    /* JADX INFO: Access modifiers changed from: package-private */
    public static java.lang.String t(java.lang.String str) {
        if (isAr()) {
            java.lang.String optString = arMap.optString(str, "");
            return optString.isEmpty() ? str : optString;
        }
        return str;
    }

    /* JADX INFO: Access modifiers changed from: package-private */
    public static java.lang.String l(java.lang.String str, java.lang.String str2) {
        return isAr() ? str2 : str;
    }

    /* JADX INFO: Access modifiers changed from: package-private */
    public static java.io.File docs() {
        java.io.File externalFilesDir = ctx.getExternalFilesDir(null);
        if (externalFilesDir == null) {
            externalFilesDir = ctx.getFilesDir();
        }
        java.io.File file = new java.io.File(externalFilesDir, "Flow");
        file.mkdirs();
        return file;
    }

    /* JADX INFO: Access modifiers changed from: package-private */
    public static java.io.File downloadsDir() {
        java.lang.String string = sp.getString("dlfolder", "Downloads");
        java.io.File docs = ".".equals(string) ? docs() : new java.io.File(docs(), string);
        docs.mkdirs();
        return docs;
    }

    /* JADX INFO: Access modifiers changed from: package-private */
    public static java.io.File trashDir() {
        java.io.File file = new java.io.File(docs(), ".FlowTrash");
        file.mkdirs();
        return file;
    }

    /* JADX INFO: Access modifiers changed from: package-private */
    public static java.io.File tempDir() {
        java.io.File file = new java.io.File(ctx.getCacheDir(), "tmp");
        file.mkdirs();
        return file;
    }

    /* JADX INFO: Access modifiers changed from: package-private */
    public static java.io.File thumbDir() {
        java.io.File file = new java.io.File(ctx.getFilesDir(), "thumbs");
        file.mkdirs();
        return file;
    }

    /* JADX INFO: Access modifiers changed from: package-private */
    public static java.io.File supportDir() {
        java.io.File file = new java.io.File(ctx.getFilesDir(), "support");
        file.mkdirs();
        return file;
    }

    /* JADX INFO: Access modifiers changed from: package-private */
    public static int mode() {
        return sp.getInt("appearance", 0);
    }

    /* JADX INFO: Access modifiers changed from: package-private */
    public static boolean light() {
        return mode() == 1;
    }

    /* JADX INFO: Access modifiers changed from: package-private */
    public static boolean black() {
        return mode() == 2;
    }

    /* JADX INFO: Access modifiers changed from: package-private */
    public static int accentIdx() {
        int i = sp.getInt("accent", 0);
        if (i < 0 || i >= PALETTE.length) {
            return 0;
        }
        return i;
    }

    /* JADX INFO: Access modifiers changed from: package-private */
    public static int accent() {
        return PALETTE[accentIdx()][0];
    }

    /* JADX INFO: Access modifiers changed from: package-private */
    public static int accent2() {
        return PALETTE[accentIdx()][1];
    }

    /* JADX INFO: Access modifiers changed from: package-private */
    public static int bg() {
        if (light()) {
            return -1182977;
        }
        return black() ? -16777216 : -16645628;
    }

    /* JADX INFO: Access modifiers changed from: package-private */
    public static int text() {
        return light() ? -15658214 : -1;
    }

    /* JADX INFO: Access modifiers changed from: package-private */
    public static int sub() {
        return light() ? -10788752 : -1275068417;
    }

    /* JADX INFO: Access modifiers changed from: package-private */
    public static int glassFill() {
        if (light()) {
            return -1275068417;
        }
        return black() ? 452984831 : 620756991;
    }

    /* JADX INFO: Access modifiers changed from: package-private */
    public static int glassStroke() {
        return light() ? 570425344 : 956301311;
    }

    /* JADX INFO: Access modifiers changed from: package-private */
    public static int alpha(int i, float f) {
        return android.graphics.Color.argb((int) (f * 255.0f), android.graphics.Color.red(i), android.graphics.Color.green(i), android.graphics.Color.blue(i));
    }

    /* JADX INFO: Access modifiers changed from: package-private */
    public static java.lang.String size(long j) {
        if (j < 1024) {
            return j + " B";
        }
        double d = j / 1024.0d;
        java.lang.String[] strArr = {"KB", "MB", "GB", "TB"};
        int i = 0;
        while (d >= 1024.0d && i < 3) {
            d /= 1024.0d;
            i++;
        }
        java.lang.StringBuilder sb = new java.lang.StringBuilder();
        sb.append(new java.text.DecimalFormat(d >= 100.0d ? "0" : "0.#", java.text.DecimalFormatSymbols.getInstance(java.util.Locale.US)).format(d));
        sb.append(" ");
        sb.append(strArr[i]);
        return sb.toString();
    }

    /* JADX INFO: Access modifiers changed from: package-private */
    public static java.lang.String dur(double d) {
        if (d <= 0.0d) {
            return "";
        }
        long j = (long) d;
        long j2 = j / 3600;
        long j3 = (j % 3600) / 60;
        long j4 = j % 60;
        return j2 > 0 ? java.lang.String.format(java.util.Locale.US, "%d:%02d:%02d", java.lang.Long.valueOf(j2), java.lang.Long.valueOf(j3), java.lang.Long.valueOf(j4)) : java.lang.String.format(java.util.Locale.US, "%d:%02d", java.lang.Long.valueOf(j3), java.lang.Long.valueOf(j4));
    }

    /* JADX INFO: Access modifiers changed from: package-private */
    public static java.lang.String cleanTitle(java.lang.String str) {
        if (str == null) {
            return "";
        }
        java.lang.StringBuilder sb = new java.lang.StringBuilder();
        for (int i = 0; i < str.length(); i++) {
            char charAt = str.charAt(i);
            if (charAt != 65533 && charAt >= ' ' && ((charAt < 8203 || charAt > 8207) && ((charAt < 8234 || charAt > 8238) && ((charAt < 8288 || charAt > 8292) && charAt != 65279)))) {
                sb.append(charAt);
            }
        }
        return sb.toString().trim();
    }

    /* JADX INFO: Access modifiers changed from: package-private */
    public static java.lang.String safeName(java.lang.String str) {
        java.lang.String trim = cleanTitle(str).replaceAll("[\\\\/:*?\"<>|\\n\\r\\t]", " ").replaceAll("\\s+", " ").trim();
        while (trim.startsWith(".")) {
            trim = trim.substring(1);
        }
        if (trim.length() > 120) {
            trim = trim.substring(0, 120).trim();
        }
        return trim.isEmpty() ? "Flow" : trim;
    }

    /* JADX INFO: Access modifiers changed from: package-private */
    public static java.lang.String ext(java.lang.String str) {
        int lastIndexOf = str.lastIndexOf(46);
        return lastIndexOf < 0 ? "" : str.substring(lastIndexOf + 1).toLowerCase(java.util.Locale.US);
    }

    /* JADX INFO: Access modifiers changed from: package-private */
    public static java.lang.String baseName(java.lang.String str) {
        int lastIndexOf = str.lastIndexOf(46);
        return lastIndexOf <= 0 ? str : str.substring(0, lastIndexOf);
    }

    static java.io.File shared() {
        return new java.io.File(android.os.Environment.getExternalStorageDirectory(), "Flow");
    }

    /* JADX INFO: Access modifiers changed from: package-private */
    public static boolean sharedAllowed() {
        return android.os.Build.VERSION.SDK_INT >= 30 ? android.os.Environment.isExternalStorageManager() : android.os.Build.VERSION.SDK_INT < 29 && ctx.checkSelfPermission("android.permission.WRITE_EXTERNAL_STORAGE") == 0;
    }

    /* JADX INFO: Access modifiers changed from: package-private */
    public static int syncShared() {
        java.io.File[] listFiles;
        try {
            if (sharedAllowed()) {
                java.io.File shared = shared();
                shared.mkdirs();
                if (shared.isDirectory() && (listFiles = shared.listFiles()) != null) {
                    java.io.File docs = docs();
                    int i = 0;
                    for (java.io.File file : listFiles) {
                        if (!file.getName().startsWith(".")) {
                            i += moveInto(file, docs);
                        }
                    }
                    return i;
                }
                return 0;
            }
            return 0;
        } catch (java.lang.Throwable unused) {
            return 0;
        }
    }

    static int moveInto(java.io.File file, java.io.File file2) {
        int i = 0;
        try {
            if (file.isDirectory()) {
                java.io.File file3 = new java.io.File(file2, file.getName());
                if (file3.exists() && !file3.isDirectory()) {
                    file3 = unique(file2, file.getName());
                }
                file3.mkdirs();
                java.io.File[] listFiles = file.listFiles();
                if (listFiles != null) {
                    int length = listFiles.length;
                    int i2 = 0;
                    while (i < length) {
                        try {
                            java.io.File file4 = listFiles[i];
                            if (!file4.getName().startsWith(".")) {
                                i2 += moveInto(file4, file3);
                            }
                            i++;
                        } catch (java.lang.Throwable unused) {
                            return i2;
                        }
                    }
                    i = i2;
                }
                java.lang.String[] list = file.list();
                if (list == null || list.length == 0) {
                    file.delete();
                    return i;
                }
                return i;
            }
            java.io.File unique = unique(file2, file.getName());
            if (!file.renameTo(unique)) {
                java.io.FileInputStream fileInputStream = new java.io.FileInputStream(file);
                java.io.FileOutputStream fileOutputStream = new java.io.FileOutputStream(unique);
                byte[] bArr = new byte[65536];
                while (true) {
                    int read = fileInputStream.read(bArr);
                    if (read <= 0) {
                        break;
                    }
                    fileOutputStream.write(bArr, 0, read);
                }
                fileInputStream.close();
                fileOutputStream.close();
                file.delete();
            }
            return 1;
        } catch (java.lang.Throwable unused2) {
            return 0;
        }
    }

    /* JADX INFO: Access modifiers changed from: package-private */
    public static int copyTree(android.content.ContentResolver contentResolver, android.net.Uri uri, java.lang.String str, java.io.File file) {
        int i = 0;
        android.database.Cursor cursor = null;
        try {
            try {
                android.database.Cursor query = contentResolver.query(android.provider.DocumentsContract.buildChildDocumentsUriUsingTree(uri, str), new java.lang.String[]{"document_id", "_display_name", "mime_type"}, null, null, null);
                if (query == null) {
                    if (query != null) {
                        query.close();
                    }
                    return 0;
                }
                try {
                    java.util.ArrayList<java.lang.String[]> arrayList = new java.util.ArrayList();
                    while (query.moveToNext()) {
                        arrayList.add(new java.lang.String[]{query.getString(0), query.getString(1), query.getString(2)});
                    }
                    query.close();
                    int i2 = 0;
                    for (java.lang.String[] strArr : arrayList) {
                        try {
                            try {
                                java.lang.String str2 = strArr[1];
                                if (str2 == null) {
                                    str2 = "file";
                                }
                                java.lang.String safeName = safeName(str2);
                                if (!safeName.startsWith(".")) {
                                    if ("vnd.android.document/directory".equals(strArr[2])) {
                                        java.io.File file2 = new java.io.File(file, safeName);
                                        if (file2.exists() && !file2.isDirectory()) {
                                            file2 = unique(file, safeName);
                                        }
                                        file2.mkdirs();
                                        i2 += copyTree(contentResolver, uri, strArr[0], file2);
                                    } else {
                                        java.io.File unique = unique(file, safeName);
                                        java.io.InputStream openInputStream = contentResolver.openInputStream(android.provider.DocumentsContract.buildDocumentUriUsingTree(uri, strArr[0]));
                                        java.io.FileOutputStream fileOutputStream = new java.io.FileOutputStream(unique);
                                        byte[] bArr = new byte[65536];
                                        while (true) {
                                            int read = openInputStream.read(bArr);
                                            if (read <= 0) {
                                                break;
                                            }
                                            fileOutputStream.write(bArr, 0, read);
                                        }
                                        openInputStream.close();
                                        fileOutputStream.close();
                                        i2++;
                                    }
                                }
                            } catch (java.lang.Exception unused) {
                            }
                        } catch (java.lang.Exception unused2) {
                            i = i2;
                            if (cursor != null) {
                                cursor.close();
                            }
                            return i;
                        }
                    }
                    return i2;
                } catch (java.lang.Exception unused3) {
                    cursor = query;
                } catch (java.lang.Throwable th) {
                    th = th;
                    cursor = query;
                    if (cursor != null) {
                        cursor.close();
                    }
                    throw th;
                }
            } catch (java.lang.Throwable th2) {
                th = th2;
            }
        } catch (java.lang.Exception unused4) {
        }
    }

    /* JADX INFO: Access modifiers changed from: package-private */
    public static java.io.File unique(java.io.File file, java.lang.String str) {
        java.io.File file2 = new java.io.File(file, str);
        if (file2.exists()) {
            java.lang.String baseName = baseName(str);
            java.lang.String ext = ext(str);
            for (int i = 2; i < 1000; i++) {
                java.lang.StringBuilder sb = new java.lang.StringBuilder();
                sb.append(baseName);
                sb.append(" (");
                sb.append(i);
                sb.append(")");
                sb.append(ext.isEmpty() ? "" : "." + ext);
                java.io.File file3 = new java.io.File(file, sb.toString());
                if (!file3.exists()) {
                    return file3;
                }
            }
            return new java.io.File(file, java.lang.System.currentTimeMillis() + "-" + str);
        }
        return file2;
    }

    /* JADX INFO: Access modifiers changed from: package-private */
    /* JADX WARN: Can't fix incorrect switch cases order, some code will duplicate */
    /* JADX WARN: Code restructure failed: missing block: B:189:0x0289, code lost:
        if (r9.equals("7z") == false) goto L7;
     */
    /*
        Code decompiled incorrectly, please refer to instructions dump.
        To view partially-correct add '--show-bad-code' argument
    */
    public static int kind(java.io.File r9) {
        /*
            Method dump skipped, instructions count: 944
            To view this dump add '--comments-level debug' option
        */
        throw new UnsupportedOperationException("Method not decompiled: com.jo0sef.flow.S.kind(java.io.File):int");
    }

    /* JADX INFO: Access modifiers changed from: package-private */
    public static boolean platformHost(java.lang.String str) {
        if (str == null) {
            return false;
        }
        java.lang.String lowerCase = str.toLowerCase(java.util.Locale.US);
        java.lang.String[] strArr = {"youtube.com", "youtu.be", "facebook.com", "fb.watch", "fb.com", "instagram.com", "tiktok.com", "twitter.com", "x.com", "t.co"};
        for (int i = 0; i < 10; i++) {
            java.lang.String str2 = strArr[i];
            if (lowerCase.equals(str2)) {
                return true;
            }
            if (lowerCase.endsWith("." + str2)) {
                return true;
            }
        }
        return false;
    }

    /* JADX INFO: Access modifiers changed from: package-private */
    public static long dirSize(java.io.File file) {
        if (file.isFile()) {
            return file.length();
        }
        java.io.File[] listFiles = file.listFiles();
        long j = 0;
        if (listFiles != null) {
            for (java.io.File file2 : listFiles) {
                j += dirSize(file2);
            }
        }
        return j;
    }

    /* JADX INFO: Access modifiers changed from: package-private */
    public static void deleteTree(java.io.File file) {
        java.io.File[] listFiles = file.listFiles();
        if (listFiles != null) {
            for (java.io.File file2 : listFiles) {
                deleteTree(file2);
            }
        }
        file.delete();
    }
}
