package com.jo0sef.flow;
/* JADX INFO: Access modifiers changed from: package-private */
/* loaded from: classes.dex */
public final class Ui {
    static float density = 3.0f;

    /* JADX INFO: Access modifiers changed from: package-private */
    /* loaded from: classes.dex */
    public interface Pick {
        void on(int i);
    }

    /* JADX INFO: Access modifiers changed from: package-private */
    /* loaded from: classes.dex */
    public interface Text {
        void on(java.lang.String str);
    }

    Ui() {
    }

    /* JADX INFO: Access modifiers changed from: package-private */
    public static int dp(float f) {
        return java.lang.Math.round(f * density);
    }

    /* JADX INFO: Access modifiers changed from: package-private */
    public static android.widget.TextView tv(android.content.Context context, java.lang.String str, float f, boolean z, int i) {
        android.widget.TextView textView = new android.widget.TextView(context);
        textView.setText(str);
        textView.setTextSize(f);
        textView.setTextColor(i);
        textView.setTypeface(android.graphics.Typeface.DEFAULT, z ? 1 : 0);
        textView.setIncludeFontPadding(false);
        textView.setTextDirection(com.jo0sef.flow.S.isAr() ? 4 : 3);
        return textView;
    }

    /* JADX INFO: Access modifiers changed from: package-private */
    public static android.widget.TextView tv(android.content.Context context, java.lang.String str, float f, boolean z) {
        return tv(context, str, f, z, com.jo0sef.flow.S.text());
    }

    /* JADX INFO: Access modifiers changed from: package-private */
    public static android.graphics.drawable.GradientDrawable rect(int i, float f) {
        android.graphics.drawable.GradientDrawable gradientDrawable = new android.graphics.drawable.GradientDrawable();
        gradientDrawable.setColor(i);
        gradientDrawable.setCornerRadius(dp(f));
        return gradientDrawable;
    }

    /* JADX INFO: Access modifiers changed from: package-private */
    public static void glass(android.view.View view, float f) {
        android.graphics.drawable.GradientDrawable rect = rect(com.jo0sef.flow.S.glassFill(), f);
        android.graphics.drawable.GradientDrawable.Orientation orientation = android.graphics.drawable.GradientDrawable.Orientation.TOP_BOTTOM;
        int[] iArr = new int[2];
        iArr[0] = com.jo0sef.flow.S.light() ? 1728053247 : 587202559;
        iArr[1] = 16777215;
        android.graphics.drawable.GradientDrawable gradientDrawable = new android.graphics.drawable.GradientDrawable(orientation, iArr);
        gradientDrawable.setCornerRadius(dp(f));
        android.graphics.drawable.GradientDrawable gradientDrawable2 = new android.graphics.drawable.GradientDrawable();
        gradientDrawable2.setColor(0);
        gradientDrawable2.setCornerRadius(dp(f));
        gradientDrawable2.setStroke(java.lang.Math.max(1, dp(0.8f)), com.jo0sef.flow.S.glassStroke());
        view.setBackground(new android.graphics.drawable.LayerDrawable(new android.graphics.drawable.Drawable[]{rect, gradientDrawable, gradientDrawable2}));
    }

    /* JADX INFO: Access modifiers changed from: package-private */
    public static int lighten(int i, float f) {
        int red = android.graphics.Color.red(i);
        int green = android.graphics.Color.green(i);
        int blue = android.graphics.Color.blue(i);
        return android.graphics.Color.argb(android.graphics.Color.alpha(i), (int) (red + ((255 - red) * f)), (int) (green + ((255 - green) * f)), (int) (blue + ((255 - blue) * f)));
    }

    /* JADX INFO: Access modifiers changed from: package-private */
    public static void pill(android.view.View view, int i, float f) {
        view.setBackground(rect(i, f));
    }

