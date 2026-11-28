package com.jo0sef.flow;
/* JADX INFO: Access modifiers changed from: package-private */
/* compiled from: Common.java */
/* loaded from: classes.dex */
public final class Actions {
    Actions() {
    }

    /* JADX INFO: Access modifiers changed from: package-private */
    public static void open(android.content.Context context, java.io.File file) {
        int kind = com.jo0sef.flow.S.kind(file);
        if (kind == 2 || kind == 3) {
            com.jo0sef.flow.MainActivity.cur.playFile(file);
        } else if (kind == 1) {
            com.jo0sef.flow.MainActivity.cur.showImage(file);
        } else {
            try {
                android.content.Intent intent = new android.content.Intent("android.intent.action.VIEW");
                intent.setDataAndType(com.jo0sef.flow.FileProv.uri(file), com.jo0sef.flow.FileProv.mime(file));
                intent.addFlags(1);
                context.startActivity(android.content.Intent.createChooser(intent, file.getName()));
            } catch (java.lang.Exception unused) {
                com.jo0sef.flow.Ui.toast(context, com.jo0sef.flow.S.t("Can't open this file"));
            }
        }
    }

    /* JADX INFO: Access modifiers changed from: package-private */
    public static void share(android.content.Context context, java.io.File file) {
        try {
            android.content.Intent intent = new android.content.Intent("android.intent.action.SEND");
            intent.setType(com.jo0sef.flow.FileProv.mime(file));
            intent.putExtra("android.intent.extra.STREAM", com.jo0sef.flow.FileProv.uri(file));
            intent.addFlags(1);
            context.startActivity(android.content.Intent.createChooser(intent, file.getName()));
        } catch (java.lang.Exception unused) {
            com.jo0sef.flow.Ui.toast(context, com.jo0sef.flow.S.t("Could not complete that."));
        }
    }

    /* JADX INFO: Access modifiers changed from: package-private */
    public static void saveToDevice(android.content.Context context, java.io.File file) {
        android.net.Uri uri;
        java.lang.String str;
        try {
            int kind = com.jo0sef.flow.S.kind(file);
            android.content.ContentValues contentValues = new android.content.ContentValues();
            contentValues.put("_display_name", file.getName());
            contentValues.put("mime_type", com.jo0sef.flow.FileProv.mime(file));
            if (android.os.Build.VERSION.SDK_INT < 29) {
                com.jo0sef.flow.Ui.alert(context, com.jo0sef.flow.S.t("Save to device"), com.jo0sef.flow.S.l("Needs Android 10 or newer. Use Share instead.", "محتاج أندرويد 10 أو أحدث. استخدم المشاركة."));
                return;
            }
            if (kind == 2) {
                uri = android.provider.MediaStore.Video.Media.EXTERNAL_CONTENT_URI;
                str = "Movies/Flow";
            } else if (kind == 3) {
                uri = android.provider.MediaStore.Audio.Media.EXTERNAL_CONTENT_URI;
                str = "Music/Flow";
            } else if (kind == 1) {
                uri = android.provider.MediaStore.Images.Media.EXTERNAL_CONTENT_URI;
                str = "Pictures/Flow";
            } else {
                uri = android.provider.MediaStore.Downloads.EXTERNAL_CONTENT_URI;
                str = "Download/Flow";
            }
            contentValues.put("relative_path", str);
            java.io.OutputStream openOutputStream = context.getContentResolver().openOutputStream(context.getContentResolver().insert(uri, contentValues));
            java.io.FileInputStream fileInputStream = new java.io.FileInputStream(file);
            byte[] bArr = new byte[65536];
            while (true) {
                int read = fileInputStream.read(bArr);
                if (read <= 0) {
                    fileInputStream.close();
                    openOutputStream.close();
                    com.jo0sef.flow.Ui.toast(context, com.jo0sef.flow.S.l("Saved to ", "اتحفظ في ") + str);
                    return;
                }
                openOutputStream.write(bArr, 0, read);
            }
        } catch (java.lang.Exception unused) {
            com.jo0sef.flow.Ui.toast(context, com.jo0sef.flow.S.t("Could not complete that."));
        }
    }

    /* JADX INFO: Access modifiers changed from: package-private */
    public static void moveToTrash(final android.content.Context context, final java.io.File file, final java.lang.Runnable runnable) {
        com.jo0sef.flow.Ui.confirm(context, com.jo0sef.flow.S.t("Move to Trash?"), file.getName(), com.jo0sef.flow.S.t("Delete"), new java.lang.Runnable() { // from class: com.jo0sef.flow.Actions$$ExternalSyntheticLambda0
            @Override // java.lang.Runnable
            public final void run() {
                com.jo0sef.flow.Actions.lambda$moveToTrash$0(file, context, runnable);
            }
        });
    }

    /* JADX INFO: Access modifiers changed from: package-private */
    public static /* synthetic */ void lambda$moveToTrash$0(java.io.File file, android.content.Context context, java.lang.Runnable runnable) {
        if (com.jo0sef.flow.Player.active() && com.jo0sef.flow.Player.path.equals(file.getAbsolutePath())) {
            com.jo0sef.flow.MainActivity.cur.stopPlayer();
        }
        if (!com.jo0sef.flow.Trash.put(file)) {
            com.jo0sef.flow.Ui.toast(context, com.jo0sef.flow.S.t("Could not complete that."));
        }
        if (runnable != null) {
            runnable.run();
        }
    }
}
