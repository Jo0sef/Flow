.class final Lcom/jo0sef/flow/Pull;
.super Landroid/widget/FrameLayout;
.source "Common.java"


# instance fields
.field busy:Z

.field follow:Landroid/view/View;

.field lastY:F

.field final lv:Landroid/widget/ListView;

.field pulling:Z

.field final refresh:Ljava/lang/Runnable;

.field final slop:I

.field final spin:Landroid/widget/ProgressBar;

.field startY:F

.field final thr:I


# direct methods
.method constructor <init>(Landroid/widget/ListView;Ljava/lang/Runnable;)V
    .locals 3

    .line 105
    invoke-virtual {p1}, Landroid/widget/ListView;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-direct {p0, v0}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;)V

    iput-object p1, p0, Lcom/jo0sef/flow/Pull;->lv:Landroid/widget/ListView;

    iput-object p2, p0, Lcom/jo0sef/flow/Pull;->refresh:Ljava/lang/Runnable;

    invoke-virtual {p0}, Lcom/jo0sef/flow/Pull;->getContext()Landroid/content/Context;

    move-result-object p2

    invoke-static {p2}, Landroid/view/ViewConfiguration;->get(Landroid/content/Context;)Landroid/view/ViewConfiguration;

    move-result-object p2

    invoke-virtual {p2}, Landroid/view/ViewConfiguration;->getScaledTouchSlop()I

    move-result p2

    iput p2, p0, Lcom/jo0sef/flow/Pull;->slop:I

    const/high16 p2, 0x42a00000    # 80.0f

    invoke-static {p2}, Lcom/jo0sef/flow/Ui;->dp(F)I

    move-result p2

    iput p2, p0, Lcom/jo0sef/flow/Pull;->thr:I

    .line 106
    new-instance p2, Landroid/widget/FrameLayout$LayoutParams;

    const/4 v0, -0x1

    invoke-direct {p2, v0, v0}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    invoke-virtual {p0, p1, p2}, Lcom/jo0sef/flow/Pull;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 107
    new-instance p1, Landroid/widget/ProgressBar;

    invoke-virtual {p0}, Lcom/jo0sef/flow/Pull;->getContext()Landroid/content/Context;

    move-result-object p2

    invoke-direct {p1, p2}, Landroid/widget/ProgressBar;-><init>(Landroid/content/Context;)V

    iput-object p1, p0, Lcom/jo0sef/flow/Pull;->spin:Landroid/widget/ProgressBar;

    const/4 p2, 0x1

    invoke-virtual {p1, p2}, Landroid/widget/ProgressBar;->setIndeterminate(Z)V

    invoke-static {}, Lcom/jo0sef/flow/S;->accent()I

    move-result p2

    invoke-static {p2}, Landroid/content/res/ColorStateList;->valueOf(I)Landroid/content/res/ColorStateList;

    move-result-object p2

    invoke-virtual {p1, p2}, Landroid/widget/ProgressBar;->setIndeterminateTintList(Landroid/content/res/ColorStateList;)V

    const/4 p2, 0x0

    invoke-virtual {p1, p2}, Landroid/widget/ProgressBar;->setAlpha(F)V

    .line 108
    new-instance p2, Landroid/widget/FrameLayout$LayoutParams;

    const/high16 v0, 0x41f00000    # 30.0f

    invoke-static {v0}, Lcom/jo0sef/flow/Ui;->dp(F)I

    move-result v1

    invoke-static {v0}, Lcom/jo0sef/flow/Ui;->dp(F)I

    move-result v0

    const/16 v2, 0x31

    invoke-direct {p2, v1, v0, v2}, Landroid/widget/FrameLayout$LayoutParams;-><init>(III)V

    const/high16 v0, 0x41000000    # 8.0f

    invoke-static {v0}, Lcom/jo0sef/flow/Ui;->dp(F)I

    move-result v0

    iput v0, p2, Landroid/widget/FrameLayout$LayoutParams;->topMargin:I

    invoke-virtual {p0, p1, p2}, Lcom/jo0sef/flow/Pull;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    return-void
