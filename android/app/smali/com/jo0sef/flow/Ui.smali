.class final Lcom/jo0sef/flow/Ui;
.super Ljava/lang/Object;
.source "Ui.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/jo0sef/flow/Ui$Pick;,
        Lcom/jo0sef/flow/Ui$Text;,
        Lcom/jo0sef/flow/Ui$Sw;,
        Lcom/jo0sef/flow/Ui$Aurora;
    }
.end annotation


# static fields
.field static density:F = 3.0f


# direct methods
.method static constructor <clinit>()V
    .locals 0

    return-void
.end method

.method constructor <init>()V
    .locals 0

    .line 28
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static act(Landroid/content/Context;)Landroid/app/Activity;
    .locals 1

    .line 173
    :goto_0
    instance-of v0, p0, Landroid/content/ContextWrapper;

    if-eqz v0, :cond_1

    instance-of v0, p0, Landroid/app/Activity;

    if-eqz v0, :cond_0

    check-cast p0, Landroid/app/Activity;

    return-object p0

    :cond_0
    check-cast p0, Landroid/content/ContextWrapper;

    invoke-virtual {p0}, Landroid/content/ContextWrapper;->getBaseContext()Landroid/content/Context;

    move-result-object p0

    goto :goto_0

    :cond_1
    const/4 p0, 0x0

    return-object p0
.end method

.method static alert(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)V
    .locals 0

    .line 93
    invoke-static {p0}, Lcom/jo0sef/flow/Ui;->builder(Landroid/content/Context;)Landroid/app/AlertDialog$Builder;

    move-result-object p0

    invoke-virtual {p0, p1}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object p0

    invoke-virtual {p0, p2}, Landroid/app/AlertDialog$Builder;->setMessage(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object p0

    const-string p1, "OK"

    const/4 p2, 0x0

    invoke-virtual {p0, p1, p2}, Landroid/app/AlertDialog$Builder;->setPositiveButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object p0

    invoke-virtual {p0}, Landroid/app/AlertDialog$Builder;->create()Landroid/app/AlertDialog;

    move-result-object p0

    invoke-static {p0}, Lcom/jo0sef/flow/Ui;->show(Landroid/app/AlertDialog;)Landroid/app/AlertDialog;

    return-void
.end method

.method static builder(Landroid/content/Context;)Landroid/app/AlertDialog$Builder;
    .locals 2

    .line 85
    new-instance v0, Landroid/app/AlertDialog$Builder;

    invoke-static {}, Lcom/jo0sef/flow/S;->light()Z

    move-result v1

    if-eqz v1, :cond_0

    const/4 v1, 0x5

    goto :goto_0

    :cond_0
    const/4 v1, 0x4

    :goto_0
    invoke-direct {v0, p0, v1}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;I)V

    return-object v0
.end method