    /* JADX INFO: Access modifiers changed from: package-private */
    public static android.widget.ImageView icon(android.content.Context context, int i, float f, int i2) {
        android.widget.ImageView imageView = new android.widget.ImageView(context);
        imageView.setImageResource(i);
        imageView.setColorFilter(i2);
        imageView.setScaleType(android.widget.ImageView.ScaleType.FIT_CENTER);
        imageView.setLayoutParams(new android.widget.LinearLayout.LayoutParams(dp(f), dp(f)));
        return imageView;
    }

    /* JADX INFO: Access modifiers changed from: package-private */
    public static android.widget.ImageView iconBtn(android.content.Context context, int i, float f, float f2, int i2, android.view.View.OnClickListener onClickListener) {
        android.widget.ImageView imageView = new android.widget.ImageView(context);
        imageView.setImageResource(i);
        imageView.setColorFilter(i2);
        int dp = dp((f - f2) / 2.0f);
        imageView.setPaddingRelative(dp, dp, dp, dp);
        imageView.setScaleType(android.widget.ImageView.ScaleType.FIT_CENTER);
        imageView.setLayoutParams(new android.widget.LinearLayout.LayoutParams(dp(f), dp(f)));
        imageView.setOnClickListener(onClickListener);
        return imageView;
    }

    static android.view.View space(android.content.Context context, float f, float f2) {
        android.view.View view = new android.view.View(context);
        view.setLayoutParams(new android.widget.LinearLayout.LayoutParams(dp(f), dp(f2)));
        return view;
    }

    /* JADX INFO: Access modifiers changed from: package-private */
    public static android.widget.LinearLayout.LayoutParams lp(int i, int i2) {
        return new android.widget.LinearLayout.LayoutParams(i, i2);
    }

    /* JADX INFO: Access modifiers changed from: package-private */
    public static android.widget.LinearLayout.LayoutParams lpw(float f) {
        return new android.widget.LinearLayout.LayoutParams(0, -2, f);
    }

    /* JADX INFO: Access modifiers changed from: package-private */
    public static android.widget.LinearLayout.LayoutParams margins(android.widget.LinearLayout.LayoutParams layoutParams, float f, float f2, float f3, float f4) {
        layoutParams.setMargins(0, dp(f2), 0, dp(f4));
        layoutParams.setMarginStart(dp(f));
        layoutParams.setMarginEnd(dp(f3));
        return layoutParams;
    }

    /* JADX INFO: Access modifiers changed from: package-private */
    public static android.widget.TextView button(android.content.Context context, java.lang.String str, android.view.View.OnClickListener onClickListener) {
        android.widget.TextView tv = tv(context, str, 16.0f, true, -1);
        tv.setGravity(17);
        android.graphics.drawable.GradientDrawable gradientDrawable = new android.graphics.drawable.GradientDrawable(android.graphics.drawable.GradientDrawable.Orientation.LEFT_RIGHT, new int[]{com.jo0sef.flow.S.accent(), com.jo0sef.flow.S.accent2()});
        gradientDrawable.setCornerRadius(dp(26.0f));
        tv.setBackground(gradientDrawable);
        tv.setPaddingRelative(dp(18.0f), 0, dp(18.0f), 0);
        tv.setMinHeight(dp(52.0f));
        tv.setOnClickListener(onClickListener);
        return tv;
    }

    /* JADX INFO: Access modifiers changed from: package-private */
    public static android.widget.TextView chip(android.content.Context context, java.lang.String str, boolean z, android.view.View.OnClickListener onClickListener) {
        android.widget.TextView tv = tv(context, str, 14.0f, true, z ? -1 : com.jo0sef.flow.S.text());
        tv.setGravity(17);
        if (z) {
            pill(tv, com.jo0sef.flow.S.alpha(com.jo0sef.flow.S.accent(), 0.85f), 18.0f);
        } else {
            glass(tv, 18.0f);
        }
        tv.setPaddingRelative(dp(14.0f), dp(8.0f), dp(14.0f), dp(8.0f));
        tv.setOnClickListener(onClickListener);
        return tv;
    }

