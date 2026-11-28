package com.jo0sef.flow;
/* JADX INFO: Access modifiers changed from: package-private */
/* loaded from: classes.dex */
public final class Covers {
    static final java.util.Set<java.lang.String> STOP = new java.util.HashSet(java.util.Arrays.asList("the", "feat", "ft", "and", "with", "mp3", "m4a", "official", "audio", "video", "lyrics", "lyric", "من", "في"));

    /* JADX INFO: Access modifiers changed from: package-private */
    /* loaded from: classes.dex */
    public static class Job {
        volatile boolean cancel;
        volatile java.lang.String current = "";
        volatile int done;
        volatile int found;
        volatile int total;
    }

    Covers() {
    }

    /* JADX INFO: Access modifiers changed from: package-private */
    public static java.io.File sidecar(java.lang.String str) {
        if (str.startsWith(com.jo0sef.flow.S.docs().getAbsolutePath())) {
            str = str.substring(com.jo0sef.flow.S.docs().getAbsolutePath().length() + 1);
        }
        java.lang.String encodeToString = android.util.Base64.encodeToString(str.getBytes(), 11);
        if (encodeToString.length() > 100) {
            encodeToString = encodeToString.substring(encodeToString.length() - 100);
        }
        java.io.File thumbDir = com.jo0sef.flow.S.thumbDir();
        return new java.io.File(thumbDir, encodeToString + ".jpg");
    }

    /* JADX INFO: Access modifiers changed from: package-private */
    public static void saveSidecar(java.lang.String str, byte[] bArr) {
        try {
            java.io.FileOutputStream fileOutputStream = new java.io.FileOutputStream(sidecar(str));
            fileOutputStream.write(bArr);
            fileOutputStream.close();
        } catch (java.lang.Exception unused) {
        }
    }

    static byte[] embedded(java.lang.String str) {
        android.media.MediaMetadataRetriever mediaMetadataRetriever = new android.media.MediaMetadataRetriever();
        try {
            try {
                mediaMetadataRetriever.setDataSource(str);
                byte[] embeddedPicture = mediaMetadataRetriever.getEmbeddedPicture();
                try {
                    mediaMetadataRetriever.release();
                } catch (java.lang.Exception unused) {
                }
                return embeddedPicture;
            } catch (java.lang.Exception unused2) {
                return null;
            }
        } catch (java.lang.Exception unused3) {
            mediaMetadataRetriever.release();
            return null;
        } catch (java.lang.Throwable th) {
            try {
                mediaMetadataRetriever.release();
            } catch (java.lang.Exception unused4) {
            }
            throw th;
        }
    }

    /* JADX INFO: Access modifiers changed from: package-private */
    public static android.graphics.Bitmap decode(byte[] bArr, int i) {
        if (bArr == null || bArr.length == 0) {
            return null;
        }
        android.graphics.BitmapFactory.Options options = new android.graphics.BitmapFactory.Options();
        int i2 = 1;
        options.inJustDecodeBounds = true;
        android.graphics.BitmapFactory.decodeByteArray(bArr, 0, bArr.length, options);
        while (true) {
            int i3 = i2 * 2;
            if (options.outWidth / i3 < i || options.outHeight / i3 < i) {
                break;
            }
            i2 = i3;
        }
        android.graphics.BitmapFactory.Options options2 = new android.graphics.BitmapFactory.Options();
        options2.inSampleSize = i2;
        return android.graphics.BitmapFactory.decodeByteArray(bArr, 0, bArr.length, options2);
    }

    /* JADX INFO: Access modifiers changed from: package-private */
    public static android.graphics.Bitmap load(java.lang.String str, int i) {
        android.graphics.Bitmap decodeFile;
        java.io.File sidecar = sidecar(str);
        return (!sidecar.exists() || (decodeFile = android.graphics.BitmapFactory.decodeFile(sidecar.getAbsolutePath())) == null) ? decode(embedded(str), i) : decodeFile;
    }

    /* JADX INFO: Access modifiers changed from: package-private */
    public static boolean has(java.lang.String str) {
        return sidecar(str).exists() || embedded(str) != null;
    }