.method static busy(Landroid/content/Context;Ljava/lang/String;)Landroid/app/AlertDialog;
    .locals 6

    .line 111
    new-instance v0, Landroid/widget/LinearLayout;

    invoke-direct {v0, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setOrientation(I)V

    const/16 v2, 0x10

    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->setGravity(I)V

    const/high16 v2, 0x41c00000    # 24.0f

    invoke-static {v2}, Lcom/jo0sef/flow/Ui;->dp(F)I

    move-result v3

    const/high16 v4, 0x41a00000    # 20.0f

    invoke-static {v4}, Lcom/jo0sef/flow/Ui;->dp(F)I

    move-result v5

    invoke-static {v2}, Lcom/jo0sef/flow/Ui;->dp(F)I

    move-result v2

    invoke-static {v4}, Lcom/jo0sef/flow/Ui;->dp(F)I

    move-result v4

    invoke-virtual {v0, v3, v5, v2, v4}, Landroid/widget/LinearLayout;->setPaddingRelative(IIII)V

    .line 112
    new-instance v2, Landroid/widget/ProgressBar;

    invoke-direct {v2, p0}, Landroid/widget/ProgressBar;-><init>(Landroid/content/Context;)V

    new-instance v3, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v4, 0x42200000    # 40.0f

    invoke-static {v4}, Lcom/jo0sef/flow/Ui;->dp(F)I

    move-result v5

    invoke-static {v4}, Lcom/jo0sef/flow/Ui;->dp(F)I

    move-result v4

    invoke-direct {v3, v5, v4}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v0, v2, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 113
    invoke-static {}, Lcom/jo0sef/flow/S;->light()Z

    move-result v2

    if-eqz v2, :cond_0

    const/high16 v2, -0x1000000

    goto :goto_0

    :cond_0
    const/4 v2, -0x1

    :goto_0
    const/high16 v3, 0x41700000    # 15.0f

    invoke-static {p0, p1, v3, v1, v2}, Lcom/jo0sef/flow/Ui;->tv(Landroid/content/Context;Ljava/lang/String;FZI)Landroid/widget/TextView;

    move-result-object p1

    const/high16 v2, 0x41800000    # 16.0f

    invoke-static {v2}, Lcom/jo0sef/flow/Ui;->dp(F)I

    move-result v2

    invoke-virtual {p1, v2, v1, v1, v1}, Landroid/widget/TextView;->setPaddingRelative(IIII)V

    invoke-virtual {v0, p1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 114
    invoke-static {p0}, Lcom/jo0sef/flow/Ui;->builder(Landroid/content/Context;)Landroid/app/AlertDialog$Builder;

    move-result-object p0

    invoke-virtual {p0, v0}, Landroid/app/AlertDialog$Builder;->setView(Landroid/view/View;)Landroid/app/AlertDialog$Builder;

    move-result-object p0

    invoke-virtual {p0, v1}, Landroid/app/AlertDialog$Builder;->setCancelable(Z)Landroid/app/AlertDialog$Builder;

    move-result-object p0

    invoke-virtual {p0}, Landroid/app/AlertDialog$Builder;->create()Landroid/app/AlertDialog;

    move-result-object p0

    .line 115
    invoke-static {p0}, Lcom/jo0sef/flow/Ui;->show(Landroid/app/AlertDialog;)Landroid/app/AlertDialog;

    move-result-object p0

    return-object p0
.end method

.method static button(Landroid/content/Context;Ljava/lang/String;Landroid/view/View$OnClickListener;)Landroid/widget/TextView;
    .locals 3

    const/4 v0, 0x1

    const/4 v1, -0x1

    const/high16 v2, 0x41800000    # 16.0f

    .line 71
    invoke-static {p0, p1, v2, v0, v1}, Lcom/jo0sef/flow/Ui;->tv(Landroid/content/Context;Ljava/lang/String;FZI)Landroid/widget/TextView;

    move-result-object p0

    const/16 p1, 0x11

    invoke-virtual {p0, p1}, Landroid/widget/TextView;->setGravity(I)V

    .line 72
    new-instance p1, Landroid/graphics/drawable/GradientDrawable;

    sget-object v0, Landroid/graphics/drawable/GradientDrawable$Orientation;->LEFT_RIGHT:Landroid/graphics/drawable/GradientDrawable$Orientation;

    invoke-static {}, Lcom/jo0sef/flow/S;->accent()I

    move-result v1

    invoke-static {}, Lcom/jo0sef/flow/S;->accent2()I

    move-result v2

    filled-new-array {v1, v2}, [I

    move-result-object v1

    invoke-direct {p1, v0, v1}, Landroid/graphics/drawable/GradientDrawable;-><init>(Landroid/graphics/drawable/GradientDrawable$Orientation;[I)V

    const/high16 v0, 0x41d00000    # 26.0f

    invoke-static {v0}, Lcom/jo0sef/flow/Ui;->dp(F)I

    move-result v0

    int-to-float v0, v0

    invoke-virtual {p1, v0}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V

    .line 73
    invoke-virtual {p0, p1}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    const/high16 p1, 0x41900000    # 18.0f

    invoke-static {p1}, Lcom/jo0sef/flow/Ui;->dp(F)I

    move-result v0

    const/4 v1, 0x0

    invoke-static {p1}, Lcom/jo0sef/flow/Ui;->dp(F)I

    move-result p1

    invoke-virtual {p0, v0, v1, p1, v1}, Landroid/widget/TextView;->setPaddingRelative(IIII)V

    const/high16 p1, 0x42500000    # 52.0f

    invoke-static {p1}, Lcom/jo0sef/flow/Ui;->dp(F)I

    move-result p1

    invoke-virtual {p0, p1}, Landroid/widget/TextView;->setMinHeight(I)V

    invoke-virtual {p0, p2}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    return-object p0
.end method

.method static chip(Landroid/content/Context;Ljava/lang/String;ZLandroid/view/View$OnClickListener;)Landroid/widget/TextView;
    .locals 3

    if-eqz p2, :cond_0

    const/4 v0, -0x1

    goto :goto_0

    .line 76
    :cond_0
    invoke-static {}, Lcom/jo0sef/flow/S;->text()I

    move-result v0

    :goto_0
    const/high16 v1, 0x41600000    # 14.0f

    const/4 v2, 0x1

    invoke-static {p0, p1, v1, v2, v0}, Lcom/jo0sef/flow/Ui;->tv(Landroid/content/Context;Ljava/lang/String;FZI)Landroid/widget/TextView;

    move-result-object p0

    const/16 p1, 0x11

    invoke-virtual {p0, p1}, Landroid/widget/TextView;->setGravity(I)V

    const/high16 p1, 0x41900000    # 18.0f

    if-eqz p2, :cond_1

    .line 77
    invoke-static {}, Lcom/jo0sef/flow/S;->accent()I

    move-result p2

    const v0, 0x3f59999a    # 0.85f

    invoke-static {p2, v0}, Lcom/jo0sef/flow/S;->alpha(IF)I

    move-result p2

    invoke-static {p0, p2, p1}, Lcom/jo0sef/flow/Ui;->pill(Landroid/view/View;IF)V

    goto :goto_1

    :cond_1
    invoke-static {p0, p1}, Lcom/jo0sef/flow/Ui;->glass(Landroid/view/View;F)V

    .line 78
    :goto_1
    invoke-static {v1}, Lcom/jo0sef/flow/Ui;->dp(F)I

    move-result p1

    const/high16 p2, 0x41000000    # 8.0f

    invoke-static {p2}, Lcom/jo0sef/flow/Ui;->dp(F)I

    move-result v0

    invoke-static {v1}, Lcom/jo0sef/flow/Ui;->dp(F)I

    move-result v1

    invoke-static {p2}, Lcom/jo0sef/flow/Ui;->dp(F)I

    move-result p2

    invoke-virtual {p0, p1, v0, v1, p2}, Landroid/widget/TextView;->setPaddingRelative(IIII)V

    invoke-virtual {p0, p3}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    return-object p0
.end method

.method static choose(Landroid/content/Context;Ljava/lang/String;[Ljava/lang/String;Lcom/jo0sef/flow/Ui$Pick;)V
    .locals 0

    .line 97
    invoke-static {p0}, Lcom/jo0sef/flow/Ui;->builder(Landroid/content/Context;)Landroid/app/AlertDialog$Builder;

    move-result-object p0

    invoke-virtual {p0, p1}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object p0

    new-instance p1, Lcom/jo0sef/flow/Ui$$ExternalSyntheticLambda2;

    invoke-direct {p1, p3}, Lcom/jo0sef/flow/Ui$$ExternalSyntheticLambda2;-><init>(Lcom/jo0sef/flow/Ui$Pick;)V

    invoke-virtual {p0, p2, p1}, Landroid/app/AlertDialog$Builder;->setItems([Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object p0

    const-string p1, "Cancel"

    invoke-static {p1}, Lcom/jo0sef/flow/S;->t(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    const/4 p2, 0x0

    invoke-virtual {p0, p1, p2}, Landroid/app/AlertDialog$Builder;->setNegativeButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object p0

    invoke-virtual {p0}, Landroid/app/AlertDialog$Builder;->create()Landroid/app/AlertDialog;

    move-result-object p0

    invoke-static {p0}, Lcom/jo0sef/flow/Ui;->show(Landroid/app/AlertDialog;)Landroid/app/AlertDialog;

    return-void
.end method

.method static confirm(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/Runnable;)V
    .locals 0

    .line 108
    invoke-static {p0}, Lcom/jo0sef/flow/Ui;->builder(Landroid/content/Context;)Landroid/app/AlertDialog$Builder;

    move-result-object p0

    invoke-virtual {p0, p1}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object p0

    invoke-virtual {p0, p2}, Landroid/app/AlertDialog$Builder;->setMessage(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object p0

    new-instance p1, Lcom/jo0sef/flow/Ui$$ExternalSyntheticLambda1;

    invoke-direct {p1, p4}, Lcom/jo0sef/flow/Ui$$ExternalSyntheticLambda1;-><init>(Ljava/lang/Runnable;)V

    invoke-virtual {p0, p3, p1}, Landroid/app/AlertDialog$Builder;->setPositiveButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object p0

    const-string p1, "Cancel"

    invoke-static {p1}, Lcom/jo0sef/flow/S;->t(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    const/4 p2, 0x0

    invoke-virtual {p0, p1, p2}, Landroid/app/AlertDialog$Builder;->setNegativeButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object p0

    invoke-virtual {p0}, Landroid/app/AlertDialog$Builder;->create()Landroid/app/AlertDialog;

    move-result-object p0

    invoke-static {p0}, Lcom/jo0sef/flow/Ui;->show(Landroid/app/AlertDialog;)Landroid/app/AlertDialog;

    return-void
.end method

.method static ctr(Landroid/widget/TextView;)Landroid/widget/TextView;
    .locals 1

    const/16 v0, 0x11

    .line 171
    invoke-virtual {p0, v0}, Landroid/widget/TextView;->setGravity(I)V

    const/4 v0, 0x4

    invoke-virtual {p0, v0}, Landroid/widget/TextView;->setTextAlignment(I)V

    return-object p0
.end method

.method static dp(F)I
    .locals 1

    .line 30
    sget v0, Lcom/jo0sef/flow/Ui;->density:F

    mul-float/2addr p0, v0

    invoke-static {p0}, Ljava/lang/Math;->round(F)I

    move-result p0

    return p0
.end method

.method static glass(Landroid/view/View;F)V
    .locals 8

    .line 43
    invoke-static {}, Lcom/jo0sef/flow/S;->glassFill()I

    move-result v0

    invoke-static {v0, p1}, Lcom/jo0sef/flow/Ui;->rect(IF)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v0

    .line 44
    new-instance v1, Landroid/graphics/drawable/GradientDrawable;

    sget-object v2, Landroid/graphics/drawable/GradientDrawable$Orientation;->TOP_BOTTOM:Landroid/graphics/drawable/GradientDrawable$Orientation;

    const/4 v3, 0x2

    new-array v4, v3, [I

    invoke-static {}, Lcom/jo0sef/flow/S;->light()Z

    move-result v5

    if-eqz v5, :cond_0

    const v5, 0x66ffffff

    goto :goto_0

    :cond_0
    const v5, 0x22ffffff

    :goto_0
    const/4 v6, 0x0

    aput v5, v4, v6

    const v5, 0xffffff

    const/4 v7, 0x1

    aput v5, v4, v7

    invoke-direct {v1, v2, v4}, Landroid/graphics/drawable/GradientDrawable;-><init>(Landroid/graphics/drawable/GradientDrawable$Orientation;[I)V

    .line 45
    invoke-static {p1}, Lcom/jo0sef/flow/Ui;->dp(F)I

    move-result v2

    int-to-float v2, v2

    invoke-virtual {v1, v2}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V

    .line 46
    new-instance v2, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {v2}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    invoke-virtual {v2, v6}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    invoke-static {p1}, Lcom/jo0sef/flow/Ui;->dp(F)I

    move-result p1

    int-to-float p1, p1

    invoke-virtual {v2, p1}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V

    const p1, 0x3f4ccccd    # 0.8f

    invoke-static {p1}, Lcom/jo0sef/flow/Ui;->dp(F)I

    move-result p1

    invoke-static {v7, p1}, Ljava/lang/Math;->max(II)I

    move-result p1

    invoke-static {}, Lcom/jo0sef/flow/S;->glassStroke()I

    move-result v4

    invoke-virtual {v2, p1, v4}, Landroid/graphics/drawable/GradientDrawable;->setStroke(II)V

    .line 47
    new-instance p1, Landroid/graphics/drawable/LayerDrawable;

    const/4 v4, 0x3

    new-array v4, v4, [Landroid/graphics/drawable/Drawable;

    aput-object v0, v4, v6

    aput-object v1, v4, v7

    aput-object v2, v4, v3

    invoke-direct {p1, v4}, Landroid/graphics/drawable/LayerDrawable;-><init>([Landroid/graphics/drawable/Drawable;)V

    invoke-virtual {p0, p1}, Landroid/view/View;->setBackground(Landroid/graphics/drawable/Drawable;)V

    return-void
.end method

.method static icon(Landroid/content/Context;IFI)Landroid/widget/ImageView;
    .locals 1

    .line 53
    new-instance v0, Landroid/widget/ImageView;

    invoke-direct {v0, p0}, Landroid/widget/ImageView;-><init>(Landroid/content/Context;)V

    invoke-virtual {v0, p1}, Landroid/widget/ImageView;->setImageResource(I)V

    invoke-virtual {v0, p3}, Landroid/widget/ImageView;->setColorFilter(I)V

    .line 54
    sget-object p0, Landroid/widget/ImageView$ScaleType;->FIT_CENTER:Landroid/widget/ImageView$ScaleType;

    invoke-virtual {v0, p0}, Landroid/widget/ImageView;->setScaleType(Landroid/widget/ImageView$ScaleType;)V

    .line 55
    new-instance p0, Landroid/widget/LinearLayout$LayoutParams;

    invoke-static {p2}, Lcom/jo0sef/flow/Ui;->dp(F)I

    move-result p1

    invoke-static {p2}, Lcom/jo0sef/flow/Ui;->dp(F)I

    move-result p2

    invoke-direct {p0, p1, p2}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v0, p0}, Landroid/widget/ImageView;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    return-object v0
.end method

.method static iconBtn(Landroid/content/Context;IFFILandroid/view/View$OnClickListener;)Landroid/widget/ImageView;
    .locals 1

    .line 59
    new-instance v0, Landroid/widget/ImageView;

    invoke-direct {v0, p0}, Landroid/widget/ImageView;-><init>(Landroid/content/Context;)V

    invoke-virtual {v0, p1}, Landroid/widget/ImageView;->setImageResource(I)V

    invoke-virtual {v0, p4}, Landroid/widget/ImageView;->setColorFilter(I)V

    sub-float p0, p2, p3

    const/high16 p1, 0x40000000    # 2.0f

    div-float/2addr p0, p1

    .line 60
    invoke-static {p0}, Lcom/jo0sef/flow/Ui;->dp(F)I

    move-result p0

    invoke-virtual {v0, p0, p0, p0, p0}, Landroid/widget/ImageView;->setPaddingRelative(IIII)V

    sget-object p0, Landroid/widget/ImageView$ScaleType;->FIT_CENTER:Landroid/widget/ImageView$ScaleType;

    invoke-virtual {v0, p0}, Landroid/widget/ImageView;->setScaleType(Landroid/widget/ImageView$ScaleType;)V

    .line 61
    new-instance p0, Landroid/widget/LinearLayout$LayoutParams;

    invoke-static {p2}, Lcom/jo0sef/flow/Ui;->dp(F)I

    move-result p1

    invoke-static {p2}, Lcom/jo0sef/flow/Ui;->dp(F)I

    move-result p2

    invoke-direct {p0, p1, p2}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v0, p0}, Landroid/widget/ImageView;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 62
    invoke-virtual {v0, p5}, Landroid/widget/ImageView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    return-object v0
.end method

.method static input(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lcom/jo0sef/flow/Ui$Text;)V
    .locals 5

    .line 101
    new-instance v0, Landroid/widget/EditText;

    invoke-direct {v0, p0}, Landroid/widget/EditText;-><init>(Landroid/content/Context;)V

    invoke-virtual {v0, p2}, Landroid/widget/EditText;->setText(Ljava/lang/CharSequence;)V

    const/4 p2, 0x1

    invoke-virtual {v0, p2}, Landroid/widget/EditText;->setSingleLine(Z)V

    invoke-virtual {v0, p2}, Landroid/widget/EditText;->setInputType(I)V

    .line 102
    invoke-static {}, Lcom/jo0sef/flow/S;->light()Z

    move-result v1

    if-eqz v1, :cond_0

    const/high16 v1, -0x1000000

    goto :goto_0

    :cond_0
    const/4 v1, -0x1

    :goto_0
    invoke-virtual {v0, v1}, Landroid/widget/EditText;->setTextColor(I)V

    invoke-virtual {v0, p2}, Landroid/widget/EditText;->setSelectAllOnFocus(Z)V

    .line 103
    new-instance p2, Landroid/widget/FrameLayout;

    invoke-direct {p2, p0}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;)V

    const/high16 v1, 0x41a00000    # 20.0f

    invoke-static {v1}, Lcom/jo0sef/flow/Ui;->dp(F)I

    move-result v2

    const/high16 v3, 0x41000000    # 8.0f

    invoke-static {v3}, Lcom/jo0sef/flow/Ui;->dp(F)I

    move-result v3

    invoke-static {v1}, Lcom/jo0sef/flow/Ui;->dp(F)I

    move-result v1

    const/4 v4, 0x0

    invoke-virtual {p2, v2, v3, v1, v4}, Landroid/widget/FrameLayout;->setPaddingRelative(IIII)V

    invoke-virtual {p2, v0}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;)V

    .line 104
    invoke-static {p0}, Lcom/jo0sef/flow/Ui;->builder(Landroid/content/Context;)Landroid/app/AlertDialog$Builder;

    move-result-object p0

    invoke-virtual {p0, p1}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object p0

    invoke-virtual {p0, p2}, Landroid/app/AlertDialog$Builder;->setView(Landroid/view/View;)Landroid/app/AlertDialog$Builder;

    move-result-object p0

    new-instance p1, Lcom/jo0sef/flow/Ui$$ExternalSyntheticLambda0;

    invoke-direct {p1, p4, v0}, Lcom/jo0sef/flow/Ui$$ExternalSyntheticLambda0;-><init>(Lcom/jo0sef/flow/Ui$Text;Landroid/widget/EditText;)V

    invoke-virtual {p0, p3, p1}, Landroid/app/AlertDialog$Builder;->setPositiveButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object p0

    const-string p1, "Cancel"

    invoke-static {p1}, Lcom/jo0sef/flow/S;->t(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    const/4 p2, 0x0

    invoke-virtual {p0, p1, p2}, Landroid/app/AlertDialog$Builder;->setNegativeButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object p0

    invoke-virtual {p0}, Landroid/app/AlertDialog$Builder;->create()Landroid/app/AlertDialog;

    move-result-object p0

    invoke-static {p0}, Lcom/jo0sef/flow/Ui;->show(Landroid/app/AlertDialog;)Landroid/app/AlertDialog;

    .line 105
    invoke-virtual {v0}, Landroid/widget/EditText;->requestFocus()Z

    return-void
.end method

.method static synthetic lambda$choose$0(Lcom/jo0sef/flow/Ui$Pick;Landroid/content/DialogInterface;I)V
    .locals 0

    .line 97
    invoke-interface {p0, p2}, Lcom/jo0sef/flow/Ui$Pick;->on(I)V

    return-void
.end method

.method static synthetic lambda$confirm$2(Ljava/lang/Runnable;Landroid/content/DialogInterface;I)V
    .locals 0

    .line 108
    invoke-interface {p0}, Ljava/lang/Runnable;->run()V

    return-void
.end method

.method static synthetic lambda$input$1(Lcom/jo0sef/flow/Ui$Text;Landroid/widget/EditText;Landroid/content/DialogInterface;I)V
    .locals 0

    .line 104
    invoke-virtual {p1}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p1

    invoke-interface {p0, p1}, Lcom/jo0sef/flow/Ui$Text;->on(Ljava/lang/String;)V

    return-void
.end method

.method static lighten(IF)I
    .locals 4

    .line 49
    invoke-static {p0}, Landroid/graphics/Color;->red(I)I

    move-result v0

    invoke-static {p0}, Landroid/graphics/Color;->green(I)I

    move-result v1

    invoke-static {p0}, Landroid/graphics/Color;->blue(I)I

    move-result v2

    invoke-static {p0}, Landroid/graphics/Color;->alpha(I)I

    move-result p0

    int-to-float v3, v0

    rsub-int v0, v0, 0xff

    int-to-float v0, v0

    mul-float/2addr v0, p1

    add-float/2addr v3, v0

    float-to-int v0, v3

    int-to-float v3, v1

    rsub-int v1, v1, 0xff

    int-to-float v1, v1

    mul-float/2addr v1, p1

    add-float/2addr v3, v1

    float-to-int v1, v3

    int-to-float v3, v2

    rsub-int v2, v2, 0xff

    int-to-float v2, v2

    mul-float/2addr v2, p1

    add-float/2addr v3, v2

    float-to-int p1, v3

    invoke-static {p0, v0, v1, p1}, Landroid/graphics/Color;->argb(IIII)I

    move-result p0

    return p0
.end method

.method static lp(II)Landroid/widget/LinearLayout$LayoutParams;
    .locals 1

    .line 65
    new-instance v0, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v0, p0, p1}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    return-object v0
.end method

.method static lpw(F)Landroid/widget/LinearLayout$LayoutParams;
    .locals 3

    .line 66
    new-instance v0, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v1, 0x0

    const/4 v2, -0x2

    invoke-direct {v0, v1, v2, p0}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    return-object v0
.end method

.method static margins(Landroid/widget/LinearLayout$LayoutParams;FFFF)Landroid/widget/LinearLayout$LayoutParams;
    .locals 1

    .line 67
    invoke-static {p2}, Lcom/jo0sef/flow/Ui;->dp(F)I

    move-result p2

    invoke-static {p4}, Lcom/jo0sef/flow/Ui;->dp(F)I

    move-result p4

    const/4 v0, 0x0

    invoke-virtual {p0, v0, p2, v0, p4}, Landroid/widget/LinearLayout$LayoutParams;->setMargins(IIII)V

    invoke-static {p1}, Lcom/jo0sef/flow/Ui;->dp(F)I

    move-result p1

    invoke-virtual {p0, p1}, Landroid/widget/LinearLayout$LayoutParams;->setMarginStart(I)V

    invoke-static {p3}, Lcom/jo0sef/flow/Ui;->dp(F)I

    move-result p1

    invoke-virtual {p0, p1}, Landroid/widget/LinearLayout$LayoutParams;->setMarginEnd(I)V

    return-object p0
.end method

.method static pill(Landroid/view/View;IF)V
    .locals 0

    .line 50
    invoke-static {p1, p2}, Lcom/jo0sef/flow/Ui;->rect(IF)Landroid/graphics/drawable/GradientDrawable;

    move-result-object p1

    invoke-virtual {p0, p1}, Landroid/view/View;->setBackground(Landroid/graphics/drawable/Drawable;)V

    return-void
.end method

.method static rect(IF)Landroid/graphics/drawable/GradientDrawable;
    .locals 1

    .line 39
    new-instance v0, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {v0}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    invoke-virtual {v0, p0}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    invoke-static {p1}, Lcom/jo0sef/flow/Ui;->dp(F)I

    move-result p0

    int-to-float p0, p0

    invoke-virtual {v0, p0}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V

    return-object v0
.end method

.method static show(Landroid/app/AlertDialog;)Landroid/app/AlertDialog;
    .locals 2

    .line 88
    invoke-virtual {p0}, Landroid/app/AlertDialog;->show()V

    .line 89
    :try_start_0
    invoke-virtual {p0}, Landroid/app/AlertDialog;->getWindow()Landroid/view/Window;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/Window;->getDecorView()Landroid/view/View;

    move-result-object v0

    invoke-static {}, Lcom/jo0sef/flow/S;->isAr()Z

    move-result v1

    if-eqz v1, :cond_0

    const/4 v1, 0x1

    goto :goto_0

    :cond_0
    const/4 v1, 0x0

    :goto_0
    invoke-virtual {v0, v1}, Landroid/view/View;->setLayoutDirection(I)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    :catch_0
    return-object p0
.end method

.method static space(Landroid/content/Context;FF)Landroid/view/View;
    .locals 1

    .line 64
    new-instance v0, Landroid/view/View;

    invoke-direct {v0, p0}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    new-instance p0, Landroid/widget/LinearLayout$LayoutParams;

    invoke-static {p1}, Lcom/jo0sef/flow/Ui;->dp(F)I

    move-result p1

    invoke-static {p2}, Lcom/jo0sef/flow/Ui;->dp(F)I

    move-result p2

    invoke-direct {p0, p1, p2}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v0, p0}, Landroid/view/View;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    return-object v0
.end method

.method static toast(Landroid/content/Context;Ljava/lang/String;)V
    .locals 1

    const/4 v0, 0x0

    .line 81
    invoke-static {p0, p1, v0}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p0

    invoke-virtual {p0}, Landroid/widget/Toast;->show()V

    return-void
.end method

.method static tv(Landroid/content/Context;Ljava/lang/String;FZ)Landroid/widget/TextView;
    .locals 1

    .line 37
    invoke-static {}, Lcom/jo0sef/flow/S;->text()I

    move-result v0

    invoke-static {p0, p1, p2, p3, v0}, Lcom/jo0sef/flow/Ui;->tv(Landroid/content/Context;Ljava/lang/String;FZI)Landroid/widget/TextView;

    move-result-object p0

    return-object p0
.end method

.method static tv(Landroid/content/Context;Ljava/lang/String;FZI)Landroid/widget/TextView;
    .locals 1

    .line 33
    new-instance v0, Landroid/widget/TextView;

    invoke-direct {v0, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    invoke-virtual {v0, p2}, Landroid/widget/TextView;->setTextSize(F)V

    invoke-virtual {v0, p4}, Landroid/widget/TextView;->setTextColor(I)V

    .line 34
    sget-object p0, Landroid/graphics/Typeface;->DEFAULT:Landroid/graphics/Typeface;

    invoke-virtual {v0, p0, p3}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;I)V

    const/4 p0, 0x0

    invoke-virtual {v0, p0}, Landroid/widget/TextView;->setIncludeFontPadding(Z)V

    invoke-static {}, Lcom/jo0sef/flow/S;->isAr()Z

    move-result p0

    if-eqz p0, :cond_0

    const/4 p0, 0x4

    goto :goto_0

    :cond_0
    const/4 p0, 0x3

    :goto_0
    invoke-virtual {v0, p0}, Landroid/widget/TextView;->setTextDirection(I)V

    return-object v0
.end method