    /* JADX INFO: Access modifiers changed from: package-private */
    public static void toast(android.content.Context context, java.lang.String str) {
        android.widget.Toast.makeText(context, str, 0).show();
    }

    /* JADX INFO: Access modifiers changed from: package-private */
    public static android.app.AlertDialog.Builder builder(android.content.Context context) {
        return new android.app.AlertDialog.Builder(context, com.jo0sef.flow.S.light() ? 5 : 4);
    }

    /* JADX INFO: Access modifiers changed from: package-private */
    public static android.app.AlertDialog show(android.app.AlertDialog alertDialog) {
        alertDialog.show();
        try {
            alertDialog.getWindow().getDecorView().setLayoutDirection(com.jo0sef.flow.S.isAr() ? 1 : 0);
        } catch (java.lang.Exception unused) {
        }
        return alertDialog;
    }

    /* JADX INFO: Access modifiers changed from: package-private */
    public static void alert(android.content.Context context, java.lang.String str, java.lang.String str2) {
        show(builder(context).setTitle(str).setMessage(str2).setPositiveButton("OK", (android.content.DialogInterface.OnClickListener) null).create());
    }

    /* JADX INFO: Access modifiers changed from: package-private */
    public static void choose(android.content.Context context, java.lang.String str, java.lang.String[] strArr, final com.jo0sef.flow.Ui.Pick pick) {
        show(builder(context).setTitle(str).setItems(strArr, new android.content.DialogInterface.OnClickListener() { // from class: com.jo0sef.flow.Ui$$ExternalSyntheticLambda2
            @Override // android.content.DialogInterface.OnClickListener
            public final void onClick(android.content.DialogInterface dialogInterface, int i) {
                com.jo0sef.flow.Ui.Pick.this.on(i);
            }
        }).setNegativeButton(com.jo0sef.flow.S.t("Cancel"), (android.content.DialogInterface.OnClickListener) null).create());
    }

    /* JADX INFO: Access modifiers changed from: package-private */
    public static void input(android.content.Context context, java.lang.String str, java.lang.String str2, java.lang.String str3, final com.jo0sef.flow.Ui.Text text) {
        final android.widget.EditText editText = new android.widget.EditText(context);
        editText.setText(str2);
        editText.setSingleLine(true);
        editText.setInputType(1);
        editText.setTextColor(com.jo0sef.flow.S.light() ? -16777216 : -1);
        editText.setSelectAllOnFocus(true);
        android.widget.FrameLayout frameLayout = new android.widget.FrameLayout(context);
        frameLayout.setPaddingRelative(dp(20.0f), dp(8.0f), dp(20.0f), 0);
        frameLayout.addView(editText);
        show(builder(context).setTitle(str).setView(frameLayout).setPositiveButton(str3, new android.content.DialogInterface.OnClickListener() { // from class: com.jo0sef.flow.Ui$$ExternalSyntheticLambda0
            @Override // android.content.DialogInterface.OnClickListener
            public final void onClick(android.content.DialogInterface dialogInterface, int i) {
                com.jo0sef.flow.Ui.Text.this.on(editText.getText().toString().trim());
            }
        }).setNegativeButton(com.jo0sef.flow.S.t("Cancel"), (android.content.DialogInterface.OnClickListener) null).create());
        editText.requestFocus();
    }

    /* JADX INFO: Access modifiers changed from: package-private */
    public static void confirm(android.content.Context context, java.lang.String str, java.lang.String str2, java.lang.String str3, final java.lang.Runnable runnable) {
        show(builder(context).setTitle(str).setMessage(str2).setPositiveButton(str3, new android.content.DialogInterface.OnClickListener() { // from class: com.jo0sef.flow.Ui$$ExternalSyntheticLambda1
            @Override // android.content.DialogInterface.OnClickListener
            public final void onClick(android.content.DialogInterface dialogInterface, int i) {
                runnable.run();
            }
        }).setNegativeButton(com.jo0sef.flow.S.t("Cancel"), (android.content.DialogInterface.OnClickListener) null).create());
    }

