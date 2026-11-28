package com.jo0sef.flow;
/* JADX INFO: Access modifiers changed from: package-private */
/* compiled from: Common.java */
/* loaded from: classes.dex */
public final class Trash {

    /* JADX INFO: Access modifiers changed from: package-private */
    /* compiled from: Common.java */
    /* loaded from: classes.dex */
    public static class Item {
        long date;
        java.lang.String id;
        java.lang.String name;
        java.lang.String orig;
        long size;

        Item() {
        }

        /* JADX INFO: Access modifiers changed from: package-private */
        public java.io.File file() {
            java.io.File trashDir = com.jo0sef.flow.S.trashDir();
            return new java.io.File(trashDir, this.id + "__" + this.name);
        }
    }

    Trash() {
    }

    /* JADX INFO: Access modifiers changed from: package-private */
    public static java.util.List<com.jo0sef.flow.Trash.Item> items() {
        java.util.ArrayList arrayList = new java.util.ArrayList();
        try {
            org.json.JSONArray jSONArray = new org.json.JSONArray(com.jo0sef.flow.S.sp.getString("trash", "[]"));
            for (int i = 0; i < jSONArray.length(); i++) {
                org.json.JSONObject jSONObject = jSONArray.getJSONObject(i);
                com.jo0sef.flow.Trash.Item item = new com.jo0sef.flow.Trash.Item();
                item.id = jSONObject.getString("id");
                item.name = jSONObject.getString("name");
                item.orig = jSONObject.getString("orig");
                item.date = jSONObject.getLong("date");
                item.size = jSONObject.optLong("size");
                if (item.file().exists()) {
                    arrayList.add(item);
                }
            }
        } catch (java.lang.Exception unused) {
        }
        return arrayList;
    }

    static void save(java.util.List<com.jo0sef.flow.Trash.Item> list) {
        try {
            org.json.JSONArray jSONArray = new org.json.JSONArray();
            for (com.jo0sef.flow.Trash.Item item : list) {
                jSONArray.put(new org.json.JSONObject().put("id", item.id).put("name", item.name).put("orig", item.orig).put("date", item.date).put("size", item.size));
            }
            com.jo0sef.flow.S.sp.edit().putString("trash", jSONArray.toString()).apply();
        } catch (java.lang.Exception unused) {
        }
    }

    /* JADX INFO: Access modifiers changed from: package-private */
    public static boolean put(java.io.File file) {
        com.jo0sef.flow.Trash.Item item = new com.jo0sef.flow.Trash.Item();
        item.id = java.lang.Long.toString(java.lang.System.nanoTime(), 36);
        item.name = file.getName();
        item.orig = file.getAbsolutePath();
        item.date = java.lang.System.currentTimeMillis();
        item.size = com.jo0sef.flow.S.dirSize(file);
        if (file.renameTo(item.file())) {
            java.util.List<com.jo0sef.flow.Trash.Item> items = items();
            items.add(0, item);
            save(items);
            com.jo0sef.flow.Thumbs.clear();
            return true;
        }
        return false;
    }

    /* JADX INFO: Access modifiers changed from: package-private */
    public static java.io.File restore(com.jo0sef.flow.Trash.Item item) {
        java.io.File parentFile = new java.io.File(item.orig).getParentFile();
        if (parentFile == null || !parentFile.exists()) {
            parentFile = com.jo0sef.flow.S.docs();
        }
        parentFile.mkdirs();
        java.io.File unique = com.jo0sef.flow.S.unique(parentFile, item.name);
        item.file().renameTo(unique);
        drop(item);
        return unique;
    }

    static void drop(com.jo0sef.flow.Trash.Item item) {
        java.util.List<com.jo0sef.flow.Trash.Item> items = items();
        int i = 0;
        while (true) {
            if (i >= items.size()) {
                break;
            } else if (items.get(i).id.equals(item.id)) {
                items.remove(i);
                break;
            } else {
                i++;
            }
        }
        save(items);
    }

    /* JADX INFO: Access modifiers changed from: package-private */
    public static void forever(com.jo0sef.flow.Trash.Item item) {
        com.jo0sef.flow.S.deleteTree(item.file());
        drop(item);
    }

    /* JADX INFO: Access modifiers changed from: package-private */
    public static void empty() {
        for (com.jo0sef.flow.Trash.Item item : items()) {
            com.jo0sef.flow.S.deleteTree(item.file());
        }
        save(new java.util.ArrayList());
    }

    /* JADX INFO: Access modifiers changed from: package-private */
    public static void autoPurge() {
        if (com.jo0sef.flow.S.sp.getBoolean("trash30", false)) {
            long currentTimeMillis = java.lang.System.currentTimeMillis() - 2592000000L;
            for (com.jo0sef.flow.Trash.Item item : items()) {
                if (item.date < currentTimeMillis) {
                    forever(item);
                }
            }
        }
    }
}
