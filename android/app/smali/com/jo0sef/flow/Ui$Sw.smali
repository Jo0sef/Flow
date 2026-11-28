.class Lcom/jo0sef/flow/Ui$Sw;
.super Landroid/view/View;
.source "Ui.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/jo0sef/flow/Ui;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x8
    name = "Sw"
.end annotation

.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/jo0sef/flow/Ui$Sw$Ch;
    }
.end annotation


# instance fields
.field cb:Ljava/lang/Runnable;

.field ch:Lcom/jo0sef/flow/Ui$Sw$Ch;

.field k:F

.field on:Z

.field final p:Landroid/graphics/Paint;


# direct methods
.method constructor <init>(Landroid/content/Context;ZLcom/jo0sef/flow/Ui$Sw$Ch;)V
    .locals 1

    .line 161
    invoke-direct {p0, p1}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    .line 158
    new-instance p1, Landroid/graphics/Paint;

    const/4 v0, 0x1

    invoke-direct {p1, v0}, Landroid/graphics/Paint;-><init>(I)V

    iput-object p1, p0, Lcom/jo0sef/flow/Ui$Sw;->p:Landroid/graphics/Paint;

    .line 161
    iput-boolean p2, p0, Lcom/jo0sef/flow/Ui$Sw;->on:Z

    if-eqz p2, :cond_0

    const/high16 p1, 0x3f800000    # 1.0f

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    :goto_0
    iput p1, p0, Lcom/jo0sef/flow/Ui$Sw;->k:F

    iput-object p3, p0, Lcom/jo0sef/flow/Ui$Sw;->ch:Lcom/jo0sef/flow/Ui$Sw$Ch;

    new-instance p1, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 p2, 0x424c0000    # 51.0f

    invoke-static {p2}, Lcom/jo0sef/flow/Ui;->dp(F)I

    move-result p2

    const/high16 v0, 0x41f80000    # 31.0f

    invoke-static {v0}, Lcom/jo0sef/flow/Ui;->dp(F)I

    move-result v0

    invoke-direct {p1, p2, v0}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {p0, p1}, Lcom/jo0sef/flow/Ui$Sw;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 162
    new-instance p1, Lcom/jo0sef/flow/Ui$Sw$$ExternalSyntheticLambda0;

    invoke-direct {p1, p0, p3}, Lcom/jo0sef/flow/Ui$Sw$$ExternalSyntheticLambda0;-><init>(Lcom/jo0sef/flow/Ui$Sw;Lcom/jo0sef/flow/Ui$Sw$Ch;)V

    invoke-virtual {p0, p1}, Lcom/jo0sef/flow/Ui$Sw;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    return-void
.end method


# virtual methods
.method synthetic lambda$new$0$com-jo0sef-flow-Ui$Sw(Landroid/animation/ValueAnimator;)V
    .locals 0

    .line 162
    invoke-virtual {p1}, Landroid/animation/ValueAnimator;->getAnimatedValue()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/Float;

    invoke-virtual {p1}, Ljava/lang/Float;->floatValue()F

    move-result p1

    iput p1, p0, Lcom/jo0sef/flow/Ui$Sw;->k:F

    invoke-virtual {p0}, Lcom/jo0sef/flow/Ui$Sw;->invalidate()V

    return-void
.end method

