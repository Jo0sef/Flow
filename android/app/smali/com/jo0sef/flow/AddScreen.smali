.class Lcom/jo0sef/flow/AddScreen;
.super Lcom/jo0sef/flow/Screen;
.source "Screens.java"


# instance fields
.field et:Landroid/widget/EditText;


# direct methods
.method constructor <init>(Lcom/jo0sef/flow/MainActivity;)V
    .locals 0

    .line 47
    invoke-direct {p0, p1}, Lcom/jo0sef/flow/Screen;-><init>(Lcom/jo0sef/flow/MainActivity;)V

    return-void
.end method

.method static synthetic lambda$build$4(Landroid/view/View;)V
    .locals 2

    .line 67
    invoke-virtual {p0}, Landroid/view/View;->animate()Landroid/view/ViewPropertyAnimator;

    move-result-object p0

    const/high16 v0, 0x3f800000    # 1.0f

    invoke-virtual {p0, v0}, Landroid/view/ViewPropertyAnimator;->scaleX(F)Landroid/view/ViewPropertyAnimator;

    move-result-object p0

    invoke-virtual {p0, v0}, Landroid/view/ViewPropertyAnimator;->scaleY(F)Landroid/view/ViewPropertyAnimator;

    move-result-object p0

    const-wide/16 v0, 0x78

    invoke-virtual {p0, v0, v1}, Landroid/view/ViewPropertyAnimator;->setDuration(J)Landroid/view/ViewPropertyAnimator;

    move-result-object p0

    invoke-virtual {p0}, Landroid/view/ViewPropertyAnimator;->start()V

    return-void
.end method


