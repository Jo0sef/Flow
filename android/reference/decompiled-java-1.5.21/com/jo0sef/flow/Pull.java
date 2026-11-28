package com.jo0sef.flow;
/* JADX INFO: Access modifiers changed from: package-private */
/* compiled from: Common.java */
/* loaded from: classes.dex */
public final class Pull extends android.widget.FrameLayout {
    boolean busy;
    android.view.View follow;
    float lastY;
    final android.widget.ListView lv;
    boolean pulling;
    final java.lang.Runnable refresh;
    final int slop;
    final android.widget.ProgressBar spin;
    float startY;
    final int thr;

    /* JADX INFO: Access modifiers changed from: package-private */
    public com.jo0sef.flow.Pull follow(android.view.View view) {
        this.follow = view;
        return this;
    }

    static android.view.View wrap(android.widget.ListView listView, java.lang.Runnable runnable) {
        return new com.jo0sef.flow.Pull(listView, runnable);
    }

    /* JADX INFO: Access modifiers changed from: package-private */
    public Pull(android.widget.ListView listView, java.lang.Runnable runnable) {
        super(listView.getContext());
        this.lv = listView;
        this.refresh = runnable;
        this.slop = android.view.ViewConfiguration.get(getContext()).getScaledTouchSlop();
        this.thr = com.jo0sef.flow.Ui.dp(80.0f);
        addView(listView, new android.widget.FrameLayout.LayoutParams(-1, -1));
        android.widget.ProgressBar progressBar = new android.widget.ProgressBar(getContext());
        this.spin = progressBar;
        progressBar.setIndeterminate(true);
        progressBar.setIndeterminateTintList(android.content.res.ColorStateList.valueOf(com.jo0sef.flow.S.accent()));
        progressBar.setAlpha(0.0f);
        android.widget.FrameLayout.LayoutParams layoutParams = new android.widget.FrameLayout.LayoutParams(com.jo0sef.flow.Ui.dp(30.0f), com.jo0sef.flow.Ui.dp(30.0f), 49);
        layoutParams.topMargin = com.jo0sef.flow.Ui.dp(8.0f);
        addView(progressBar, layoutParams);
    }

    boolean atTop() {
        if (this.lv.getChildCount() != 0) {
            return this.lv.getFirstVisiblePosition() == 0 && this.lv.getChildAt(0).getTop() >= this.lv.getPaddingTop() - 1;
        }
        return true;
    }

    @Override // android.view.ViewGroup
    public boolean onInterceptTouchEvent(android.view.MotionEvent motionEvent) {
        if (this.busy) {
            return false;
        }
        int actionMasked = motionEvent.getActionMasked();
        if (actionMasked == 0) {
            float y = motionEvent.getY();
            this.lastY = y;
            this.startY = y;
            this.pulling = false;
        } else if (actionMasked == 2 && !this.pulling && atTop() && motionEvent.getY() - this.startY > this.slop && motionEvent.getY() - this.startY > java.lang.Math.abs(0)) {
            this.pulling = true;
            this.startY = motionEvent.getY();
            return true;
        }
        return false;
    }

    @Override // android.view.View
    public boolean onTouchEvent(android.view.MotionEvent motionEvent) {
        int actionMasked = motionEvent.getActionMasked();
        if (actionMasked != 1) {
            if (actionMasked == 2) {
                if (this.pulling) {
                    float min = java.lang.Math.min(java.lang.Math.max(0.0f, motionEvent.getY() - this.startY) * 0.5f, this.thr * 1.3f);
                    this.lv.setTranslationY(min);
                    android.view.View view = this.follow;
                    if (view != null) {
                        view.setTranslationY(min);
                    }
                    this.spin.setTranslationY(0.4f * min);
                    this.spin.setAlpha(java.lang.Math.min(1.0f, min / (this.thr * 0.6f)));
                    return true;
                }
                return true;
            } else if (actionMasked != 3) {
                return true;
            }
        }
        boolean z = this.pulling && motionEvent.getActionMasked() == 1 && this.lv.getTranslationY() >= ((float) this.thr) * 0.5f;
        this.pulling = false;
        if (z) {
            this.busy = true;
            this.lv.animate().translationY(com.jo0sef.flow.Ui.dp(52.0f)).setDuration(150L).start();
            android.view.View view2 = this.follow;
            if (view2 != null) {
                view2.animate().translationY(com.jo0sef.flow.Ui.dp(52.0f)).setDuration(150L).start();
            }
            this.spin.animate().translationY(com.jo0sef.flow.Ui.dp(14.0f)).alpha(1.0f).setDuration(150L).start();
            this.refresh.run();
            postDelayed(new java.lang.Runnable() { // from class: com.jo0sef.flow.Pull$$ExternalSyntheticLambda0
                @Override // java.lang.Runnable
                public final void run() {
                    com.jo0sef.flow.Pull.this.m82lambda$onTouchEvent$0$comjo0sefflowPull();
                }
            }, 900L);
        } else {
            this.lv.animate().translationY(0.0f).setDuration(180L).start();
            android.view.View view3 = this.follow;
            if (view3 != null) {
                view3.animate().translationY(0.0f).setDuration(180L).start();
            }
            this.spin.animate().alpha(0.0f).setDuration(180L).start();
        }
        return true;
    }

    /* JADX INFO: Access modifiers changed from: package-private */
    /* renamed from: lambda$onTouchEvent$0$com-jo0sef-flow-Pull  reason: not valid java name */
    public /* synthetic */ void m82lambda$onTouchEvent$0$comjo0sefflowPull() {
        this.lv.animate().translationY(0.0f).setDuration(200L).start();
        android.view.View view = this.follow;
        if (view != null) {
            view.animate().translationY(0.0f).setDuration(200L).start();
        }
        this.spin.animate().alpha(0.0f).setDuration(200L).start();
        this.busy = false;
    }
}