.method synthetic lambda$new$1$com-jo0sef-flow-Ui$Sw(Lcom/jo0sef/flow/Ui$Sw$Ch;Landroid/view/View;)V
    .locals 4

    .line 162
    iget-boolean p2, p0, Lcom/jo0sef/flow/Ui$Sw;->on:Z

    const/4 v0, 0x1

    xor-int/2addr p2, v0

    iput-boolean p2, p0, Lcom/jo0sef/flow/Ui$Sw;->on:Z

    const/4 v1, 0x2

    new-array v1, v1, [F

    const/4 v2, 0x0

    iget v3, p0, Lcom/jo0sef/flow/Ui$Sw;->k:F

    aput v3, v1, v2

    if-eqz p2, :cond_0

    const/high16 p2, 0x3f800000    # 1.0f

    goto :goto_0

    :cond_0
    const/4 p2, 0x0

    :goto_0
    aput p2, v1, v0

    invoke-static {v1}, Landroid/animation/ValueAnimator;->ofFloat([F)Landroid/animation/ValueAnimator;

    move-result-object p2

    const-wide/16 v0, 0xa0

    invoke-virtual {p2, v0, v1}, Landroid/animation/ValueAnimator;->setDuration(J)Landroid/animation/ValueAnimator;

    new-instance v0, Lcom/jo0sef/flow/Ui$Sw$$ExternalSyntheticLambda1;

    invoke-direct {v0, p0}, Lcom/jo0sef/flow/Ui$Sw$$ExternalSyntheticLambda1;-><init>(Lcom/jo0sef/flow/Ui$Sw;)V

    invoke-virtual {p2, v0}, Landroid/animation/ValueAnimator;->addUpdateListener(Landroid/animation/ValueAnimator$AnimatorUpdateListener;)V

    invoke-virtual {p2}, Landroid/animation/ValueAnimator;->start()V

    if-eqz p1, :cond_1

    iget-boolean p2, p0, Lcom/jo0sef/flow/Ui$Sw;->on:Z

    invoke-interface {p1, p2}, Lcom/jo0sef/flow/Ui$Sw$Ch;->on(Z)V

    :cond_1
    return-void
.end method

.method protected onDraw(Landroid/graphics/Canvas;)V
    .locals 12

    .line 164
    invoke-virtual {p0}, Lcom/jo0sef/flow/Ui$Sw;->getWidth()I

    move-result v0

    int-to-float v0, v0

    invoke-virtual {p0}, Lcom/jo0sef/flow/Ui$Sw;->getHeight()I

    move-result v1

    int-to-float v9, v1

    .line 165
    invoke-static {}, Lcom/jo0sef/flow/S;->light()Z

    move-result v1

    if-eqz v1, :cond_0

    const v1, 0x33787880

    goto :goto_0

    :cond_0
    const v1, 0x66787880

    .line 166
    :goto_0
    iget-object v2, p0, Lcom/jo0sef/flow/Ui$Sw;->p:Landroid/graphics/Paint;

    new-instance v3, Landroid/animation/ArgbEvaluator;

    invoke-direct {v3}, Landroid/animation/ArgbEvaluator;-><init>()V

    iget v4, p0, Lcom/jo0sef/flow/Ui$Sw;->k:F

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    const v5, -0xcf2ea8

    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    invoke-virtual {v3, v4, v1, v5}, Landroid/animation/ArgbEvaluator;->evaluate(FLjava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Integer;

    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result v1

    invoke-virtual {v2, v1}, Landroid/graphics/Paint;->setColor(I)V

    const/4 v2, 0x0

    const/4 v3, 0x0

    const/high16 v10, 0x40000000    # 2.0f

    div-float v11, v9, v10

    iget-object v8, p0, Lcom/jo0sef/flow/Ui$Sw;->p:Landroid/graphics/Paint;

    move-object v1, p1

    move v4, v0

    move v5, v9

    move v6, v11

    move v7, v11

    invoke-virtual/range {v1 .. v8}, Landroid/graphics/Canvas;->drawRoundRect(FFFFFFLandroid/graphics/Paint;)V

    .line 167
    invoke-static {v10}, Lcom/jo0sef/flow/Ui;->dp(F)I

    move-result v1

    int-to-float v1, v1

    sub-float v1, v11, v1

    sub-float/2addr v0, v9

    iget v2, p0, Lcom/jo0sef/flow/Ui$Sw;->k:F

    mul-float/2addr v0, v2

    add-float/2addr v0, v11

    iget-object v2, p0, Lcom/jo0sef/flow/Ui$Sw;->p:Landroid/graphics/Paint;

    const/high16 v3, 0x33000000

    invoke-virtual {v2, v3}, Landroid/graphics/Paint;->setColor(I)V

    const/high16 v2, 0x3f800000    # 1.0f

    invoke-static {v2}, Lcom/jo0sef/flow/Ui;->dp(F)I

    move-result v2

    int-to-float v2, v2

    add-float/2addr v2, v11

    iget-object v3, p0, Lcom/jo0sef/flow/Ui$Sw;->p:Landroid/graphics/Paint;

    invoke-virtual {p1, v0, v2, v1, v3}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    iget-object v2, p0, Lcom/jo0sef/flow/Ui$Sw;->p:Landroid/graphics/Paint;

    const/4 v3, -0x1

    invoke-virtual {v2, v3}, Landroid/graphics/Paint;->setColor(I)V

    iget-object v2, p0, Lcom/jo0sef/flow/Ui$Sw;->p:Landroid/graphics/Paint;

    invoke-virtual {p1, v0, v11, v1, v2}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    return-void
.end method