    /* JADX INFO: Access modifiers changed from: package-private */
    public static android.app.AlertDialog busy(android.content.Context context, java.lang.String str) {
        android.widget.LinearLayout linearLayout = new android.widget.LinearLayout(context);
        linearLayout.setOrientation(0);
        linearLayout.setGravity(16);
        linearLayout.setPaddingRelative(dp(24.0f), dp(20.0f), dp(24.0f), dp(20.0f));
        linearLayout.addView(new android.widget.ProgressBar(context), new android.widget.LinearLayout.LayoutParams(dp(40.0f), dp(40.0f)));
        android.widget.TextView tv = tv(context, str, 15.0f, false, com.jo0sef.flow.S.light() ? -16777216 : -1);
        tv.setPaddingRelative(dp(16.0f), 0, 0, 0);
        linearLayout.addView(tv);
        return show(builder(context).setView(linearLayout).setCancelable(false).create());
    }

    /* JADX INFO: Access modifiers changed from: package-private */
    /* loaded from: classes.dex */
    public static class Aurora extends android.view.View {
        android.animation.ValueAnimator an;
        android.graphics.LinearGradient base;
        android.graphics.RadialGradient[] g;
        int lh;
        int lw;
        final android.graphics.Paint p;
        long t0;
        static final float[][] POS = {new float[]{0.15f, 0.12f}, new float[]{0.95f, 0.42f}, new float[]{0.1f, 0.78f}, new float[]{0.85f, 0.95f}};
        static final float[][] D = {new float[]{70.0f, 60.0f}, new float[]{-60.0f, -80.0f}, new float[]{80.0f, -50.0f}, new float[]{-70.0f, -60.0f}};

        /* JADX INFO: Access modifiers changed from: package-private */
        public Aurora(android.content.Context context) {
            super(context);
            this.p = new android.graphics.Paint(1);
            this.t0 = java.lang.System.currentTimeMillis();
            this.g = new android.graphics.RadialGradient[4];
        }

        @Override // android.view.View
        protected void onAttachedToWindow() {
            super.onAttachedToWindow();
            if (com.jo0sef.flow.S.mode() == 2) {
                return;
            }
            android.animation.ValueAnimator ofFloat = android.animation.ValueAnimator.ofFloat(0.0f, 1.0f);
            this.an = ofFloat;
            ofFloat.setDuration(1000L);
            this.an.setRepeatCount(-1);
            this.an.addUpdateListener(new android.animation.ValueAnimator.AnimatorUpdateListener() { // from class: com.jo0sef.flow.Ui$Aurora$$ExternalSyntheticLambda0
                @Override // android.animation.ValueAnimator.AnimatorUpdateListener
                public final void onAnimationUpdate(android.animation.ValueAnimator valueAnimator) {
                    com.jo0sef.flow.Ui.Aurora.this.m152lambda$onAttachedToWindow$0$comjo0sefflowUi$Aurora(valueAnimator);
                }
            });
            this.an.start();
        }

        /* JADX INFO: Access modifiers changed from: package-private */
        /* renamed from: lambda$onAttachedToWindow$0$com-jo0sef-flow-Ui$Aurora  reason: not valid java name */
        public /* synthetic */ void m152lambda$onAttachedToWindow$0$comjo0sefflowUi$Aurora(android.animation.ValueAnimator valueAnimator) {
            invalidate();
        }

        @Override // android.view.View
        protected void onDetachedFromWindow() {
            super.onDetachedFromWindow();
            android.animation.ValueAnimator valueAnimator = this.an;
            if (valueAnimator != null) {
                valueAnimator.cancel();
            }
        }