.end method

.method static wrap(Landroid/widget/ListView;Ljava/lang/Runnable;)Landroid/view/View;
    .locals 1

    .line 103
    new-instance v0, Lcom/jo0sef/flow/Pull;

    invoke-direct {v0, p0, p1}, Lcom/jo0sef/flow/Pull;-><init>(Landroid/widget/ListView;Ljava/lang/Runnable;)V

    return-object v0
.end method


# virtual methods
.method atTop()Z
    .locals 4

    .line 110
    iget-object v0, p0, Lcom/jo0sef/flow/Pull;->lv:Landroid/widget/ListView;

    invoke-virtual {v0}, Landroid/widget/ListView;->getChildCount()I

    move-result v0

    const/4 v1, 0x1

    if-eqz v0, :cond_1

    iget-object v0, p0, Lcom/jo0sef/flow/Pull;->lv:Landroid/widget/ListView;

    invoke-virtual {v0}, Landroid/widget/ListView;->getFirstVisiblePosition()I

    move-result v0

    const/4 v2, 0x0

    if-nez v0, :cond_0

    iget-object v0, p0, Lcom/jo0sef/flow/Pull;->lv:Landroid/widget/ListView;

    invoke-virtual {v0, v2}, Landroid/widget/ListView;->getChildAt(I)Landroid/view/View;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/View;->getTop()I

    move-result v0

    iget-object v3, p0, Lcom/jo0sef/flow/Pull;->lv:Landroid/widget/ListView;

    invoke-virtual {v3}, Landroid/widget/ListView;->getPaddingTop()I

    move-result v3

    sub-int/2addr v3, v1

    if-lt v0, v3, :cond_0

    goto :goto_0

    :cond_0
    move v1, v2

    :cond_1
    :goto_0
    return v1
.end method

.method follow(Landroid/view/View;)Lcom/jo0sef/flow/Pull;
    .locals 0

    .line 102
    iput-object p1, p0, Lcom/jo0sef/flow/Pull;->follow:Landroid/view/View;

    return-object p0
.end method

.method synthetic lambda$onTouchEvent$0$com-jo0sef-flow-Pull()V
    .locals 4

    .line 125
    iget-object v0, p0, Lcom/jo0sef/flow/Pull;->lv:Landroid/widget/ListView;

    invoke-virtual {v0}, Landroid/widget/ListView;->animate()Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/view/ViewPropertyAnimator;->translationY(F)Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    const-wide/16 v2, 0xc8

    invoke-virtual {v0, v2, v3}, Landroid/view/ViewPropertyAnimator;->setDuration(J)Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/ViewPropertyAnimator;->start()V

    iget-object v0, p0, Lcom/jo0sef/flow/Pull;->follow:Landroid/view/View;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Landroid/view/View;->animate()Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    invoke-virtual {v0, v1}, Landroid/view/ViewPropertyAnimator;->translationY(F)Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    invoke-virtual {v0, v2, v3}, Landroid/view/ViewPropertyAnimator;->setDuration(J)Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/ViewPropertyAnimator;->start()V

    :cond_0
    iget-object v0, p0, Lcom/jo0sef/flow/Pull;->spin:Landroid/widget/ProgressBar;

    invoke-virtual {v0}, Landroid/widget/ProgressBar;->animate()Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    invoke-virtual {v0, v1}, Landroid/view/ViewPropertyAnimator;->alpha(F)Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    invoke-virtual {v0, v2, v3}, Landroid/view/ViewPropertyAnimator;->setDuration(J)Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/ViewPropertyAnimator;->start()V

    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/jo0sef/flow/Pull;->busy:Z

    return-void
.end method

