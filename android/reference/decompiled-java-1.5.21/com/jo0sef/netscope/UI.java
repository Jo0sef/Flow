package com.jo0sef.netscope;
/* loaded from: classes.dex */
public class UI {
    static final int[] ACCENTS = {-16087809, -4236558, -13577896, -24822, -53931, -47814, -10742, -16718337, -7434605};
    static final java.lang.String[] ACCENT_NAMES = {"Ocean", "Violet", "Mint", "Sunset", "Rose", "Crimson", "Gold", "Cyber", "Graphite"};
    static int accent = -16087809;
    static boolean dark = true;
    static float dens = 3.0f;

    /* JADX INFO: Access modifiers changed from: package-private */
    public static int dp(float f) {
        return java.lang.Math.round(f * dens);
    }

    /* JADX INFO: Access modifiers changed from: package-private */
    public static int bg() {
        return dark ? -16777216 : -1;
    }

    /* JADX INFO: Access modifiers changed from: package-private */
    public static int fg() {
        return dark ? -1 : -16777216;
    }

    /* JADX INFO: Access modifiers changed from: package-private */
    public static int fg2() {
        return dark ? -1711276033 : -1728053248;
    }

    /* JADX INFO: Access modifiers changed from: package-private */
    public static int fg3() {
        return dark ? 1728053247 : 1711276032;
    }

    /* JADX INFO: Access modifiers changed from: package-private */
    public static android.graphics.drawable.GradientDrawable round(int i, int i2, float f) {
        android.graphics.drawable.GradientDrawable gradientDrawable = new android.graphics.drawable.GradientDrawable();
        gradientDrawable.setColor(i);
        gradientDrawable.setCornerRadius(dp(f));
        if (i2 != 0) {
            gradientDrawable.setStroke(dp(1.0f), i2);
        }
        return gradientDrawable;
    }

    /* JADX INFO: Access modifiers changed from: package-private */
    public static android.widget.LinearLayout card(android.content.Context context) {
        android.widget.LinearLayout linearLayout = new android.widget.LinearLayout(context);
        linearLayout.setOrientation(1);
        boolean z = dark;
        linearLayout.setBackground(round(z ? 486539263 : 218103808, z ? 788529151 : 570425344, 22.0f));
        linearLayout.setPadding(dp(16.0f), dp(14.0f), dp(16.0f), dp(14.0f));
        return linearLayout;
    }

    /* JADX INFO: Access modifiers changed from: package-private */
    public static android.widget.LinearLayout.LayoutParams lp(int i, int i2, int i3, int i4, int i5, int i6) {
        android.widget.LinearLayout.LayoutParams layoutParams = new android.widget.LinearLayout.LayoutParams(i, i2);
        layoutParams.setMargins(dp(i3), dp(i4), dp(i5), dp(i6));
        return layoutParams;
    }

    /* JADX INFO: Access modifiers changed from: package-private */
    public static android.widget.TextView text(android.content.Context context, java.lang.String str, float f, boolean z, int i) {
        android.widget.TextView textView = new android.widget.TextView(context);
        textView.setText(com.jo0sef.netscope.I18n.t(str));
        textView.setTextSize(f);
        textView.setTextColor(i);
        if (z) {
            textView.setTypeface(android.graphics.Typeface.DEFAULT_BOLD);
        }
        return textView;
    }

    /* JADX INFO: Access modifiers changed from: package-private */
    public static android.widget.TextView button(android.content.Context context, java.lang.String str, android.view.View.OnClickListener onClickListener) {
        android.widget.TextView textView = new android.widget.TextView(context);
        textView.setText(com.jo0sef.netscope.I18n.t(str));
        textView.setTextSize(16.0f);
        textView.setTextColor(-1);
        textView.setTypeface(android.graphics.Typeface.DEFAULT_BOLD);
        textView.setGravity(17);
        textView.setBackground(round(accent, 0, 16.0f));
        textView.setPadding(dp(12.0f), 0, dp(12.0f), 0);
        textView.setOnClickListener(onClickListener);
        return textView;
    }

    /* JADX INFO: Access modifiers changed from: package-private */
    /* loaded from: classes.dex */
    public static class Seg extends android.widget.LinearLayout {
        com.jo0sef.netscope.UI.Seg.OnSel cb;
        int sel;
        android.widget.TextView[] tabs;

        /* loaded from: classes.dex */
        interface OnSel {
            void sel(int i);
        }

        /* JADX INFO: Access modifiers changed from: package-private */
        public Seg(android.content.Context context, java.lang.String[] strArr, int i, boolean z, com.jo0sef.netscope.UI.Seg.OnSel onSel) {
            super(context);
            this.cb = onSel;
            setOrientation(0);
            setBackground(com.jo0sef.netscope.UI.round(com.jo0sef.netscope.UI.dark ? 587202559 : 335544320, 0, 10.0f));
            setPadding(com.jo0sef.netscope.UI.dp(2.0f), com.jo0sef.netscope.UI.dp(2.0f), com.jo0sef.netscope.UI.dp(2.0f), com.jo0sef.netscope.UI.dp(2.0f));
            this.tabs = new android.widget.TextView[strArr.length];
            for (final int i2 = 0; i2 < strArr.length; i2++) {
                android.widget.TextView textView = new android.widget.TextView(context);
                textView.setText(z ? com.jo0sef.netscope.I18n.t(strArr[i2]) : strArr[i2]);
                textView.setGravity(17);
                textView.setTextSize(14.0f);
                textView.setTypeface(android.graphics.Typeface.DEFAULT_BOLD);
                textView.setPadding(0, com.jo0sef.netscope.UI.dp(8.0f), 0, com.jo0sef.netscope.UI.dp(8.0f));
                textView.setOnClickListener(new android.view.View.OnClickListener() { // from class: com.jo0sef.netscope.UI$Seg$$ExternalSyntheticLambda0
                    @Override // android.view.View.OnClickListener
                    public final void onClick(android.view.View view) {
                        com.jo0sef.netscope.UI.Seg.this.m188lambda$new$0$comjo0sefnetscopeUI$Seg(i2, view);
                    }
                });
                addView(textView, new android.widget.LinearLayout.LayoutParams(0, -2, 1.0f));
                this.tabs[i2] = textView;
            }
            select(i);
        }