    /* JADX INFO: Access modifiers changed from: package-private */
    public static byte[] get(java.lang.String str, int[] iArr) {
        try {
            java.net.HttpURLConnection httpURLConnection = (java.net.HttpURLConnection) new java.net.URL(str).openConnection();
            httpURLConnection.setConnectTimeout(10000);
            httpURLConnection.setReadTimeout(15000);
            httpURLConnection.setRequestProperty("User-Agent", "Mozilla/5.0 (Linux; Android 13; Pixel 7) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/120.0.0.0 Mobile Safari/537.36");
            int responseCode = httpURLConnection.getResponseCode();
            if (iArr != null) {
                iArr[0] = responseCode;
            }
            if (responseCode != 200) {
                httpURLConnection.disconnect();
                return null;
            }
            java.io.InputStream inputStream = httpURLConnection.getInputStream();
            java.io.ByteArrayOutputStream byteArrayOutputStream = new java.io.ByteArrayOutputStream();
            byte[] bArr = new byte[16384];
            do {
                int read = inputStream.read(bArr);
                if (read <= 0) {
                    break;
                }
                byteArrayOutputStream.write(bArr, 0, read);
            } while (byteArrayOutputStream.size() <= 8388608);
            inputStream.close();
            return byteArrayOutputStream.toByteArray();
        } catch (java.lang.Exception unused) {
            return null;
        }
    }

    /* JADX INFO: Access modifiers changed from: package-private */
    public static byte[] fetchJpeg(java.lang.String str, int i) {
        android.graphics.Bitmap decode = decode(get(str, null), i);
        if (decode == null || decode.getWidth() < 100) {
            return null;
        }
        int width = decode.getWidth();
        int height = decode.getHeight();
        int max = java.lang.Math.max(width, height);
        if (max > i) {
            decode = android.graphics.Bitmap.createScaledBitmap(decode, (width * i) / max, (height * i) / max, true);
        }
        java.io.ByteArrayOutputStream byteArrayOutputStream = new java.io.ByteArrayOutputStream();
        decode.compress(android.graphics.Bitmap.CompressFormat.JPEG, 88, byteArrayOutputStream);
        return byteArrayOutputStream.toByteArray();
    }

    static boolean isAr(java.lang.String str) {
        for (int i = 0; i < str.length(); i++) {
            char charAt = str.charAt(i);
            if (charAt >= 1536 && charAt <= 1791) {
                return true;
            }
        }
        return false;
    }

    static java.lang.String norm(java.lang.String str) {
        return java.text.Normalizer.normalize(str, java.text.Normalizer.Form.NFD).replaceAll("\\p{Mn}", "").toLowerCase().replace((char) 1571, (char) 1575).replace((char) 1573, (char) 1575).replace((char) 1570, (char) 1575).replace((char) 1649, (char) 1575).replace((char) 1609, (char) 1610).replace((char) 1577, (char) 1607).replace("ـ", "").replace((char) 1572, (char) 1608).replace((char) 1574, (char) 1610);
    }

    static java.util.List<java.lang.String> tokens(java.lang.String str) {
        java.lang.String[] split;
        java.util.ArrayList arrayList = new java.util.ArrayList();
        for (java.lang.String str2 : norm(str).split("[^\\p{L}\\p{N}]+")) {
            if (str2.length() >= 2 && !STOP.contains(str2)) {
                arrayList.add(str2);
            }
        }
        return arrayList;
    }

    static java.lang.String cleanName(java.lang.String str) {
        java.lang.String cleanTitle = com.jo0sef.flow.S.cleanTitle(com.jo0sef.flow.S.baseName(str));
        java.lang.String[] strArr = {"\\[[^\\]]*\\]", "\\([^)]*\\)", "(?i)\\b(official|audio|video|lyrics?|music video|clip|hd|hq|mp3|m4a|\\d{2,3} ?k(bps)?)\\b", "كليب|اوديو|أوديو|كلمات"};
        for (int i = 0; i < 4; i++) {
            cleanTitle = java.util.regex.Pattern.compile(strArr[i]).matcher(cleanTitle).replaceAll(" ");
        }
        return cleanTitle.replace('_', ' ').replace('|', ' ').replaceAll("\\s+", " ").trim();
    }

