.class Lcom/jo0sef/flow/Ui$Aurora;
.super Landroid/view/View;
.source "Ui.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/jo0sef/flow/Ui;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x8
    name = "Aurora"
.end annotation


# static fields
.field static final D:[[F

.field static final POS:[[F


# instance fields
.field an:Landroid/animation/ValueAnimator;

.field base:Landroid/graphics/LinearGradient;

.field g:[Landroid/graphics/RadialGradient;

.field lh:I

.field lw:I

.field final p:Landroid/graphics/Paint;

.field t0:J


# direct methods
.method static constructor <clinit>()V
    .locals 5

    const/4 v0, 0x2

    new-array v1, v0, [F

    .line 122
    fill-array-data v1, :array_0

    new-array v2, v0, [F

    fill-array-data v2, :array_1

    new-array v3, v0, [F

    fill-array-data v3, :array_2

    new-array v4, v0, [F

    fill-array-data v4, :array_3

    filled-new-array {v1, v2, v3, v4}, [[F

    move-result-object v1

    sput-object v1, Lcom/jo0sef/flow/Ui$Aurora;->POS:[[F

    new-array v1, v0, [F

    .line 123
    fill-array-data v1, :array_4

    new-array v2, v0, [F

    fill-array-data v2, :array_5

    new-array v3, v0, [F

    fill-array-data v3, :array_6

    new-array v0, v0, [F

    fill-array-data v0, :array_7

    filled-new-array {v1, v2, v3, v0}, [[F

    move-result-object v0

    sput-object v0, Lcom/jo0sef/flow/Ui$Aurora;->D:[[F

    return-void

    :array_0
    .array-data 4
        0x3e19999a    # 0.15f
        0x3df5c28f    # 0.12f
    .end array-data

    :array_1
    .array-data 4
        0x3f733333    # 0.95f
        0x3ed70a3d    # 0.42f
    .end array-data

    :array_2
    .array-data 4
        0x3dcccccd    # 0.1f
        0x3f47ae14    # 0.78f
    .end array-data

    :array_3
    .array-data 4
        0x3f59999a    # 0.85f
        0x3f733333    # 0.95f
    .end array-data

    :array_4
    .array-data 4
        0x428c0000    # 70.0f
        0x42700000    # 60.0f
    .end array-data

    :array_5
    .array-data 4
        -0x3d900000    # -60.0f
        -0x3d600000    # -80.0f
    .end array-data

    :array_6
    .array-data 4
        0x42a00000    # 80.0f
        -0x3db80000    # -50.0f
    .end array-data

    :array_7
    .array-data 4
        -0x3d740000    # -70.0f
        -0x3d900000    # -60.0f
    .end array-data
.end method

.method constructor <init>(Landroid/content/Context;)V
    .locals 2

    .line 124
    invoke-direct {p0, p1}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    .line 120
    new-instance p1, Landroid/graphics/Paint;

    const/4 v0, 0x1

    invoke-direct {p1, v0}, Landroid/graphics/Paint;-><init>(I)V

    iput-object p1, p0, Lcom/jo0sef/flow/Ui$Aurora;->p:Landroid/graphics/Paint;

    .line 121
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    iput-wide v0, p0, Lcom/jo0sef/flow/Ui$Aurora;->t0:J

    const/4 p1, 0x4

    new-array p1, p1, [Landroid/graphics/RadialGradient;

    iput-object p1, p0, Lcom/jo0sef/flow/Ui$Aurora;->g:[Landroid/graphics/RadialGradient;

    return-void
.end method


# virtual methods
.method synthetic lambda$onAttachedToWindow$0$com-jo0sef-flow-Ui$Aurora(Landroid/animation/ValueAnimator;)V
    .locals 0

    .line 129
    invoke-virtual {p0}, Lcom/jo0sef/flow/Ui$Aurora;->invalidate()V

    return-void
.end method

.method protected onAttachedToWindow()V
    .locals 3

    .line 126
    invoke-super {p0}, Landroid/view/View;->onAttachedToWindow()V

    .line 127
    invoke-static {}, Lcom/jo0sef/flow/S;->mode()I

    move-result v0

    const/4 v1, 0x2

    if-ne v0, v1, :cond_0

    return-void

    :cond_0
    new-array v0, v1, [F

    .line 128
    fill-array-data v0, :array_0

    invoke-static {v0}, Landroid/animation/ValueAnimator;->ofFloat([F)Landroid/animation/ValueAnimator;

    move-result-object v0

    iput-object v0, p0, Lcom/jo0sef/flow/Ui$Aurora;->an:Landroid/animation/ValueAnimator;

    const-wide/16 v1, 0x3e8

    invoke-virtual {v0, v1, v2}, Landroid/animation/ValueAnimator;->setDuration(J)Landroid/animation/ValueAnimator;

    iget-object v0, p0, Lcom/jo0sef/flow/Ui$Aurora;->an:Landroid/animation/ValueAnimator;

    const/4 v1, -0x1

    invoke-virtual {v0, v1}, Landroid/animation/ValueAnimator;->setRepeatCount(I)V

    .line 129
    iget-object v0, p0, Lcom/jo0sef/flow/Ui$Aurora;->an:Landroid/animation/ValueAnimator;

    new-instance v1, Lcom/jo0sef/flow/Ui$Aurora$$ExternalSyntheticLambda0;

    invoke-direct {v1, p0}, Lcom/jo0sef/flow/Ui$Aurora$$ExternalSyntheticLambda0;-><init>(Lcom/jo0sef/flow/Ui$Aurora;)V

    invoke-virtual {v0, v1}, Landroid/animation/ValueAnimator;->addUpdateListener(Landroid/animation/ValueAnimator$AnimatorUpdateListener;)V

    iget-object v0, p0, Lcom/jo0sef/flow/Ui$Aurora;->an:Landroid/animation/ValueAnimator;

    invoke-virtual {v0}, Landroid/animation/ValueAnimator;->start()V

    return-void

    nop

    :array_0
    .array-data 4
        0x0
        0x3f800000    # 1.0f
    .end array-data
.end method

.method protected onDetachedFromWindow()V
    .locals 1

    .line 131
    invoke-super {p0}, Landroid/view/View;->onDetachedFromWindow()V

    iget-object v0, p0, Lcom/jo0sef/flow/Ui$Aurora;->an:Landroid/animation/ValueAnimator;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Landroid/animation/ValueAnimator;->cancel()V

    :cond_0
    return-void
.end method

.method protected onDraw(Landroid/graphics/Canvas;)V
    .locals 26

    move-object/from16 v0, p0

    move-object/from16 v7, p1

    .line 133
    invoke-virtual/range {p0 .. p0}, Lcom/jo0sef/flow/Ui$Aurora;->getWidth()I

    move-result v8

    invoke-virtual/range {p0 .. p0}, Lcom/jo0sef/flow/Ui$Aurora;->getHeight()I

    move-result v9

    .line 134
    invoke-static {}, Lcom/jo0sef/flow/S;->black()Z

    move-result v1

    const/high16 v2, -0x1000000

    if-eqz v1, :cond_0

    invoke-virtual {v7, v2}, Landroid/graphics/Canvas;->drawColor(I)V

    return-void

    .line 135
    :cond_0
    invoke-static {}, Lcom/jo0sef/flow/S;->light()Z

    move-result v1

    .line 136
    iget-object v3, v0, Lcom/jo0sef/flow/Ui$Aurora;->g:[Landroid/graphics/RadialGradient;

    const/4 v10, 0x0

    aget-object v3, v3, v10

    const v11, 0x3faccccd    # 1.35f

    const v12, 0x3f34fdf4    # 0.707f

    const v14, 0x3f733333    # 0.95f

    const/4 v15, 0x0

    const v6, 0x3f0ccccd    # 0.55f

    const/4 v5, 0x4

    const/4 v4, 0x1

    if-eqz v3, :cond_1

    iget v3, v0, Lcom/jo0sef/flow/Ui$Aurora;->lw:I

    if-ne v3, v8, :cond_1

    iget v3, v0, Lcom/jo0sef/flow/Ui$Aurora;->lh:I

    if-eq v3, v9, :cond_6

    .line 137
    :cond_1
    iput v8, v0, Lcom/jo0sef/flow/Ui$Aurora;->lw:I

    iput v9, v0, Lcom/jo0sef/flow/Ui$Aurora;->lh:I

    .line 138
    new-instance v3, Landroid/graphics/LinearGradient;

    const/16 v17, 0x0

    const/16 v18, 0x0

    const/16 v19, 0x0

    int-to-float v2, v9

    if-eqz v1, :cond_2

    const v20, -0x191201

    goto :goto_0

    :cond_2
    const v20, -0xf7f7f4

    :goto_0
    move/from16 v21, v20

    if-eqz v1, :cond_3

    const v16, -0x30a01

    move/from16 v22, v16

    goto :goto_1

    :cond_3
    const/high16 v22, -0x1000000

    :goto_1
    sget-object v23, Landroid/graphics/Shader$TileMode;->CLAMP:Landroid/graphics/Shader$TileMode;

    move-object/from16 v16, v3

    move/from16 v20, v2

    invoke-direct/range {v16 .. v23}, Landroid/graphics/LinearGradient;-><init>(FFFFIILandroid/graphics/Shader$TileMode;)V

    iput-object v3, v0, Lcom/jo0sef/flow/Ui$Aurora;->base:Landroid/graphics/LinearGradient;

    const/4 v2, 0x3

    new-array v2, v2, [F

    .line 139
    invoke-static {}, Lcom/jo0sef/flow/S;->accent()I

    move-result v3

    invoke-static {v3, v2}, Landroid/graphics/Color;->colorToHSV(I[F)V

    aget v3, v2, v10

    const v16, 0x4281999a    # 64.8f

    add-float v3, v3, v16

    const/high16 v16, 0x43b40000    # 360.0f

    rem-float v3, v3, v16

    aput v3, v2, v10

    aget v3, v2, v4

    invoke-static {v6, v3}, Ljava/lang/Math;->max(FF)F

    move-result v3

    aput v3, v2, v4

    const/4 v3, 0x2

    const/high16 v16, 0x3f800000    # 1.0f

    aput v16, v2, v3

    .line 140
    invoke-static {v2}, Landroid/graphics/Color;->HSVToColor([F)I

    move-result v2

    invoke-static {}, Lcom/jo0sef/flow/S;->accent()I

    move-result v3

    invoke-static {}, Lcom/jo0sef/flow/S;->accent2()I

    move-result v6

    invoke-static {}, Lcom/jo0sef/flow/S;->accent()I

    move-result v13

    filled-new-array {v3, v6, v2, v13}, [I

    move-result-object v2

    if-eqz v1, :cond_4

    const v1, 0x3ecccccd    # 0.4f

    goto :goto_2

    :cond_4
    const v1, 0x3e4ccccd    # 0.2f

    .line 141
    :goto_2
    invoke-static {v8, v9}, Ljava/lang/Math;->max(II)I

    move-result v3

    int-to-float v3, v3

    mul-float/2addr v3, v14

    move v6, v10

    :goto_3
    if-ge v6, v5, :cond_6

    if-ne v6, v4, :cond_5

    const v13, 0x3f1eb852    # 0.62f

    goto :goto_4

    :cond_5
    const v13, 0x3f0ccccd    # 0.55f

    :goto_4
    mul-float/2addr v13, v3

    mul-float/2addr v13, v12

    mul-float v21, v13, v11

    .line 142
    iget-object v13, v0, Lcom/jo0sef/flow/Ui$Aurora;->g:[Landroid/graphics/RadialGradient;

    new-instance v25, Landroid/graphics/RadialGradient;

    const/16 v19, 0x0

    const/16 v20, 0x0

    aget v4, v2, v6

    invoke-static {v4, v1}, Lcom/jo0sef/flow/S;->alpha(IF)I

    move-result v22

    aget v4, v2, v6

    invoke-static {v4, v15}, Lcom/jo0sef/flow/S;->alpha(IF)I

    move-result v23

    sget-object v24, Landroid/graphics/Shader$TileMode;->CLAMP:Landroid/graphics/Shader$TileMode;

    move-object/from16 v18, v25

    invoke-direct/range {v18 .. v24}, Landroid/graphics/RadialGradient;-><init>(FFFIILandroid/graphics/Shader$TileMode;)V

    aput-object v25, v13, v6

    add-int/lit8 v6, v6, 0x1

    const/4 v4, 0x1

    goto :goto_3

    .line 144
    :cond_6
    iget-object v1, v0, Lcom/jo0sef/flow/Ui$Aurora;->p:Landroid/graphics/Paint;

    iget-object v2, v0, Lcom/jo0sef/flow/Ui$Aurora;->base:Landroid/graphics/LinearGradient;

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    const/4 v2, 0x0

    const/4 v3, 0x0

    int-to-float v13, v8

    int-to-float v6, v9

    iget-object v4, v0, Lcom/jo0sef/flow/Ui$Aurora;->p:Landroid/graphics/Paint;

    move-object/from16 v1, p1

    move-object/from16 v18, v4

    const/4 v15, 0x1

    move v4, v13

    move v11, v5

    move v5, v6

    move/from16 v21, v6

    const v16, 0x3f0ccccd    # 0.55f

    move-object/from16 v6, v18

    invoke-virtual/range {v1 .. v6}, Landroid/graphics/Canvas;->drawRect(FFFFLandroid/graphics/Paint;)V

    .line 145
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v1

    iget-wide v3, v0, Lcom/jo0sef/flow/Ui$Aurora;->t0:J

    sub-long/2addr v1, v3

    .line 146
    invoke-static {v8, v9}, Ljava/lang/Math;->max(II)I

    move-result v3

    int-to-float v3, v3

    mul-float/2addr v3, v14

    move v4, v10

    :goto_5
    if-ge v4, v11, :cond_9

    mul-int/lit8 v5, v4, 0x4

    add-int/lit8 v5, v5, 0xe

    int-to-double v5, v5

    const-wide v8, 0x408f400000000000L    # 1000.0

    mul-double/2addr v5, v8

    const-wide/high16 v8, 0x4000000000000000L    # 2.0

    mul-double v11, v5, v8

    double-to-long v11, v11

    .line 148
    rem-long v11, v1, v11

    long-to-double v11, v11

    div-double/2addr v11, v5

    const-wide/high16 v5, 0x3ff0000000000000L    # 1.0

    cmpg-double v22, v11, v5

    if-gez v22, :cond_7

    goto :goto_6

    :cond_7
    sub-double v11, v8, v11

    :goto_6
    const-wide v22, 0x400921fb54442d18L    # Math.PI

    mul-double v11, v11, v22

    invoke-static {v11, v12}, Ljava/lang/Math;->cos(D)D

    move-result-wide v11

    sub-double/2addr v5, v11

    div-double/2addr v5, v8

    double-to-float v5, v5

    .line 149
    sget-object v6, Lcom/jo0sef/flow/Ui$Aurora;->POS:[[F

    aget-object v8, v6, v4

    aget v8, v8, v10

    mul-float/2addr v8, v13

    sget-object v9, Lcom/jo0sef/flow/Ui$Aurora;->D:[[F

    aget-object v11, v9, v4

    aget v11, v11, v10

    sget v12, Lcom/jo0sef/flow/Ui;->density:F

    mul-float/2addr v11, v12

    const v12, 0x40266666    # 2.6f

    div-float/2addr v11, v12

    mul-float/2addr v11, v5

    add-float/2addr v8, v11

    aget-object v6, v6, v4

    aget v6, v6, v15

    mul-float v6, v6, v21

    aget-object v9, v9, v4

    aget v9, v9, v15

    sget v11, Lcom/jo0sef/flow/Ui;->density:F

    mul-float/2addr v9, v11

    div-float/2addr v9, v12

    mul-float/2addr v9, v5

    add-float/2addr v6, v9

    if-ne v4, v15, :cond_8

    const v5, 0x3f1eb852    # 0.62f

    goto :goto_7

    :cond_8
    move/from16 v5, v16

    :goto_7
    mul-float/2addr v5, v3

    const v9, 0x3f34fdf4    # 0.707f

    mul-float/2addr v5, v9

    const v11, 0x3faccccd    # 1.35f

    mul-float/2addr v5, v11

    .line 151
    invoke-virtual/range {p1 .. p1}, Landroid/graphics/Canvas;->save()I

    invoke-virtual {v7, v8, v6}, Landroid/graphics/Canvas;->translate(FF)V

    iget-object v6, v0, Lcom/jo0sef/flow/Ui$Aurora;->p:Landroid/graphics/Paint;

    iget-object v8, v0, Lcom/jo0sef/flow/Ui$Aurora;->g:[Landroid/graphics/RadialGradient;

    aget-object v8, v8, v4

    invoke-virtual {v6, v8}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    iget-object v6, v0, Lcom/jo0sef/flow/Ui$Aurora;->p:Landroid/graphics/Paint;

    const/4 v8, 0x0

    invoke-virtual {v7, v8, v8, v5, v6}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    invoke-virtual/range {p1 .. p1}, Landroid/graphics/Canvas;->restore()V

    add-int/lit8 v4, v4, 0x1

    move v12, v9

    const/4 v11, 0x4

    goto/16 :goto_5

    :cond_9
    return-void
.end method
