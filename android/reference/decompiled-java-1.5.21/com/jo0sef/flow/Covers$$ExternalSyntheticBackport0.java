package com.jo0sef.flow;
/* compiled from: D8$$SyntheticClass */
/* loaded from: classes.dex */
public final /* synthetic */ class Covers$$ExternalSyntheticBackport0 {
    public static /* synthetic */ java.lang.String m(java.lang.CharSequence charSequence, java.lang.Iterable iterable) {
        if (charSequence != null) {
            java.lang.StringBuilder sb = new java.lang.StringBuilder();
            java.util.Iterator it = iterable.iterator();
            if (it.hasNext()) {
                while (true) {
                    sb.append((java.lang.CharSequence) it.next());
                    if (!it.hasNext()) {
                        break;
                    }
                    sb.append(charSequence);
                }
            }
            return sb.toString();
        }
        throw new java.lang.NullPointerException("delimiter");
    }
}