        @Override // android.view.View
        protected void onDraw(android.graphics.Canvas canvas) {
            double d;
            int width = getWidth();
            int height = getHeight();
            if (com.jo0sef.flow.S.black()) {
                canvas.drawColor(-16777216);
                return;
            }
            boolean light = com.jo0sef.flow.S.light();
            int i = 1;
            if (this.g[0] == null || this.lw != width || this.lh != height) {
                this.lw = width;
                this.lh = height;
                this.base = new android.graphics.LinearGradient(0.0f, 0.0f, 0.0f, height, light ? -1643009 : -16250868, light ? -199169 : -16777216, android.graphics.Shader.TileMode.CLAMP);
                android.graphics.Color.colorToHSV(com.jo0sef.flow.S.accent(), r2);
                float[] fArr = {(fArr[0] + 64.8f) % 360.0f, java.lang.Math.max(0.55f, fArr[1]), 1.0f};
                int[] iArr = {com.jo0sef.flow.S.accent(), com.jo0sef.flow.S.accent2(), android.graphics.Color.HSVToColor(fArr), com.jo0sef.flow.S.accent()};
                float f = light ? 0.4f : 0.2f;
                float max = java.lang.Math.max(width, height) * 0.95f;
                int i2 = 0;
                while (i2 < 4) {
                    this.g[i2] = new android.graphics.RadialGradient(0.0f, 0.0f, (i2 == i ? 0.62f : 0.55f) * max * 0.707f * 1.35f, com.jo0sef.flow.S.alpha(iArr[i2], f), com.jo0sef.flow.S.alpha(iArr[i2], 0.0f), android.graphics.Shader.TileMode.CLAMP);
                    i2++;
                    i = 1;
                }
            }
            this.p.setShader(this.base);
            float f2 = width;
            float f3 = height;
            canvas.drawRect(0.0f, 0.0f, f2, f3, this.p);
            long currentTimeMillis = java.lang.System.currentTimeMillis() - this.t0;
            float max2 = java.lang.Math.max(width, height) * 0.95f;
            int i3 = 0;
            for (int i4 = 4; i3 < i4; i4 = 4) {
                double d2 = (currentTimeMillis % ((long) (d * 2.0d))) / (((i3 * 4) + 14) * 1000.0d);
                if (d2 >= 1.0d) {
                    d2 = 2.0d - d2;
                }
                float cos = (float) ((1.0d - java.lang.Math.cos(d2 * 3.141592653589793d)) / 2.0d);
                float[][] fArr2 = POS;
                float[][] fArr3 = D;
                float f4 = (fArr2[i3][0] * f2) + (((fArr3[i3][0] * com.jo0sef.flow.Ui.density) / 2.6f) * cos);
                float f5 = (fArr2[i3][1] * f3) + (((fArr3[i3][1] * com.jo0sef.flow.Ui.density) / 2.6f) * cos);
                float f6 = i3 == 1 ? 0.62f : 0.55f;
                canvas.save();
                canvas.translate(f4, f5);
                this.p.setShader(this.g[i3]);
                canvas.drawCircle(0.0f, 0.0f, f6 * max2 * 0.707f * 1.35f, this.p);
                canvas.restore();
                i3++;
            }
        }
    }

    /* JADX INFO: Access modifiers changed from: package-private */
    /* loaded from: classes.dex */
    public static class Sw extends android.view.View {
        java.lang.Runnable cb;
        com.jo0sef.flow.Ui.Sw.Ch ch;
        float k;
        boolean on;
        final android.graphics.Paint p;

        /* JADX INFO: Access modifiers changed from: package-private */
        /* loaded from: classes.dex */
        public interface Ch {
            void on(boolean z);
        }