.method public onInterceptTouchEvent(Landroid/view/MotionEvent;)Z
    .locals 3

    .line 112
    iget-boolean v0, p0, Lcom/jo0sef/flow/Pull;->busy:Z

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    return v1

    .line 113
    :cond_0
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getActionMasked()I

    move-result v0

    if-eqz v0, :cond_2

    const/4 v2, 0x2

    if-eq v0, v2, :cond_1

    goto :goto_0

    .line 115
    :cond_1
    iget-boolean v0, p0, Lcom/jo0sef/flow/Pull;->pulling:Z

    if-nez v0, :cond_3

    invoke-virtual {p0}, Lcom/jo0sef/flow/Pull;->atTop()Z

    move-result v0

    if-eqz v0, :cond_3

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getY()F

    move-result v0

    iget v2, p0, Lcom/jo0sef/flow/Pull;->startY:F

    sub-float/2addr v0, v2

    iget v2, p0, Lcom/jo0sef/flow/Pull;->slop:I

    int-to-float v2, v2

    cmpl-float v0, v0, v2

    if-lez v0, :cond_3

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getY()F

    move-result v0

    iget v2, p0, Lcom/jo0sef/flow/Pull;->startY:F

    sub-float/2addr v0, v2

    invoke-static {v1}, Ljava/lang/Math;->abs(I)I

    move-result v2

    int-to-float v2, v2

    cmpl-float v0, v0, v2

    if-lez v0, :cond_3

    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/jo0sef/flow/Pull;->pulling:Z

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getY()F

    move-result p1

    iput p1, p0, Lcom/jo0sef/flow/Pull;->startY:F

    return v0

    .line 114
    :cond_2
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getY()F

    move-result p1

    iput p1, p0, Lcom/jo0sef/flow/Pull;->lastY:F

    iput p1, p0, Lcom/jo0sef/flow/Pull;->startY:F

    iput-boolean v1, p0, Lcom/jo0sef/flow/Pull;->pulling:Z

    :cond_3
    :goto_0
    return v1
.end method