        /* JADX INFO: Access modifiers changed from: package-private */
        /* renamed from: lambda$new$0$com-jo0sef-netscope-UI$Seg  reason: not valid java name */
        public /* synthetic */ void m188lambda$new$0$comjo0sefnetscopeUI$Seg(int i, android.view.View view) {
            select(i);
            com.jo0sef.netscope.UI.Seg.OnSel onSel = this.cb;
            if (onSel != null) {
                onSel.sel(i);
            }
        }

        void select(int i) {
            android.graphics.drawable.GradientDrawable gradientDrawable;
            this.sel = i;
            int i2 = 0;
            while (true) {
                android.widget.TextView[] textViewArr = this.tabs;
                if (i2 >= textViewArr.length) {
                    return;
                }
                textViewArr[i2].setTextColor(i2 == i ? com.jo0sef.netscope.UI.dark ? -1 : -16777216 : com.jo0sef.netscope.UI.fg2());
                android.widget.TextView textView = this.tabs[i2];
                if (i2 == i) {
                    gradientDrawable = com.jo0sef.netscope.UI.round(com.jo0sef.netscope.UI.dark ? 1157627903 : 872415231, 0, 8.0f);
                } else {
                    gradientDrawable = null;
                }
                textView.setBackground(gradientDrawable);
                if (i2 == i && !com.jo0sef.netscope.UI.dark) {
                    this.tabs[i2].setBackground(com.jo0sef.netscope.UI.round(-1, 570425344, 8.0f));
                }
                i2++;
            }
        }
    }

    /* loaded from: classes.dex */
    static class Gauge extends android.view.View {
        java.lang.String main;
        android.graphics.Paint p;
        java.lang.String sub;
        double value;

        /* JADX INFO: Access modifiers changed from: package-private */
        public Gauge(android.content.Context context) {
            super(context);
            this.main = "0";
            this.sub = "";
            this.p = new android.graphics.Paint(1);
        }

        /* JADX INFO: Access modifiers changed from: package-private */
        public void set(double d, java.lang.String str) {
            java.lang.String format;
            this.value = d;
            if (d < 10.0d) {
                format = java.lang.String.format(java.util.Locale.US, "%.2f", java.lang.Double.valueOf(d));
            } else {
                format = d < 100.0d ? java.lang.String.format(java.util.Locale.US, "%.1f", java.lang.Double.valueOf(d)) : java.lang.String.format(java.util.Locale.US, "%.0f", java.lang.Double.valueOf(d));
            }
            this.main = format;
            this.sub = com.jo0sef.netscope.I18n.t(str);
            invalidate();
        }

        void setSub(java.lang.String str) {
            this.sub = com.jo0sef.netscope.I18n.t(str);
            invalidate();
        }

        @Override // android.view.View
        protected void onDraw(android.graphics.Canvas canvas) {
            float width = getWidth();
            float height = getHeight();
            float min = (java.lang.Math.min(width, height) / 2.0f) - com.jo0sef.netscope.UI.dp(14.0f);
            float f = width / 2.0f;
            float f2 = height / 2.0f;
            android.graphics.RectF rectF = new android.graphics.RectF(f - min, f2 - min, f + min, min + f2);
            this.p.setStyle(android.graphics.Paint.Style.STROKE);
            this.p.setStrokeWidth(com.jo0sef.netscope.UI.dp(14.0f));
            this.p.setStrokeCap(android.graphics.Paint.Cap.ROUND);
            this.p.setColor(com.jo0sef.netscope.UI.dark ? 587202559 : 436207616);
            canvas.drawArc(rectF, 135.0f, 270.0f, false, this.p);
            double min2 = java.lang.Math.min(1.0d, java.lang.Math.log10(this.value + 1.0d) / java.lang.Math.log10(1001.0d));
            if (min2 > 0.003d) {
                this.p.setColor(com.jo0sef.netscope.UI.accent);
                canvas.drawArc(rectF, 135.0f, (float) (min2 * 270.0d), false, this.p);
            }
            this.p.setStyle(android.graphics.Paint.Style.FILL);
            this.p.setTextAlign(android.graphics.Paint.Align.CENTER);
            this.p.setColor(com.jo0sef.netscope.UI.fg());
            this.p.setTypeface(android.graphics.Typeface.DEFAULT_BOLD);
            this.p.setTextSize(com.jo0sef.netscope.UI.dp(48.0f));
            canvas.drawText(this.main, f, com.jo0sef.netscope.UI.dp(8.0f) + f2, this.p);
            this.p.setColor(com.jo0sef.netscope.UI.fg2());
            this.p.setTypeface(android.graphics.Typeface.DEFAULT);
            this.p.setTextSize(com.jo0sef.netscope.UI.dp(15.0f));
            canvas.drawText(this.sub, f, f2 + com.jo0sef.netscope.UI.dp(34.0f), this.p);
        }
    }
}
