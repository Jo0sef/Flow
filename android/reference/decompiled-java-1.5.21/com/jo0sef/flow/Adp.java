package com.jo0sef.flow;
/* JADX INFO: Access modifiers changed from: package-private */
/* compiled from: Common.java */
/* loaded from: classes.dex */
public class Adp<T> extends android.widget.BaseAdapter {
    final com.jo0sef.flow.Adp.Fn<T> fn;
    java.util.List<T> items = new java.util.ArrayList();

    /* JADX INFO: Access modifiers changed from: package-private */
    /* compiled from: Common.java */
    /* loaded from: classes.dex */
    public interface Fn<T> {
        android.view.View get(T t, int i, android.view.View view, android.view.ViewGroup viewGroup);
    }

    @Override // android.widget.Adapter
    public long getItemId(int i) {
        return i;
    }

    /* JADX INFO: Access modifiers changed from: package-private */
    public Adp(com.jo0sef.flow.Adp.Fn<T> fn) {
        this.fn = fn;
    }

    @Override // android.widget.Adapter
    public int getCount() {
        return this.items.size();
    }

    @Override // android.widget.Adapter
    public java.lang.Object getItem(int i) {
        return this.items.get(i);
    }

    @Override // android.widget.Adapter
    public android.view.View getView(int i, android.view.View view, android.view.ViewGroup viewGroup) {
        return this.fn.get(this.items.get(i), i, view, viewGroup);
    }

    /* JADX INFO: Access modifiers changed from: package-private */
    public void set(java.util.List<T> list) {
        this.items = list;
        notifyDataSetChanged();
    }
}