.method public onTouchEvent(Landroid/view/MotionEvent;)Z
    .locals 7

    .line 120
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getActionMasked()I

    move-result v0

    const/high16 v1, 0x3f800000    # 1.0f

    const/high16 v2, 0x3f000000    # 0.5f

    const/4 v3, 0x0

    const/4 v4, 0x1

    if-eq v0, v4, :cond_3

    const/4 v5, 0x2

    if-eq v0, v5, :cond_0

    const/4 v5, 0x3

    if-eq v0, v5, :cond_3

    return v4

    .line 121
    :cond_0
    iget-boolean v0, p0, Lcom/jo0sef/flow/Pull;->pulling:Z

    if-nez v0, :cond_1

    return v4

    :cond_1
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getY()F

    move-result p1

    iget v0, p0, Lcom/jo0sef/flow/Pull;->startY:F

    sub-float/2addr p1, v0

    invoke-static {v3, p1}, Ljava/lang/Math;->max(FF)F

    move-result p1

    mul-float/2addr p1, v2

    iget v0, p0, Lcom/jo0sef/flow/Pull;->thr:I

    int-to-float v0, v0

    const v2, 0x3fa66666    # 1.3f

    mul-float/2addr v0, v2

    invoke-static {p1, v0}, Ljava/lang/Math;->min(FF)F

    move-result p1

    iget-object v0, p0, Lcom/jo0sef/flow/Pull;->lv:Landroid/widget/ListView;

    invoke-virtual {v0, p1}, Landroid/widget/ListView;->setTranslationY(F)V

    iget-object v0, p0, Lcom/jo0sef/flow/Pull;->follow:Landroid/view/View;

    if-eqz v0, :cond_2

    invoke-virtual {v0, p1}, Landroid/view/View;->setTranslationY(F)V

    :cond_2
    iget-object v0, p0, Lcom/jo0sef/flow/Pull;->spin:Landroid/widget/ProgressBar;

    const v2, 0x3ecccccd    # 0.4f

    mul-float/2addr v2, p1

    invoke-virtual {v0, v2}, Landroid/widget/ProgressBar;->setTranslationY(F)V

    iget-object v0, p0, Lcom/jo0sef/flow/Pull;->spin:Landroid/widget/ProgressBar;

    iget v2, p0, Lcom/jo0sef/flow/Pull;->thr:I

    int-to-float v2, v2

    const v3, 0x3f19999a    # 0.6f

    mul-float/2addr v2, v3

    div-float/2addr p1, v2

    invoke-static {v1, p1}, Ljava/lang/Math;->min(FF)F

    move-result p1

    invoke-virtual {v0, p1}, Landroid/widget/ProgressBar;->setAlpha(F)V

    return v4

    .line 123
    :cond_3
    iget-object v0, p0, Lcom/jo0sef/flow/Pull;->lv:Landroid/widget/ListView;

    invoke-virtual {v0}, Landroid/widget/ListView;->getTranslationY()F

    move-result v0

    iget-boolean v5, p0, Lcom/jo0sef/flow/Pull;->pulling:Z

    const/4 v6, 0x0

    if-eqz v5, :cond_4

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getActionMasked()I

    move-result p1

    if-ne p1, v4, :cond_4

    iget p1, p0, Lcom/jo0sef/flow/Pull;->thr:I

    int-to-float p1, p1

    mul-float/2addr p1, v2

    cmpl-float p1, v0, p1

    if-ltz p1, :cond_4

    move p1, v4

    goto :goto_0

    :cond_4
    move p1, v6

    :goto_0
    iput-boolean v6, p0, Lcom/jo0sef/flow/Pull;->pulling:Z

    if-eqz p1, :cond_6

    .line 124
    iput-boolean v4, p0, Lcom/jo0sef/flow/Pull;->busy:Z

    iget-object p1, p0, Lcom/jo0sef/flow/Pull;->lv:Landroid/widget/ListView;

    invoke-virtual {p1}, Landroid/widget/ListView;->animate()Landroid/view/ViewPropertyAnimator;

    move-result-object p1

    const/high16 v0, 0x42500000    # 52.0f

    invoke-static {v0}, Lcom/jo0sef/flow/Ui;->dp(F)I

    move-result v2

    int-to-float v2, v2

    invoke-virtual {p1, v2}, Landroid/view/ViewPropertyAnimator;->translationY(F)Landroid/view/ViewPropertyAnimator;

    move-result-object p1

    const-wide/16 v2, 0x96

    invoke-virtual {p1, v2, v3}, Landroid/view/ViewPropertyAnimator;->setDuration(J)Landroid/view/ViewPropertyAnimator;

    move-result-object p1

    invoke-virtual {p1}, Landroid/view/ViewPropertyAnimator;->start()V

    iget-object p1, p0, Lcom/jo0sef/flow/Pull;->follow:Landroid/view/View;

    if-eqz p1, :cond_5

    invoke-virtual {p1}, Landroid/view/View;->animate()Landroid/view/ViewPropertyAnimator;

    move-result-object p1

    invoke-static {v0}, Lcom/jo0sef/flow/Ui;->dp(F)I

    move-result v0

    int-to-float v0, v0

    invoke-virtual {p1, v0}, Landroid/view/ViewPropertyAnimator;->translationY(F)Landroid/view/ViewPropertyAnimator;

    move-result-object p1

    invoke-virtual {p1, v2, v3}, Landroid/view/ViewPropertyAnimator;->setDuration(J)Landroid/view/ViewPropertyAnimator;

    move-result-object p1

    invoke-virtual {p1}, Landroid/view/ViewPropertyAnimator;->start()V

    :cond_5
    iget-object p1, p0, Lcom/jo0sef/flow/Pull;->spin:Landroid/widget/ProgressBar;

    invoke-virtual {p1}, Landroid/widget/ProgressBar;->animate()Landroid/view/ViewPropertyAnimator;

    move-result-object p1

    const/high16 v0, 0x41600000    # 14.0f

    invoke-static {v0}, Lcom/jo0sef/flow/Ui;->dp(F)I

    move-result v0

    int-to-float v0, v0

    invoke-virtual {p1, v0}, Landroid/view/ViewPropertyAnimator;->translationY(F)Landroid/view/ViewPropertyAnimator;

    move-result-object p1

    invoke-virtual {p1, v1}, Landroid/view/ViewPropertyAnimator;->alpha(F)Landroid/view/ViewPropertyAnimator;

    move-result-object p1

    invoke-virtual {p1, v2, v3}, Landroid/view/ViewPropertyAnimator;->setDuration(J)Landroid/view/ViewPropertyAnimator;

    move-result-object p1

    invoke-virtual {p1}, Landroid/view/ViewPropertyAnimator;->start()V

    iget-object p1, p0, Lcom/jo0sef/flow/Pull;->refresh:Ljava/lang/Runnable;

    invoke-interface {p1}, Ljava/lang/Runnable;->run()V

    .line 125
    new-instance p1, Lcom/jo0sef/flow/Pull$$ExternalSyntheticLambda0;

    invoke-direct {p1, p0}, Lcom/jo0sef/flow/Pull$$ExternalSyntheticLambda0;-><init>(Lcom/jo0sef/flow/Pull;)V

    const-wide/16 v0, 0x384

    invoke-virtual {p0, p1, v0, v1}, Lcom/jo0sef/flow/Pull;->postDelayed(Ljava/lang/Runnable;J)Z

    goto :goto_1

    .line 126
    :cond_6
    iget-object p1, p0, Lcom/jo0sef/flow/Pull;->lv:Landroid/widget/ListView;

    invoke-virtual {p1}, Landroid/widget/ListView;->animate()Landroid/view/ViewPropertyAnimator;

    move-result-object p1

    invoke-virtual {p1, v3}, Landroid/view/ViewPropertyAnimator;->translationY(F)Landroid/view/ViewPropertyAnimator;

    move-result-object p1

    const-wide/16 v0, 0xb4

    invoke-virtual {p1, v0, v1}, Landroid/view/ViewPropertyAnimator;->setDuration(J)Landroid/view/ViewPropertyAnimator;

    move-result-object p1

    invoke-virtual {p1}, Landroid/view/ViewPropertyAnimator;->start()V

    iget-object p1, p0, Lcom/jo0sef/flow/Pull;->follow:Landroid/view/View;

    if-eqz p1, :cond_7

    invoke-virtual {p1}, Landroid/view/View;->animate()Landroid/view/ViewPropertyAnimator;

    move-result-object p1

    invoke-virtual {p1, v3}, Landroid/view/ViewPropertyAnimator;->translationY(F)Landroid/view/ViewPropertyAnimator;

    move-result-object p1

    invoke-virtual {p1, v0, v1}, Landroid/view/ViewPropertyAnimator;->setDuration(J)Landroid/view/ViewPropertyAnimator;

    move-result-object p1

    invoke-virtual {p1}, Landroid/view/ViewPropertyAnimator;->start()V

    :cond_7
    iget-object p1, p0, Lcom/jo0sef/flow/Pull;->spin:Landroid/widget/ProgressBar;

    invoke-virtual {p1}, Landroid/widget/ProgressBar;->animate()Landroid/view/ViewPropertyAnimator;

    move-result-object p1

    invoke-virtual {p1, v3}, Landroid/view/ViewPropertyAnimator;->alpha(F)Landroid/view/ViewPropertyAnimator;

    move-result-object p1

    invoke-virtual {p1, v0, v1}, Landroid/view/ViewPropertyAnimator;->setDuration(J)Landroid/view/ViewPropertyAnimator;

    move-result-object p1

    invoke-virtual {p1}, Landroid/view/ViewPropertyAnimator;->start()V

    :goto_1
    return v4
.end method