    static double score(java.util.List<java.lang.String> list, java.lang.String str, java.lang.String str2) {
        java.util.List<java.lang.String> list2 = tokens(str);
        java.util.List<java.lang.String> list3 = tokens(str2);
        if (list2.isEmpty() || list3.isEmpty()) {
            return 0.0d;
        }
        java.util.ArrayList<java.lang.String> arrayList = new java.util.ArrayList(list2);
        arrayList.addAll(list3);
        int i = 0;
        int i2 = 0;
        for (java.lang.String str3 : arrayList) {
            if (isAr(str3)) {
                i2++;
            }
        }
        boolean z = i2 * 2 > arrayList.size();
        java.util.HashSet<java.lang.String> hashSet = new java.util.HashSet();
        for (java.lang.String str4 : list) {
            if (isAr(str4) == z) {
                hashSet.add(str4);
            }
        }
        if (hashSet.isEmpty()) {
            return 0.0d;
        }
        int i3 = 0;
        for (java.lang.String str5 : list2) {
            if (hashSet.contains(str5)) {
                i3++;
            }
        }
        int i4 = 0;
        for (java.lang.String str6 : list3) {
            if (hashSet.contains(str6)) {
                i4++;
            }
        }
        if (i3 / list2.size() < 0.99d || i4 == 0) {
            return 0.0d;
        }
        java.util.HashSet hashSet2 = new java.util.HashSet(arrayList);
        for (java.lang.String str7 : hashSet) {
            if (hashSet2.contains(str7)) {
                i++;
            }
        }
        double size = i / hashSet.size();
        if (size < 0.7d) {
            return 0.0d;
        }
        return size;
    }

    static void sleep(long j) {
        try {
            java.lang.Thread.sleep(j);
        } catch (java.lang.Exception unused) {
        }
    }

    /* JADX WARN: Removed duplicated region for block: B:34:0x00a1 A[RETURN] */
    /* JADX WARN: Removed duplicated region for block: B:35:0x00a2  */
    /* JADX WARN: Removed duplicated region for block: B:55:0x011e  */
    /* JADX WARN: Removed duplicated region for block: B:82:? A[RETURN, SYNTHETIC] */
    /*
        Code decompiled incorrectly, please refer to instructions dump.
        To view partially-correct add '--show-bad-code' argument
    */
    static byte[] lookup(java.lang.String r17, java.util.List<java.lang.String> r18, com.jo0sef.flow.Covers.Job r19) {
        /*
            Method dump skipped, instructions count: 291
            To view this dump add '--comments-level debug' option
        */
        throw new UnsupportedOperationException("Method not decompiled: com.jo0sef.flow.Covers.lookup(java.lang.String, java.util.List, com.jo0sef.flow.Covers$Job):byte[]");
    }

    /* JADX INFO: Access modifiers changed from: package-private */
    public static byte[] find(java.lang.String str, com.jo0sef.flow.Covers.Job job) {
        java.lang.String[] split;
        java.lang.String cleanName = cleanName(str);
        java.util.List<java.lang.String> list = tokens(cleanName);
        if (list.size() < 2) {
            return null;
        }
        java.util.ArrayList arrayList = new java.util.ArrayList();
        java.util.ArrayList arrayList2 = new java.util.ArrayList();
        for (java.lang.String str2 : cleanName.split(" ")) {
            java.util.List<java.lang.String> list2 = tokens(str2);
            if (!list2.isEmpty()) {
                (isAr(list2.get(0)) ? arrayList2 : arrayList).add(str2);
            }
        }
        java.util.ArrayList<java.lang.String> arrayList3 = new java.util.ArrayList();
        arrayList3.add(cleanName);
        java.lang.String m = com.jo0sef.flow.Covers$$ExternalSyntheticBackport0.m(" ", arrayList);
        java.lang.String m2 = com.jo0sef.flow.Covers$$ExternalSyntheticBackport0.m(" ", arrayList2);
        if (arrayList.size() >= 2 && !m.equals(cleanName)) {
            arrayList3.add(m);
        }
        if (arrayList2.size() >= 2 && !m2.equals(cleanName)) {
            arrayList3.add(m2);
        }
        for (java.lang.String str3 : arrayList3) {
            if (job.cancel) {
                return null;
            }
            byte[] lookup = lookup(str3, list, job);
            if (lookup != null) {
                return lookup;
            }
        }
        return null;
    }
}
