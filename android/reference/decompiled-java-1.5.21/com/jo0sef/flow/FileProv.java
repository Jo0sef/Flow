package com.jo0sef.flow;
/* loaded from: classes.dex */
public class FileProv extends android.content.ContentProvider {
    static final java.lang.String AUTH = "com.jo0sef.flow.files";

    @Override // android.content.ContentProvider
    public int delete(android.net.Uri uri, java.lang.String str, java.lang.String[] strArr) {
        return 0;
    }

    @Override // android.content.ContentProvider
    public android.net.Uri insert(android.net.Uri uri, android.content.ContentValues contentValues) {
        return null;
    }

    @Override // android.content.ContentProvider
    public int update(android.net.Uri uri, android.content.ContentValues contentValues, java.lang.String str, java.lang.String[] strArr) {
        return 0;
    }

    /* JADX INFO: Access modifiers changed from: package-private */
    public static android.net.Uri uri(java.io.File file) {
        java.lang.String encodeToString = android.util.Base64.encodeToString(file.getAbsolutePath().getBytes(), 11);
        return android.net.Uri.parse("content://com.jo0sef.flow.files/" + encodeToString + "/" + android.net.Uri.encode(file.getName()));
    }

    /* JADX INFO: Access modifiers changed from: package-private */
    public static java.lang.String mime(java.io.File file) {
        java.lang.String mimeTypeFromExtension = android.webkit.MimeTypeMap.getSingleton().getMimeTypeFromExtension(com.jo0sef.flow.S.ext(file.getName()));
        return mimeTypeFromExtension == null ? "application/octet-stream" : mimeTypeFromExtension;
    }

    java.io.File resolve(android.net.Uri uri) throws java.io.FileNotFoundException {
        try {
            java.io.File canonicalFile = new java.io.File(new java.lang.String(android.util.Base64.decode(uri.getPathSegments().get(0), 9))).getCanonicalFile();
            java.lang.String canonicalPath = com.jo0sef.flow.S.docs().getCanonicalPath();
            java.lang.String canonicalPath2 = com.jo0sef.flow.S.ctx.getCacheDir().getCanonicalPath();
            if ((canonicalFile.getPath().startsWith(canonicalPath) || canonicalFile.getPath().startsWith(canonicalPath2)) && canonicalFile.exists()) {
                return canonicalFile;
            }
            throw new java.io.FileNotFoundException();
        } catch (java.io.FileNotFoundException e) {
            throw e;
        } catch (java.lang.Exception unused) {
            throw new java.io.FileNotFoundException();
        }
    }

    @Override // android.content.ContentProvider
    public boolean onCreate() {
        com.jo0sef.flow.S.init(getContext());
        return true;
    }

    @Override // android.content.ContentProvider
    public android.os.ParcelFileDescriptor openFile(android.net.Uri uri, java.lang.String str) throws java.io.FileNotFoundException {
        return android.os.ParcelFileDescriptor.open(resolve(uri), 268435456);
    }

    @Override // android.content.ContentProvider
    public android.database.Cursor query(android.net.Uri uri, java.lang.String[] strArr, java.lang.String str, java.lang.String[] strArr2, java.lang.String str2) {
        try {
            java.io.File resolve = resolve(uri);
            android.database.MatrixCursor matrixCursor = new android.database.MatrixCursor(new java.lang.String[]{"_display_name", "_size"});
            matrixCursor.addRow(new java.lang.Object[]{resolve.getName(), java.lang.Long.valueOf(resolve.length())});
            return matrixCursor;
        } catch (java.lang.Exception unused) {
            return null;
        }
    }

    @Override // android.content.ContentProvider
    public java.lang.String getType(android.net.Uri uri) {
        try {
            return mime(resolve(uri));
        } catch (java.lang.Exception unused) {
            return "application/octet-stream";
        }
    }
}