        /* JADX INFO: Access modifiers changed from: package-private */
        public Sw(android.content.Context context, boolean z, final com.jo0sef.flow.Ui.Sw.Ch ch) {
            super(context);
            this.p = new android.graphics.Paint(1);
            this.on = z;
            this.k = z ? 1.0f : 0.0f;
            this.ch = ch;
            setLayoutParams(new android.widget.LinearLayout.LayoutParams(com.jo0sef.flow.Ui.dp(51.0f), com.jo0sef.flow.Ui.dp(31.0f)));
            setOnClickListener(new android.view.View.OnClickListener() { // from class: com.jo0sef.flow.Ui$Sw$$ExternalSyntheticLambda0
                @Override // android.view.View.OnClickListener
                public final void onClick(android.view.View view) {
                    com.jo0sef.flow.Ui.Sw.this.m154lambda$new$1$comjo0sefflowUi$Sw(ch, view);
                }
            });
        }

        /* JADX INFO: Access modifiers changed from: package-private */
        /* renamed from: lambda$new$0$com-jo0sef-flow-Ui$Sw  reason: not valid java name */
        public /* synthetic */ void m153lambda$new$0$comjo0sefflowUi$Sw(android.animation.ValueAnimator valueAnimator) {
            this.k = ((java.lang.Float) valueAnimator.getAnimatedValue()).floatValue();
            invalidate();
        }

        /* JADX INFO: Access modifiers changed from: package-private */
        /* renamed from: lambda$new$1$com-jo0sef-flow-Ui$Sw  reason: not valid java name */
        public /* synthetic */ void m154lambda$new$1$comjo0sefflowUi$Sw(com.jo0sef.flow.Ui.Sw.Ch ch, android.view.View view) {
            boolean z = !this.on;
            this.on = z;
            float[] fArr = new float[2];
            fArr[0] = this.k;
            fArr[1] = z ? 1.0f : 0.0f;
            android.animation.ValueAnimator ofFloat = android.animation.ValueAnimator.ofFloat(fArr);
            ofFloat.setDuration(160L);
            ofFloat.addUpdateListener(new android.animation.ValueAnimator.AnimatorUpdateListener() { // from class: com.jo0sef.flow.Ui$Sw$$ExternalSyntheticLambda1
                @Override // android.animation.ValueAnimator.AnimatorUpdateListener
                public final void onAnimationUpdate(android.animation.ValueAnimator valueAnimator) {
                    com.jo0sef.flow.Ui.Sw.this.m153lambda$new$0$comjo0sefflowUi$Sw(valueAnimator);
                }
            });
            ofFloat.start();
            if (ch != null) {
                ch.on(this.on);
            }
        }

        @Override // android.view.View
        protected void onDraw(android.graphics.Canvas canvas) {
            float width = getWidth();
            float height = getHeight();
            this.p.setColor(((java.lang.Integer) new android.animation.ArgbEvaluator().evaluate(this.k, java.lang.Integer.valueOf(com.jo0sef.flow.S.light() ? 863533184 : 1719171200), -13577896)).intValue());
            float f = height / 2.0f;
            canvas.drawRoundRect(0.0f, 0.0f, width, height, f, f, this.p);
            float dp = f - com.jo0sef.flow.Ui.dp(2.0f);
            float f2 = ((width - height) * this.k) + f;
            this.p.setColor(855638016);
            canvas.drawCircle(f2, com.jo0sef.flow.Ui.dp(1.0f) + f, dp, this.p);
            this.p.setColor(-1);
            canvas.drawCircle(f2, f, dp, this.p);
        }
    }

    /* JADX INFO: Access modifiers changed from: package-private */
    public static android.widget.TextView ctr(android.widget.TextView textView) {
        textView.setGravity(17);
        textView.setTextAlignment(4);
        return textView;
    }

    static android.app.Activity act(android.content.Context context) {
        while (context instanceof android.content.ContextWrapper) {
            if (context instanceof android.app.Activity) {
                return (android.app.Activity) context;
            }
            context = ((android.content.ContextWrapper) context).getBaseContext();
        }
        return null;
    }
}
