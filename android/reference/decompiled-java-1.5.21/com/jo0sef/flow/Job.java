package com.jo0sef.flow;
/* JADX INFO: Access modifiers changed from: package-private */
/* compiled from: Dl.java */
/* loaded from: classes.dex */
public final class Job {
    com.jo0sef.flow.Job a;
    volatile boolean cancel;
    long chunk;
    long date;
    java.lang.String err;
    boolean extractAudio;
    org.json.JSONObject fmt;
    volatile long got;
    boolean hidden;
    long knownSize;
    long lastGot;
    java.lang.String name;
    java.lang.String note;
    com.jo0sef.flow.Job parent;
    java.lang.String path;
    volatile double speed;
    volatile int state;
    java.lang.String thumb;
    java.lang.String title;
    long total;
    java.lang.String url;
    com.jo0sef.flow.Job v;
    java.lang.String id = java.util.UUID.randomUUID().toString();
    java.util.Map<java.lang.String, java.lang.String> headers = new java.util.HashMap();

    /* JADX INFO: Access modifiers changed from: package-private */
    public long progress() {
        com.jo0sef.flow.Job job = this.v;
        return job != null ? job.got + this.a.got : this.got;
    }

    /* JADX INFO: Access modifiers changed from: package-private */
    public long size() {
        com.jo0sef.flow.Job job = this.v;
        if (job == null) {
            long j = this.total;
            return j > 0 ? j : this.knownSize;
        }
        long j2 = job.total;
        if (j2 <= 0) {
            j2 = job.knownSize;
        }
        com.jo0sef.flow.Job job2 = this.a;
        long j3 = job2.total;
        if (j3 <= 0) {
            j3 = job2.knownSize;
        }
        return j2 + j3;
    }
}