# virtual methods
.method build()Landroid/view/View;
    .locals 20

    move-object/from16 v6, p0

    .line 49
    new-instance v7, Landroid/widget/ScrollView;

    iget-object v0, v6, Lcom/jo0sef/flow/AddScreen;->a:Lcom/jo0sef/flow/MainActivity;

    invoke-direct {v7, v0}, Landroid/widget/ScrollView;-><init>(Landroid/content/Context;)V

    const/4 v0, 0x1

    invoke-virtual {v7, v0}, Landroid/widget/ScrollView;->setFillViewport(Z)V

    const/4 v1, 0x2

    invoke-virtual {v7, v1}, Landroid/widget/ScrollView;->setOverScrollMode(I)V

    .line 50
    new-instance v8, Landroid/widget/LinearLayout;

    iget-object v2, v6, Lcom/jo0sef/flow/AddScreen;->a:Lcom/jo0sef/flow/MainActivity;

    invoke-direct {v8, v2}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    invoke-virtual {v8, v0}, Landroid/widget/LinearLayout;->setOrientation(I)V

    const/high16 v2, 0x41800000    # 16.0f

    invoke-static {v2}, Lcom/jo0sef/flow/Ui;->dp(F)I

    move-result v3

    const/high16 v4, 0x41200000    # 10.0f

    invoke-static {v4}, Lcom/jo0sef/flow/Ui;->dp(F)I

    move-result v5

    invoke-static {v2}, Lcom/jo0sef/flow/Ui;->dp(F)I

    move-result v9

    const/high16 v10, 0x41c00000    # 24.0f

    invoke-static {v10}, Lcom/jo0sef/flow/Ui;->dp(F)I

    move-result v11

    invoke-virtual {v8, v3, v5, v9, v11}, Landroid/widget/LinearLayout;->setPaddingRelative(IIII)V

    invoke-virtual {v7, v8}, Landroid/widget/ScrollView;->addView(Landroid/view/View;)V

    .line 51
    iget-object v3, v6, Lcom/jo0sef/flow/AddScreen;->a:Lcom/jo0sef/flow/MainActivity;

    const-string v5, "Flow"

    const/high16 v9, 0x42080000    # 34.0f

    invoke-static {v3, v5, v9, v0}, Lcom/jo0sef/flow/Ui;->tv(Landroid/content/Context;Ljava/lang/String;FZ)Landroid/widget/TextView;

    move-result-object v3

    const/high16 v5, 0x40800000    # 4.0f

    invoke-static {v5}, Lcom/jo0sef/flow/Ui;->dp(F)I

    move-result v5

    invoke-static {v4}, Lcom/jo0sef/flow/Ui;->dp(F)I

    move-result v11

    const/4 v12, 0x0

    invoke-virtual {v3, v5, v12, v12, v11}, Landroid/widget/TextView;->setPaddingRelative(IIII)V

    invoke-virtual {v8, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 53
    new-instance v3, Landroid/widget/LinearLayout;

    iget-object v5, v6, Lcom/jo0sef/flow/AddScreen;->a:Lcom/jo0sef/flow/MainActivity;

    invoke-direct {v3, v5}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/16 v5, 0x10

    invoke-virtual {v3, v5}, Landroid/widget/LinearLayout;->setGravity(I)V

    invoke-static {v2}, Lcom/jo0sef/flow/Ui;->dp(F)I

    move-result v5

    const/high16 v11, 0x41000000    # 8.0f

    invoke-static {v11}, Lcom/jo0sef/flow/Ui;->dp(F)I

    move-result v13

    invoke-static {v11}, Lcom/jo0sef/flow/Ui;->dp(F)I

    move-result v14

    invoke-static {v11}, Lcom/jo0sef/flow/Ui;->dp(F)I

    move-result v11

    invoke-virtual {v3, v5, v13, v14, v11}, Landroid/widget/LinearLayout;->setPaddingRelative(IIII)V

    const/high16 v5, 0x41e00000    # 28.0f

    invoke-static {v3, v5}, Lcom/jo0sef/flow/Ui;->glass(Landroid/view/View;F)V

    .line 54
    iget-object v5, v6, Lcom/jo0sef/flow/AddScreen;->a:Lcom/jo0sef/flow/MainActivity;

    const/high16 v11, 0x41a00000    # 20.0f

    invoke-static {}, Lcom/jo0sef/flow/S;->sub()I

    move-result v13

    const v14, 0x7f020013

    invoke-static {v5, v14, v11, v13}, Lcom/jo0sef/flow/Ui;->icon(Landroid/content/Context;IFI)Landroid/widget/ImageView;

    move-result-object v5

    invoke-virtual {v3, v5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 55
    new-instance v5, Landroid/widget/EditText;

    iget-object v11, v6, Lcom/jo0sef/flow/AddScreen;->a:Lcom/jo0sef/flow/MainActivity;

    invoke-direct {v5, v11}, Landroid/widget/EditText;-><init>(Landroid/content/Context;)V

    iput-object v5, v6, Lcom/jo0sef/flow/AddScreen;->et:Landroid/widget/EditText;

    const-string v11, "Paste a link"

    invoke-static {v11}, Lcom/jo0sef/flow/S;->t(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v11

    invoke-virtual {v5, v11}, Landroid/widget/EditText;->setHint(Ljava/lang/CharSequence;)V

    iget-object v5, v6, Lcom/jo0sef/flow/AddScreen;->et:Landroid/widget/EditText;

    invoke-static {}, Lcom/jo0sef/flow/S;->sub()I

    move-result v11

    invoke-virtual {v5, v11}, Landroid/widget/EditText;->setHintTextColor(I)V

    iget-object v5, v6, Lcom/jo0sef/flow/AddScreen;->et:Landroid/widget/EditText;

    invoke-static {}, Lcom/jo0sef/flow/S;->text()I

    move-result v11

    invoke-virtual {v5, v11}, Landroid/widget/EditText;->setTextColor(I)V

    iget-object v5, v6, Lcom/jo0sef/flow/AddScreen;->et:Landroid/widget/EditText;

    const/high16 v11, 0x41880000    # 17.0f

    invoke-virtual {v5, v11}, Landroid/widget/EditText;->setTextSize(F)V

    iget-object v5, v6, Lcom/jo0sef/flow/AddScreen;->et:Landroid/widget/EditText;

    const/4 v11, 0x0

    invoke-virtual {v5, v11}, Landroid/widget/EditText;->setBackground(Landroid/graphics/drawable/Drawable;)V

    iget-object v5, v6, Lcom/jo0sef/flow/AddScreen;->et:Landroid/widget/EditText;

    invoke-virtual {v5, v0}, Landroid/widget/EditText;->setSingleLine(Z)V

    iget-object v5, v6, Lcom/jo0sef/flow/AddScreen;->et:Landroid/widget/EditText;

    invoke-static {v4}, Lcom/jo0sef/flow/Ui;->dp(F)I

    move-result v4

    const/high16 v11, 0x40c00000    # 6.0f

    invoke-static {v11}, Lcom/jo0sef/flow/Ui;->dp(F)I

    move-result v13

    invoke-virtual {v5, v4, v12, v13, v12}, Landroid/widget/EditText;->setPaddingRelative(IIII)V

    .line 56
    iget-object v4, v6, Lcom/jo0sef/flow/AddScreen;->et:Landroid/widget/EditText;

    const/16 v5, 0x11

    invoke-virtual {v4, v5}, Landroid/widget/EditText;->setInputType(I)V

    iget-object v4, v6, Lcom/jo0sef/flow/AddScreen;->et:Landroid/widget/EditText;

    invoke-virtual {v4, v1}, Landroid/widget/EditText;->setImeOptions(I)V

    iget-object v1, v6, Lcom/jo0sef/flow/AddScreen;->et:Landroid/widget/EditText;

    new-instance v4, Lcom/jo0sef/flow/AddScreen$$ExternalSyntheticLambda1;

    invoke-direct {v4, v6}, Lcom/jo0sef/flow/AddScreen$$ExternalSyntheticLambda1;-><init>(Lcom/jo0sef/flow/AddScreen;)V

    invoke-virtual {v1, v4}, Landroid/widget/EditText;->setOnEditorActionListener(Landroid/widget/TextView$OnEditorActionListener;)V

    .line 57
    iget-object v1, v6, Lcom/jo0sef/flow/AddScreen;->et:Landroid/widget/EditText;

    const/high16 v4, 0x3f800000    # 1.0f

    invoke-static {v4}, Lcom/jo0sef/flow/Ui;->lpw(F)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v13

    invoke-virtual {v3, v1, v13}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    iget-object v1, v6, Lcom/jo0sef/flow/AddScreen;->et:Landroid/widget/EditText;

    invoke-virtual {v1}, Landroid/widget/EditText;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v1

    check-cast v1, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v13, 0x42400000    # 48.0f

    invoke-static {v13}, Lcom/jo0sef/flow/Ui;->dp(F)I

    move-result v13

    iput v13, v1, Landroid/widget/LinearLayout$LayoutParams;->height:I

    .line 58
    iget-object v14, v6, Lcom/jo0sef/flow/AddScreen;->a:Lcom/jo0sef/flow/MainActivity;

    const v15, 0x7f020019

    const/high16 v16, 0x42300000    # 44.0f

    const/high16 v17, 0x41b00000    # 22.0f

    invoke-static {}, Lcom/jo0sef/flow/S;->accent()I

    move-result v18

    new-instance v1, Lcom/jo0sef/flow/AddScreen$$ExternalSyntheticLambda2;

    invoke-direct {v1, v6}, Lcom/jo0sef/flow/AddScreen$$ExternalSyntheticLambda2;-><init>(Lcom/jo0sef/flow/AddScreen;)V

    move-object/from16 v19, v1

    invoke-static/range {v14 .. v19}, Lcom/jo0sef/flow/Ui;->iconBtn(Landroid/content/Context;IFFILandroid/view/View$OnClickListener;)Landroid/widget/ImageView;

    move-result-object v1

    invoke-virtual {v3, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 59
    new-instance v1, Landroid/widget/ImageView;

    iget-object v13, v6, Lcom/jo0sef/flow/AddScreen;->a:Lcom/jo0sef/flow/MainActivity;

    invoke-direct {v1, v13}, Landroid/widget/ImageView;-><init>(Landroid/content/Context;)V

    const v13, 0x7f020009

    invoke-virtual {v1, v13}, Landroid/widget/ImageView;->setImageResource(I)V

    const/4 v14, -0x1

    invoke-virtual {v1, v14}, Landroid/widget/ImageView;->setColorFilter(I)V

    const/high16 v15, 0x41600000    # 14.0f

    invoke-static {v15}, Lcom/jo0sef/flow/Ui;->dp(F)I

    move-result v4

    invoke-static {v15}, Lcom/jo0sef/flow/Ui;->dp(F)I

    move-result v11

    invoke-static {v15}, Lcom/jo0sef/flow/Ui;->dp(F)I

    move-result v10

    invoke-static {v15}, Lcom/jo0sef/flow/Ui;->dp(F)I

    move-result v12

    invoke-virtual {v1, v4, v11, v10, v12}, Landroid/widget/ImageView;->setPaddingRelative(IIII)V

    .line 60
    new-instance v4, Landroid/graphics/drawable/GradientDrawable;

    sget-object v10, Landroid/graphics/drawable/GradientDrawable$Orientation;->TL_BR:Landroid/graphics/drawable/GradientDrawable$Orientation;

    invoke-static {}, Lcom/jo0sef/flow/S;->accent()I

    move-result v11

    invoke-static {}, Lcom/jo0sef/flow/S;->accent2()I

    move-result v12

    filled-new-array {v11, v12}, [I

    move-result-object v11

    invoke-direct {v4, v10, v11}, Landroid/graphics/drawable/GradientDrawable;-><init>(Landroid/graphics/drawable/GradientDrawable$Orientation;[I)V

    invoke-virtual {v4, v0}, Landroid/graphics/drawable/GradientDrawable;->setShape(I)V

    invoke-virtual {v1, v4}, Landroid/widget/ImageView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    new-instance v4, Lcom/jo0sef/flow/AddScreen$$ExternalSyntheticLambda3;

    invoke-direct {v4, v6}, Lcom/jo0sef/flow/AddScreen$$ExternalSyntheticLambda3;-><init>(Lcom/jo0sef/flow/AddScreen;)V

    invoke-virtual {v1, v4}, Landroid/widget/ImageView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    const/high16 v4, 0x42500000    # 52.0f

    .line 61
    invoke-static {v4}, Lcom/jo0sef/flow/Ui;->dp(F)I

    move-result v10

    invoke-static {v4}, Lcom/jo0sef/flow/Ui;->dp(F)I

    move-result v4

    invoke-static {v10, v4}, Lcom/jo0sef/flow/Ui;->lp(II)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v4

    invoke-virtual {v3, v1, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    const/4 v1, -0x2

    .line 62
    invoke-static {v14, v1}, Lcom/jo0sef/flow/Ui;->lp(II)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v4

    invoke-virtual {v8, v3, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 63
    iget-object v3, v6, Lcom/jo0sef/flow/AddScreen;->a:Lcom/jo0sef/flow/MainActivity;

    const-string v4, "Browser"

    invoke-static {v4}, Lcom/jo0sef/flow/S;->t(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    new-instance v10, Lcom/jo0sef/flow/AddScreen$$ExternalSyntheticLambda4;

    invoke-direct {v10, v6}, Lcom/jo0sef/flow/AddScreen$$ExternalSyntheticLambda4;-><init>(Lcom/jo0sef/flow/AddScreen;)V

    invoke-static {v3, v4, v10}, Lcom/jo0sef/flow/Ui;->button(Landroid/content/Context;Ljava/lang/String;Landroid/view/View$OnClickListener;)Landroid/widget/TextView;

    move-result-object v3

    const/high16 v4, 0x42480000    # 50.0f

    invoke-static {v4}, Lcom/jo0sef/flow/Ui;->dp(F)I

    move-result v4

    invoke-static {v14, v4}, Lcom/jo0sef/flow/Ui;->lp(II)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v4

    const/high16 v10, 0x41400000    # 12.0f

    const/4 v11, 0x0

    invoke-static {v4, v11, v10, v11, v11}, Lcom/jo0sef/flow/Ui;->margins(Landroid/widget/LinearLayout$LayoutParams;FFFF)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v4

    invoke-virtual {v8, v3, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 65
    new-instance v3, Landroid/widget/FrameLayout;

    iget-object v4, v6, Lcom/jo0sef/flow/AddScreen;->a:Lcom/jo0sef/flow/MainActivity;

    invoke-direct {v3, v4}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;)V

    new-instance v4, Landroid/graphics/drawable/GradientDrawable;

    sget-object v10, Landroid/graphics/drawable/GradientDrawable$Orientation;->TL_BR:Landroid/graphics/drawable/GradientDrawable$Orientation;

    invoke-static {}, Lcom/jo0sef/flow/S;->accent()I

    move-result v12

    invoke-static {}, Lcom/jo0sef/flow/S;->accent2()I

    move-result v11

    filled-new-array {v12, v11}, [I

    move-result-object v11

    invoke-direct {v4, v10, v11}, Landroid/graphics/drawable/GradientDrawable;-><init>(Landroid/graphics/drawable/GradientDrawable$Orientation;[I)V

    invoke-virtual {v4, v0}, Landroid/graphics/drawable/GradientDrawable;->setShape(I)V

    invoke-virtual {v3, v4}, Landroid/widget/FrameLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 66
    iget-object v4, v6, Lcom/jo0sef/flow/AddScreen;->a:Lcom/jo0sef/flow/MainActivity;

    const/high16 v10, 0x42300000    # 44.0f

    invoke-static {v4, v13, v10, v14}, Lcom/jo0sef/flow/Ui;->icon(Landroid/content/Context;IFI)Landroid/widget/ImageView;

    move-result-object v4

    new-instance v11, Landroid/widget/FrameLayout$LayoutParams;

    invoke-static {v10}, Lcom/jo0sef/flow/Ui;->dp(F)I

    move-result v12

    invoke-static {v10}, Lcom/jo0sef/flow/Ui;->dp(F)I

    move-result v10

    invoke-direct {v11, v12, v10, v5}, Landroid/widget/FrameLayout$LayoutParams;-><init>(III)V

    invoke-virtual {v3, v4, v11}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 67
    invoke-virtual {v3, v0}, Landroid/widget/FrameLayout;->setClickable(Z)V

    new-instance v4, Lcom/jo0sef/flow/AddScreen$$ExternalSyntheticLambda5;

    invoke-direct {v4, v6}, Lcom/jo0sef/flow/AddScreen$$ExternalSyntheticLambda5;-><init>(Lcom/jo0sef/flow/AddScreen;)V

    invoke-virtual {v3, v4}, Landroid/widget/FrameLayout;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    const/high16 v4, 0x42e00000    # 112.0f

    .line 68
    invoke-static {v4}, Lcom/jo0sef/flow/Ui;->dp(F)I

    move-result v5

    invoke-static {v4}, Lcom/jo0sef/flow/Ui;->dp(F)I

    move-result v4

    invoke-static {v5, v4}, Lcom/jo0sef/flow/Ui;->lp(II)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v4

    iput v0, v4, Landroid/widget/LinearLayout$LayoutParams;->gravity:I

    invoke-static {v9}, Lcom/jo0sef/flow/Ui;->dp(F)I

    move-result v5

    iput v5, v4, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    invoke-virtual {v8, v3, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 69
    iget-object v3, v6, Lcom/jo0sef/flow/AddScreen;->a:Lcom/jo0sef/flow/MainActivity;

    const-string v4, "Paste a link, get your file."

    const-string v5, "\u0627\u0644\u0635\u0642 \u0631\u0627\u0628\u0637\u060c \u0648\u062e\u062f \u0645\u0644\u0641\u0643."

    invoke-static {v4, v5}, Lcom/jo0sef/flow/S;->l(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-static {}, Lcom/jo0sef/flow/S;->sub()I

    move-result v5

    invoke-static {v3, v4, v2, v0, v5}, Lcom/jo0sef/flow/Ui;->tv(Landroid/content/Context;Ljava/lang/String;FZI)Landroid/widget/TextView;

    move-result-object v3

    invoke-static {v3}, Lcom/jo0sef/flow/Ui;->ctr(Landroid/widget/TextView;)Landroid/widget/TextView;

    move-result-object v3

    invoke-static {v14, v1}, Lcom/jo0sef/flow/Ui;->lp(II)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v4

    const/high16 v5, 0x41b00000    # 22.0f

    const/4 v9, 0x0

    invoke-static {v4, v9, v15, v9, v5}, Lcom/jo0sef/flow/Ui;->margins(Landroid/widget/LinearLayout$LayoutParams;FFFF)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v4

    invoke-virtual {v8, v3, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 71
    new-instance v3, Landroid/widget/LinearLayout;

    iget-object v4, v6, Lcom/jo0sef/flow/AddScreen;->a:Lcom/jo0sef/flow/MainActivity;

    invoke-direct {v3, v4}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    invoke-static {v2}, Lcom/jo0sef/flow/Ui;->dp(F)I

    move-result v2

    invoke-static {v15}, Lcom/jo0sef/flow/Ui;->dp(F)I

    move-result v4

    const/4 v9, 0x0

    invoke-virtual {v3, v9, v2, v9, v4}, Landroid/widget/LinearLayout;->setPaddingRelative(IIII)V

    invoke-static {v3, v5}, Lcom/jo0sef/flow/Ui;->glass(Landroid/view/View;F)V

    const v2, 0x7f02000a

    const v4, 0x7f020003

    const v5, 0x7f020022

    .line 72
    filled-new-array {v5, v2, v4}, [I

    move-result-object v2

    const-string v4, "Fast"

    const-string v5, "\u0633\u0631\u064a\u0639"

    invoke-static {v4, v5}, Lcom/jo0sef/flow/S;->l(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    const-string v5, "Organized"

    const-string v9, "\u0645\u0646\u0638\u0645"

    invoke-static {v5, v9}, Lcom/jo0sef/flow/S;->l(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    const-string v9, "Free"

    const-string v10, "\u0645\u062c\u0627\u0646\u064a"

    invoke-static {v9, v10}, Lcom/jo0sef/flow/S;->l(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v9

    filled-new-array {v4, v5, v9}, [Ljava/lang/String;

    move-result-object v4

    const/4 v9, 0x0

    :goto_0
    const/4 v5, 0x3

    if-ge v9, v5, :cond_0

    .line 73
    new-instance v5, Landroid/widget/LinearLayout;

    iget-object v10, v6, Lcom/jo0sef/flow/AddScreen;->a:Lcom/jo0sef/flow/MainActivity;

    invoke-direct {v5, v10}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    invoke-virtual {v5, v0}, Landroid/widget/LinearLayout;->setOrientation(I)V

    iget-object v10, v6, Lcom/jo0sef/flow/AddScreen;->a:Lcom/jo0sef/flow/MainActivity;

    aget v11, v2, v9

    invoke-static {}, Lcom/jo0sef/flow/S;->accent()I

    move-result v12

    const/high16 v13, 0x41c00000    # 24.0f

    invoke-static {v10, v11, v13, v12}, Lcom/jo0sef/flow/Ui;->icon(Landroid/content/Context;IFI)Landroid/widget/ImageView;

    move-result-object v10

    invoke-static {v13}, Lcom/jo0sef/flow/Ui;->dp(F)I

    move-result v11

    invoke-static {v13}, Lcom/jo0sef/flow/Ui;->dp(F)I

    move-result v12

    invoke-static {v11, v12}, Lcom/jo0sef/flow/Ui;->lp(II)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v11

    iput v0, v11, Landroid/widget/LinearLayout$LayoutParams;->gravity:I

    invoke-virtual {v5, v10, v11}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    iget-object v10, v6, Lcom/jo0sef/flow/AddScreen;->a:Lcom/jo0sef/flow/MainActivity;

    aget-object v11, v4, v9

    const/high16 v12, 0x41500000    # 13.0f

    invoke-static {v10, v11, v12, v0}, Lcom/jo0sef/flow/Ui;->tv(Landroid/content/Context;Ljava/lang/String;FZ)Landroid/widget/TextView;

    move-result-object v10

    invoke-static {v10}, Lcom/jo0sef/flow/Ui;->ctr(Landroid/widget/TextView;)Landroid/widget/TextView;

    move-result-object v10

    const/high16 v11, 0x40c00000    # 6.0f

    invoke-static {v11}, Lcom/jo0sef/flow/Ui;->dp(F)I

    move-result v12

    const/4 v15, 0x0

    invoke-virtual {v10, v15, v12, v15, v15}, Landroid/widget/TextView;->setPaddingRelative(IIII)V

    invoke-static {v14, v1}, Lcom/jo0sef/flow/Ui;->lp(II)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v12

    invoke-virtual {v5, v10, v12}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    new-instance v10, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v12, 0x3f800000    # 1.0f

    invoke-direct {v10, v15, v1, v12}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v3, v5, v10}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    add-int/lit8 v9, v9, 0x1

    goto :goto_0

    .line 74
    :cond_0
    invoke-static {v14, v1}, Lcom/jo0sef/flow/Ui;->lp(II)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v0

    invoke-virtual {v8, v3, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    const v2, 0x7f020013

    .line 75
    invoke-static {}, Lcom/jo0sef/flow/S;->accent()I

    move-result v3

    const-string v0, "Direct links"

    const-string v1, "\u0631\u0648\u0627\u0628\u0637 \u0645\u0628\u0627\u0634\u0631\u0629"

    invoke-static {v0, v1}, Lcom/jo0sef/flow/S;->l(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    const-string v0, "Paste a direct link to a file (video, audio, image, PDF, zip...) and Flow downloads it with several fast connections at once. Files go to My Files."

    const-string v1, "\u0627\u0644\u0635\u0642 \u0631\u0627\u0628\u0637 \u0645\u0628\u0627\u0634\u0631 \u0644\u0645\u0644\u0641 (\u0641\u064a\u062f\u064a\u0648\u060c \u0635\u0648\u062a\u060c \u0635\u0648\u0631\u0629\u060c PDF\u060c zip...) \u0648\u0641\u0644\u0648 \u0628\u064a\u0646\u0632\u0644\u0647 \u0628\u0639\u062f\u0629 \u0627\u062a\u0635\u0627\u0644\u0627\u062a \u0633\u0631\u064a\u0639\u0629 \u0645\u0639 \u0628\u0639\u0636. \u0627\u0644\u0645\u0644\u0641\u0627\u062a \u0628\u062a\u0631\u0648\u062d \u0644\u0645\u0644\u0641\u0627\u062a\u064a."

    invoke-static {v0, v1}, Lcom/jo0sef/flow/S;->l(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    move-object/from16 v0, p0

    move-object v1, v8

    invoke-virtual/range {v0 .. v5}, Lcom/jo0sef/flow/AddScreen;->info(Landroid/widget/LinearLayout;IILjava/lang/String;Ljava/lang/String;)V

    const v2, 0x7f020003

    const/16 v3, -0x60f6

    const-string v0, "Supported sites"

    const-string v1, "\u0627\u0644\u0645\u0648\u0627\u0642\u0639 \u0627\u0644\u0645\u062f\u0639\u0648\u0645\u0629"

    .line 76
    invoke-static {v0, v1}, Lcom/jo0sef/flow/S;->l(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    const-string v0, "Paste a YouTube, Facebook, Instagram, TikTok or X link and pick a quality. Only public videos work. The extractors can be updated from Settings > Downloads when a site changes."

    const-string v1, "\u0627\u0644\u0635\u0642 \u0631\u0627\u0628\u0637 \u064a\u0648\u062a\u064a\u0648\u0628 \u0623\u0648 \u0641\u064a\u0633\u0628\u0648\u0643 \u0623\u0648 \u0625\u0646\u0633\u062a\u062c\u0631\u0627\u0645 \u0623\u0648 \u062a\u064a\u0643 \u062a\u0648\u0643 \u0623\u0648 X \u0648\u0627\u062e\u062a\u0627\u0631 \u0627\u0644\u062c\u0648\u062f\u0629. \u0627\u0644\u0641\u064a\u062f\u064a\u0648\u0647\u0627\u062a \u0627\u0644\u0639\u0627\u0645\u0629 \u0628\u0633 \u0647\u064a \u0627\u0644\u0644\u064a \u0628\u062a\u0634\u062a\u063a\u0644. \u0623\u062f\u0648\u0627\u062a \u0627\u0644\u0627\u0633\u062a\u062e\u0631\u0627\u062c \u0628\u062a\u062a\u062d\u062f\u062b \u0645\u0646 \u0627\u0644\u0625\u0639\u062f\u0627\u062f\u0627\u062a > \u0627\u0644\u062a\u0646\u0632\u064a\u0644\u0627\u062a \u0644\u0645\u0627 \u0627\u0644\u0645\u0648\u0642\u0639 \u064a\u062a\u063a\u064a\u0631."

    invoke-static {v0, v1}, Lcom/jo0sef/flow/S;->l(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    move-object/from16 v0, p0

    move-object v1, v8

    invoke-virtual/range {v0 .. v5}, Lcom/jo0sef/flow/AddScreen;->info(Landroid/widget/LinearLayout;IILjava/lang/String;Ljava/lang/String;)V

    return-object v7
.end method

.method go()V
    .locals 3

    .line 90
    iget-object v0, p0, Lcom/jo0sef/flow/AddScreen;->et:Landroid/widget/EditText;

    invoke-virtual {v0}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_0

    invoke-virtual {p0}, Lcom/jo0sef/flow/AddScreen;->paste()V

    iget-object v0, p0, Lcom/jo0sef/flow/AddScreen;->et:Landroid/widget/EditText;

    invoke-virtual {v0}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_0

    return-void

    :cond_0
    const-string v1, "https?://\\S+"

    .line 91
    invoke-static {v1}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object v1

    invoke-virtual {v1}, Ljava/util/regex/Matcher;->find()Z

    move-result v2

    if-eqz v2, :cond_1

    invoke-virtual {v1}, Ljava/util/regex/Matcher;->group()Ljava/lang/String;

    move-result-object v0

    goto :goto_0

    :cond_1
    const-string v1, "://"

    invoke-virtual {v0, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_2

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "https://"

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 92
    :cond_2
    :goto_0
    iget-object v1, p0, Lcom/jo0sef/flow/AddScreen;->a:Lcom/jo0sef/flow/MainActivity;

    invoke-virtual {v1, v0}, Lcom/jo0sef/flow/MainActivity;->startLink(Ljava/lang/String;)V

    iget-object v0, p0, Lcom/jo0sef/flow/AddScreen;->et:Landroid/widget/EditText;

    const-string v1, ""

    invoke-virtual {v0, v1}, Landroid/widget/EditText;->setText(Ljava/lang/CharSequence;)V

    return-void
.end method

.method info(Landroid/widget/LinearLayout;IILjava/lang/String;Ljava/lang/String;)V
    .locals 7

    .line 80
    new-instance v0, Landroid/widget/LinearLayout;

    iget-object v1, p0, Lcom/jo0sef/flow/AddScreen;->a:Lcom/jo0sef/flow/MainActivity;

    invoke-direct {v0, v1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/high16 v1, 0x41800000    # 16.0f

    invoke-static {v1}, Lcom/jo0sef/flow/Ui;->dp(F)I

    move-result v2

    const/high16 v3, 0x41600000    # 14.0f

    invoke-static {v3}, Lcom/jo0sef/flow/Ui;->dp(F)I

    move-result v4

    invoke-static {v1}, Lcom/jo0sef/flow/Ui;->dp(F)I

    move-result v5

    invoke-static {v3}, Lcom/jo0sef/flow/Ui;->dp(F)I

    move-result v6

    invoke-virtual {v0, v2, v4, v5, v6}, Landroid/widget/LinearLayout;->setPaddingRelative(IIII)V

    const/high16 v2, 0x41b00000    # 22.0f

    invoke-static {v0, v2}, Lcom/jo0sef/flow/Ui;->glass(Landroid/view/View;F)V

    .line 81
    iget-object v2, p0, Lcom/jo0sef/flow/AddScreen;->a:Lcom/jo0sef/flow/MainActivity;

    const/high16 v4, 0x41d00000    # 26.0f

    invoke-static {v2, p2, v4, p3}, Lcom/jo0sef/flow/Ui;->icon(Landroid/content/Context;IFI)Landroid/widget/ImageView;

    move-result-object p2

    invoke-static {v4}, Lcom/jo0sef/flow/Ui;->dp(F)I

    move-result p3

    invoke-static {v4}, Lcom/jo0sef/flow/Ui;->dp(F)I

    move-result v2

    invoke-static {p3, v2}, Lcom/jo0sef/flow/Ui;->lp(II)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object p3

    invoke-static {v3}, Lcom/jo0sef/flow/Ui;->dp(F)I

    move-result v2

    invoke-virtual {p3, v2}, Landroid/widget/LinearLayout$LayoutParams;->setMarginEnd(I)V

    invoke-virtual {v0, p2, p3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 82
    new-instance p2, Landroid/widget/LinearLayout;

    iget-object p3, p0, Lcom/jo0sef/flow/AddScreen;->a:Lcom/jo0sef/flow/MainActivity;

    invoke-direct {p2, p3}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/4 p3, 0x1

    invoke-virtual {p2, p3}, Landroid/widget/LinearLayout;->setOrientation(I)V

    iget-object v2, p0, Lcom/jo0sef/flow/AddScreen;->a:Lcom/jo0sef/flow/MainActivity;

    invoke-static {v2, p4, v1, p3}, Lcom/jo0sef/flow/Ui;->tv(Landroid/content/Context;Ljava/lang/String;FZ)Landroid/widget/TextView;

    move-result-object p3

    invoke-virtual {p2, p3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    iget-object p3, p0, Lcom/jo0sef/flow/AddScreen;->a:Lcom/jo0sef/flow/MainActivity;

    invoke-static {}, Lcom/jo0sef/flow/S;->sub()I

    move-result p4

    const/4 v1, 0x0

    invoke-static {p3, p5, v3, v1, p4}, Lcom/jo0sef/flow/Ui;->tv(Landroid/content/Context;Ljava/lang/String;FZI)Landroid/widget/TextView;

    move-result-object p3

    const/high16 p4, 0x40800000    # 4.0f

    invoke-static {p4}, Lcom/jo0sef/flow/Ui;->dp(F)I

    move-result p4

    invoke-virtual {p3, v1, p4, v1, v1}, Landroid/widget/TextView;->setPaddingRelative(IIII)V

    const p4, 0x3f8ccccd    # 1.1f

    const/4 p5, 0x0

    invoke-virtual {p3, p5, p4}, Landroid/widget/TextView;->setLineSpacing(FF)V

    invoke-virtual {p2, p3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    const/high16 p3, 0x3f800000    # 1.0f

    invoke-static {p3}, Lcom/jo0sef/flow/Ui;->lpw(F)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object p3

    invoke-virtual {v0, p2, p3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    const/4 p2, -0x1

    const/4 p3, -0x2

    .line 83
    invoke-static {p2, p3}, Lcom/jo0sef/flow/Ui;->lp(II)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object p2

    const/high16 p3, 0x41400000    # 12.0f

    invoke-static {p2, p5, p3, p5, p5}, Lcom/jo0sef/flow/Ui;->margins(Landroid/widget/LinearLayout$LayoutParams;FFFF)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object p2

    invoke-virtual {p1, v0, p2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    return-void
.end method

.method synthetic lambda$build$0$com-jo0sef-flow-AddScreen(Landroid/widget/TextView;ILandroid/view/KeyEvent;)Z
    .locals 0

    .line 56
    invoke-virtual {p0}, Lcom/jo0sef/flow/AddScreen;->go()V

    const/4 p1, 0x1

    return p1
.end method

.method synthetic lambda$build$1$com-jo0sef-flow-AddScreen(Landroid/view/View;)V
    .locals 0

    .line 58
    invoke-virtual {p0}, Lcom/jo0sef/flow/AddScreen;->paste()V

    return-void
.end method

.method synthetic lambda$build$2$com-jo0sef-flow-AddScreen(Landroid/view/View;)V
    .locals 0

    .line 60
    invoke-virtual {p0}, Lcom/jo0sef/flow/AddScreen;->go()V

    return-void
.end method

.method synthetic lambda$build$3$com-jo0sef-flow-AddScreen(Landroid/view/View;)V
    .locals 0

    .line 63
    iget-object p1, p0, Lcom/jo0sef/flow/AddScreen;->a:Lcom/jo0sef/flow/MainActivity;

    invoke-virtual {p1}, Lcom/jo0sef/flow/MainActivity;->openBrowser()V

    return-void
.end method

.method synthetic lambda$build$5$com-jo0sef-flow-AddScreen(Landroid/view/View;)V
    .locals 3

    .line 67
    invoke-virtual {p1}, Landroid/view/View;->animate()Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    const v1, 0x3f6b851f    # 0.92f

    invoke-virtual {v0, v1}, Landroid/view/ViewPropertyAnimator;->scaleX(F)Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    invoke-virtual {v0, v1}, Landroid/view/ViewPropertyAnimator;->scaleY(F)Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    const-wide/16 v1, 0x50

    invoke-virtual {v0, v1, v2}, Landroid/view/ViewPropertyAnimator;->setDuration(J)Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    new-instance v1, Lcom/jo0sef/flow/AddScreen$$ExternalSyntheticLambda0;

    invoke-direct {v1, p1}, Lcom/jo0sef/flow/AddScreen$$ExternalSyntheticLambda0;-><init>(Landroid/view/View;)V

    invoke-virtual {v0, v1}, Landroid/view/ViewPropertyAnimator;->withEndAction(Ljava/lang/Runnable;)Landroid/view/ViewPropertyAnimator;

    move-result-object p1

    invoke-virtual {p1}, Landroid/view/ViewPropertyAnimator;->start()V

    iget-object p1, p0, Lcom/jo0sef/flow/AddScreen;->et:Landroid/widget/EditText;

    invoke-virtual {p1}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/String;->isEmpty()Z

    move-result p1

    if-eqz p1, :cond_0

    invoke-virtual {p0}, Lcom/jo0sef/flow/AddScreen;->paste()V

    iget-object p1, p0, Lcom/jo0sef/flow/AddScreen;->et:Landroid/widget/EditText;

    invoke-virtual {p1}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/String;->isEmpty()Z

    move-result p1

    if-eqz p1, :cond_0

    iget-object p1, p0, Lcom/jo0sef/flow/AddScreen;->a:Lcom/jo0sef/flow/MainActivity;

    const-string v0, "Copy a link first, then tap."

    const-string v1, "\u0627\u0646\u0633\u062e \u0631\u0627\u0628\u0637 \u0627\u0644\u0623\u0648\u0644 \u0648\u0628\u0639\u062f\u064a\u0646 \u0627\u0636\u063a\u0637."

    invoke-static {v0, v1}, Lcom/jo0sef/flow/S;->l(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-static {p1, v0}, Lcom/jo0sef/flow/Ui;->toast(Landroid/content/Context;Ljava/lang/String;)V

    return-void

    :cond_0
    invoke-virtual {p0}, Lcom/jo0sef/flow/AddScreen;->go()V

    return-void
.end method

.method paste()V
    .locals 2

    .line 86
    iget-object v0, p0, Lcom/jo0sef/flow/AddScreen;->a:Lcom/jo0sef/flow/MainActivity;

    const-string v1, "clipboard"

    invoke-virtual {v0, v1}, Lcom/jo0sef/flow/MainActivity;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/content/ClipboardManager;

    if-eqz v0, :cond_0

    .line 87
    invoke-virtual {v0}, Landroid/content/ClipboardManager;->hasPrimaryClip()Z

    move-result v1

    if-eqz v1, :cond_0

    invoke-virtual {v0}, Landroid/content/ClipboardManager;->getPrimaryClip()Landroid/content/ClipData;

    move-result-object v1

    invoke-virtual {v1}, Landroid/content/ClipData;->getItemCount()I

    move-result v1

    if-lez v1, :cond_0

    invoke-virtual {v0}, Landroid/content/ClipboardManager;->getPrimaryClip()Landroid/content/ClipData;

    move-result-object v0

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/content/ClipData;->getItemAt(I)Landroid/content/ClipData$Item;

    move-result-object v0

    iget-object v1, p0, Lcom/jo0sef/flow/AddScreen;->a:Lcom/jo0sef/flow/MainActivity;

    invoke-virtual {v0, v1}, Landroid/content/ClipData$Item;->coerceToText(Landroid/content/Context;)Ljava/lang/CharSequence;

    move-result-object v0

    if-eqz v0, :cond_0

    iget-object v1, p0, Lcom/jo0sef/flow/AddScreen;->et:Landroid/widget/EditText;

    invoke-interface {v0}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Landroid/widget/EditText;->setText(Ljava/lang/CharSequence;)V

    :cond_0
    return-void
.end method
