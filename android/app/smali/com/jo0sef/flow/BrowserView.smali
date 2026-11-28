.class Lcom/jo0sef/flow/BrowserView;
.super Landroid/widget/FrameLayout;
.source "BrowserView.java"


# static fields
.field static final ENGINES:[Ljava/lang/String;


# instance fields
.field final a:Lcom/jo0sef/flow/MainActivity;

.field back:Landroid/widget/ImageView;

.field field:Landroid/widget/EditText;

.field fwd:Landroid/widget/ImageView;

.field toast:Landroid/widget/TextView;

.field web:Landroid/webkit/WebView;


# direct methods
.method static constructor <clinit>()V
    .locals 3

    const-string v0, "https://www.bing.com/search?q="

    const-string v1, "https://duckduckgo.com/?q="

    const-string v2, "https://www.google.com/search?q="

    .line 23
    filled-new-array {v2, v0, v1}, [Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/jo0sef/flow/BrowserView;->ENGINES:[Ljava/lang/String;

    return-void
.end method

.method constructor <init>(Lcom/jo0sef/flow/MainActivity;)V
    .locals 14

    .line 25
    invoke-direct {p0, p1}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;)V

    iput-object p1, p0, Lcom/jo0sef/flow/BrowserView;->a:Lcom/jo0sef/flow/MainActivity;

    invoke-static {}, Lcom/jo0sef/flow/S;->bg()I

    move-result v0

    invoke-virtual {p0, v0}, Lcom/jo0sef/flow/BrowserView;->setBackgroundColor(I)V

    const/4 v0, 0x1

    invoke-virtual {p0, v0}, Lcom/jo0sef/flow/BrowserView;->setClickable(Z)V

    .line 26
    new-instance v1, Landroid/webkit/WebView;

    invoke-direct {v1, p1}, Landroid/webkit/WebView;-><init>(Landroid/content/Context;)V

    iput-object v1, p0, Lcom/jo0sef/flow/BrowserView;->web:Landroid/webkit/WebView;

    invoke-virtual {v1}, Landroid/webkit/WebView;->getSettings()Landroid/webkit/WebSettings;

    move-result-object v1

    invoke-virtual {v1, v0}, Landroid/webkit/WebSettings;->setJavaScriptEnabled(Z)V

    invoke-virtual {v1, v0}, Landroid/webkit/WebSettings;->setDomStorageEnabled(Z)V

    invoke-virtual {v1, v0}, Landroid/webkit/WebSettings;->setSupportZoom(Z)V

    invoke-virtual {v1, v0}, Landroid/webkit/WebSettings;->setBuiltInZoomControls(Z)V

    const/4 v2, 0x0

    invoke-virtual {v1, v2}, Landroid/webkit/WebSettings;->setDisplayZoomControls(Z)V

    .line 27
    iget-object v1, p0, Lcom/jo0sef/flow/BrowserView;->web:Landroid/webkit/WebView;

    new-instance v3, Lcom/jo0sef/flow/BrowserView$1;

    invoke-direct {v3, p0}, Lcom/jo0sef/flow/BrowserView$1;-><init>(Lcom/jo0sef/flow/BrowserView;)V

    invoke-virtual {v1, v3}, Landroid/webkit/WebView;->setWebViewClient(Landroid/webkit/WebViewClient;)V

    .line 32
    iget-object v1, p0, Lcom/jo0sef/flow/BrowserView;->web:Landroid/webkit/WebView;

    new-instance v3, Landroid/webkit/WebChromeClient;

    invoke-direct {v3}, Landroid/webkit/WebChromeClient;-><init>()V

    invoke-virtual {v1, v3}, Landroid/webkit/WebView;->setWebChromeClient(Landroid/webkit/WebChromeClient;)V

    .line 33
    iget-object v1, p0, Lcom/jo0sef/flow/BrowserView;->web:Landroid/webkit/WebView;

    new-instance v3, Lcom/jo0sef/flow/BrowserView$$ExternalSyntheticLambda0;

    invoke-direct {v3, p0}, Lcom/jo0sef/flow/BrowserView$$ExternalSyntheticLambda0;-><init>(Lcom/jo0sef/flow/BrowserView;)V

    invoke-virtual {v1, v3}, Landroid/webkit/WebView;->setDownloadListener(Landroid/webkit/DownloadListener;)V

    .line 34
    iget-object v1, p0, Lcom/jo0sef/flow/BrowserView;->web:Landroid/webkit/WebView;

    new-instance v3, Landroid/widget/FrameLayout$LayoutParams;

    const/4 v4, -0x1

    invoke-direct {v3, v4, v4}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    invoke-virtual {p0, v1, v3}, Lcom/jo0sef/flow/BrowserView;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 36
    new-instance v1, Landroid/widget/LinearLayout;

    invoke-direct {v1, p1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/16 v3, 0x10

    invoke-virtual {v1, v3}, Landroid/widget/LinearLayout;->setGravity(I)V

    const/high16 v3, 0x40c00000    # 6.0f

    invoke-static {v3}, Lcom/jo0sef/flow/Ui;->dp(F)I

    move-result v5

    invoke-static {v3}, Lcom/jo0sef/flow/Ui;->dp(F)I

    move-result v6

    invoke-virtual {v1, v5, v2, v6, v2}, Landroid/widget/LinearLayout;->setPaddingRelative(IIII)V

    const/high16 v5, 0x41b00000    # 22.0f

    invoke-static {v1, v5}, Lcom/jo0sef/flow/Ui;->glass(Landroid/view/View;F)V

    const v7, 0x7f020007

    const/high16 v8, 0x42200000    # 40.0f

    const/high16 v9, 0x41900000    # 18.0f

    .line 37
    invoke-static {}, Lcom/jo0sef/flow/S;->text()I

    move-result v10

    new-instance v11, Lcom/jo0sef/flow/BrowserView$$ExternalSyntheticLambda1;

    invoke-direct {v11, p0}, Lcom/jo0sef/flow/BrowserView$$ExternalSyntheticLambda1;-><init>(Lcom/jo0sef/flow/BrowserView;)V

    move-object v6, p1

    invoke-static/range {v6 .. v11}, Lcom/jo0sef/flow/Ui;->iconBtn(Landroid/content/Context;IFFILandroid/view/View$OnClickListener;)Landroid/widget/ImageView;

    move-result-object v5

    invoke-virtual {v1, v5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 38
    new-instance v5, Landroid/widget/EditText;

    invoke-direct {v5, p1}, Landroid/widget/EditText;-><init>(Landroid/content/Context;)V

    iput-object v5, p0, Lcom/jo0sef/flow/BrowserView;->field:Landroid/widget/EditText;

    const-string v6, "Search or enter a web address"

    const-string v7, "\u0627\u0628\u062d\u062b \u0623\u0648 \u0627\u0643\u062a\u0628 \u0639\u0646\u0648\u0627\u0646 \u0645\u0648\u0642\u0639"

    invoke-static {v6, v7}, Lcom/jo0sef/flow/S;->l(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v5, v6}, Landroid/widget/EditText;->setHint(Ljava/lang/CharSequence;)V

    iget-object v5, p0, Lcom/jo0sef/flow/BrowserView;->field:Landroid/widget/EditText;

    invoke-static {}, Lcom/jo0sef/flow/S;->sub()I

    move-result v6

    invoke-virtual {v5, v6}, Landroid/widget/EditText;->setHintTextColor(I)V

    iget-object v5, p0, Lcom/jo0sef/flow/BrowserView;->field:Landroid/widget/EditText;

    invoke-static {}, Lcom/jo0sef/flow/S;->text()I

    move-result v6

    invoke-virtual {v5, v6}, Landroid/widget/EditText;->setTextColor(I)V

    iget-object v5, p0, Lcom/jo0sef/flow/BrowserView;->field:Landroid/widget/EditText;

    const/high16 v6, 0x41700000    # 15.0f

    invoke-virtual {v5, v6}, Landroid/widget/EditText;->setTextSize(F)V

    iget-object v5, p0, Lcom/jo0sef/flow/BrowserView;->field:Landroid/widget/EditText;

    invoke-virtual {v5, v0}, Landroid/widget/EditText;->setSingleLine(Z)V

    iget-object v5, p0, Lcom/jo0sef/flow/BrowserView;->field:Landroid/widget/EditText;

    const/4 v6, 0x0

    invoke-virtual {v5, v6}, Landroid/widget/EditText;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 39
    iget-object v5, p0, Lcom/jo0sef/flow/BrowserView;->field:Landroid/widget/EditText;

    const/16 v6, 0x11

    invoke-virtual {v5, v6}, Landroid/widget/EditText;->setInputType(I)V

    iget-object v5, p0, Lcom/jo0sef/flow/BrowserView;->field:Landroid/widget/EditText;

    const/4 v7, 0x2

    invoke-virtual {v5, v7}, Landroid/widget/EditText;->setImeOptions(I)V

    .line 40
    iget-object v5, p0, Lcom/jo0sef/flow/BrowserView;->field:Landroid/widget/EditText;

    new-instance v7, Lcom/jo0sef/flow/BrowserView$$ExternalSyntheticLambda2;

    invoke-direct {v7, p0}, Lcom/jo0sef/flow/BrowserView$$ExternalSyntheticLambda2;-><init>(Lcom/jo0sef/flow/BrowserView;)V

    invoke-virtual {v5, v7}, Landroid/widget/EditText;->setOnEditorActionListener(Landroid/widget/TextView$OnEditorActionListener;)V

    .line 41
    iget-object v5, p0, Lcom/jo0sef/flow/BrowserView;->field:Landroid/widget/EditText;

    const/high16 v7, 0x3f800000    # 1.0f

    invoke-static {v7}, Lcom/jo0sef/flow/Ui;->lpw(F)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v7

    invoke-virtual {v1, v5, v7}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    const v9, 0x7f02001e

    const/high16 v10, 0x42200000    # 40.0f

    const/high16 v11, 0x41900000    # 18.0f

    invoke-static {}, Lcom/jo0sef/flow/S;->text()I

    move-result v12

    new-instance v13, Lcom/jo0sef/flow/BrowserView$$ExternalSyntheticLambda3;

    invoke-direct {v13, p0}, Lcom/jo0sef/flow/BrowserView$$ExternalSyntheticLambda3;-><init>(Lcom/jo0sef/flow/BrowserView;)V

    move-object v8, p1

    invoke-static/range {v8 .. v13}, Lcom/jo0sef/flow/Ui;->iconBtn(Landroid/content/Context;IFFILandroid/view/View$OnClickListener;)Landroid/widget/ImageView;

    move-result-object v5

    invoke-virtual {v1, v5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 42
    new-instance v5, Landroid/widget/FrameLayout$LayoutParams;

    const/high16 v7, 0x42400000    # 48.0f

    invoke-static {v7}, Lcom/jo0sef/flow/Ui;->dp(F)I

    move-result v7

    const/16 v8, 0x30

    invoke-direct {v5, v4, v7, v8}, Landroid/widget/FrameLayout$LayoutParams;-><init>(III)V

    const/high16 v7, 0x41400000    # 12.0f

    invoke-static {v7}, Lcom/jo0sef/flow/Ui;->dp(F)I

    move-result v8

    iget v9, p1, Lcom/jo0sef/flow/MainActivity;->topInset:I

    invoke-static {v3}, Lcom/jo0sef/flow/Ui;->dp(F)I

    move-result v3

    add-int/2addr v9, v3

    invoke-static {v7}, Lcom/jo0sef/flow/Ui;->dp(F)I

    move-result v3

    invoke-virtual {v5, v8, v9, v3, v2}, Landroid/widget/FrameLayout$LayoutParams;->setMargins(IIII)V

    invoke-virtual {p0, v1, v5}, Lcom/jo0sef/flow/BrowserView;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 43
    iget-object v1, p0, Lcom/jo0sef/flow/BrowserView;->web:Landroid/webkit/WebView;

    invoke-virtual {v1}, Landroid/webkit/WebView;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v1

    check-cast v1, Landroid/widget/FrameLayout$LayoutParams;

    iget v3, p1, Lcom/jo0sef/flow/MainActivity;->topInset:I

    const/high16 v5, 0x42700000    # 60.0f

    invoke-static {v5}, Lcom/jo0sef/flow/Ui;->dp(F)I

    move-result v7

    add-int/2addr v3, v7

    iput v3, v1, Landroid/widget/FrameLayout$LayoutParams;->topMargin:I

    iget-object v1, p0, Lcom/jo0sef/flow/BrowserView;->web:Landroid/webkit/WebView;

    invoke-virtual {v1}, Landroid/webkit/WebView;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v1

    check-cast v1, Landroid/widget/FrameLayout$LayoutParams;

    iget v3, p1, Lcom/jo0sef/flow/MainActivity;->bottomInset:I

    const/high16 v7, 0x42980000    # 76.0f

    invoke-static {v7}, Lcom/jo0sef/flow/Ui;->dp(F)I

    move-result v7

    add-int/2addr v3, v7

    iput v3, v1, Landroid/widget/FrameLayout$LayoutParams;->bottomMargin:I

    .line 45
    new-instance v1, Landroid/widget/LinearLayout;

    invoke-direct {v1, p1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    invoke-virtual {v1, v6}, Landroid/widget/LinearLayout;->setGravity(I)V

    const/high16 v3, 0x41e00000    # 28.0f

    invoke-static {v1, v3}, Lcom/jo0sef/flow/Ui;->glass(Landroid/view/View;F)V

    const v8, 0x7f020001

    const/high16 v9, 0x42700000    # 60.0f

    const/high16 v10, 0x41c00000    # 24.0f

    .line 46
    invoke-static {}, Lcom/jo0sef/flow/S;->text()I

    move-result v11

    new-instance v12, Lcom/jo0sef/flow/BrowserView$$ExternalSyntheticLambda4;

    invoke-direct {v12, p0}, Lcom/jo0sef/flow/BrowserView$$ExternalSyntheticLambda4;-><init>(Lcom/jo0sef/flow/BrowserView;)V

    move-object v7, p1

    invoke-static/range {v7 .. v12}, Lcom/jo0sef/flow/Ui;->iconBtn(Landroid/content/Context;IFFILandroid/view/View$OnClickListener;)Landroid/widget/ImageView;

    move-result-object v3

    iput-object v3, p0, Lcom/jo0sef/flow/BrowserView;->back:Landroid/widget/ImageView;

    .line 47
    invoke-static {}, Lcom/jo0sef/flow/S;->text()I

    move-result v11

    new-instance v12, Lcom/jo0sef/flow/BrowserView$$ExternalSyntheticLambda5;

    invoke-direct {v12, p0}, Lcom/jo0sef/flow/BrowserView$$ExternalSyntheticLambda5;-><init>(Lcom/jo0sef/flow/BrowserView;)V

    invoke-static/range {v7 .. v12}, Lcom/jo0sef/flow/Ui;->iconBtn(Landroid/content/Context;IFFILandroid/view/View$OnClickListener;)Landroid/widget/ImageView;

    move-result-object v3

    iput-object v3, p0, Lcom/jo0sef/flow/BrowserView;->fwd:Landroid/widget/ImageView;

    const/high16 v7, -0x40800000    # -1.0f

    invoke-virtual {v3, v7}, Landroid/widget/ImageView;->setScaleX(F)V

    .line 48
    new-instance v3, Landroid/widget/ImageView;

    invoke-direct {v3, p1}, Landroid/widget/ImageView;-><init>(Landroid/content/Context;)V

    const v7, 0x7f020009

    invoke-virtual {v3, v7}, Landroid/widget/ImageView;->setImageResource(I)V

    invoke-virtual {v3, v4}, Landroid/widget/ImageView;->setColorFilter(I)V

    const/high16 v7, 0x41500000    # 13.0f

    invoke-static {v7}, Lcom/jo0sef/flow/Ui;->dp(F)I

    move-result v8

    invoke-static {v7}, Lcom/jo0sef/flow/Ui;->dp(F)I

    move-result v9

    invoke-static {v7}, Lcom/jo0sef/flow/Ui;->dp(F)I

    move-result v10

    invoke-static {v7}, Lcom/jo0sef/flow/Ui;->dp(F)I

    move-result v7

    invoke-virtual {v3, v8, v9, v10, v7}, Landroid/widget/ImageView;->setPaddingRelative(IIII)V

    .line 49
    new-instance v7, Landroid/graphics/drawable/GradientDrawable;

    sget-object v8, Landroid/graphics/drawable/GradientDrawable$Orientation;->TL_BR:Landroid/graphics/drawable/GradientDrawable$Orientation;

    invoke-static {}, Lcom/jo0sef/flow/S;->accent()I

    move-result v9

    invoke-static {}, Lcom/jo0sef/flow/S;->accent2()I

    move-result v10

    filled-new-array {v9, v10}, [I

    move-result-object v9

    invoke-direct {v7, v8, v9}, Landroid/graphics/drawable/GradientDrawable;-><init>(Landroid/graphics/drawable/GradientDrawable$Orientation;[I)V

    invoke-virtual {v7, v0}, Landroid/graphics/drawable/GradientDrawable;->setShape(I)V

    invoke-virtual {v3, v7}, Landroid/widget/ImageView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    new-instance v7, Lcom/jo0sef/flow/BrowserView$$ExternalSyntheticLambda6;

    invoke-direct {v7, p0}, Lcom/jo0sef/flow/BrowserView$$ExternalSyntheticLambda6;-><init>(Lcom/jo0sef/flow/BrowserView;)V

    invoke-virtual {v3, v7}, Landroid/widget/ImageView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 50
    iget-object v7, p0, Lcom/jo0sef/flow/BrowserView;->back:Landroid/widget/ImageView;

    invoke-virtual {v1, v7}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    const/high16 v7, 0x42480000    # 50.0f

    invoke-static {v7}, Lcom/jo0sef/flow/Ui;->dp(F)I

    move-result v8

    invoke-static {v7}, Lcom/jo0sef/flow/Ui;->dp(F)I

    move-result v7

    invoke-static {v8, v7}, Lcom/jo0sef/flow/Ui;->lp(II)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v7

    const/high16 v8, 0x41d00000    # 26.0f

    invoke-static {v8}, Lcom/jo0sef/flow/Ui;->dp(F)I

    move-result v9

    invoke-static {v8}, Lcom/jo0sef/flow/Ui;->dp(F)I

    move-result v8

    invoke-virtual {v7, v9, v2, v8, v2}, Landroid/widget/LinearLayout$LayoutParams;->setMargins(IIII)V

    invoke-virtual {v1, v3, v7}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    iget-object v3, p0, Lcom/jo0sef/flow/BrowserView;->fwd:Landroid/widget/ImageView;

    invoke-virtual {v1, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 51
    new-instance v3, Landroid/widget/FrameLayout$LayoutParams;

    invoke-static {v5}, Lcom/jo0sef/flow/Ui;->dp(F)I

    move-result v5

    const/4 v7, -0x2

    const/16 v8, 0x51

    invoke-direct {v3, v7, v5, v8}, Landroid/widget/FrameLayout$LayoutParams;-><init>(III)V

    iget v5, p1, Lcom/jo0sef/flow/MainActivity;->bottomInset:I

    const/high16 v9, 0x41000000    # 8.0f

    invoke-static {v9}, Lcom/jo0sef/flow/Ui;->dp(F)I

    move-result v9

    add-int/2addr v5, v9

    iput v5, v3, Landroid/widget/FrameLayout$LayoutParams;->bottomMargin:I

    invoke-virtual {p0, v1, v3}, Lcom/jo0sef/flow/BrowserView;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    const-string v1, "Added to Downloads"

    const-string v3, "\u0627\u062a\u0636\u0627\u0641 \u0644\u0644\u062a\u0646\u0632\u064a\u0644\u0627\u062a"

    .line 52
    invoke-static {v1, v3}, Lcom/jo0sef/flow/S;->l(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    const/high16 v3, 0x41600000    # 14.0f

    invoke-static {p1, v1, v3, v0, v4}, Lcom/jo0sef/flow/Ui;->tv(Landroid/content/Context;Ljava/lang/String;FZI)Landroid/widget/TextView;

    move-result-object v0

    iput-object v0, p0, Lcom/jo0sef/flow/BrowserView;->toast:Landroid/widget/TextView;

    invoke-virtual {v0, v6}, Landroid/widget/TextView;->setGravity(I)V

    iget-object v0, p0, Lcom/jo0sef/flow/BrowserView;->toast:Landroid/widget/TextView;

    invoke-static {}, Lcom/jo0sef/flow/S;->accent()I

    move-result v1

    const/high16 v3, 0x41880000    # 17.0f

    invoke-static {v1, v3}, Lcom/jo0sef/flow/Ui;->rect(IF)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    iget-object v0, p0, Lcom/jo0sef/flow/BrowserView;->toast:Landroid/widget/TextView;

    const/high16 v1, 0x41900000    # 18.0f

    invoke-static {v1}, Lcom/jo0sef/flow/Ui;->dp(F)I

    move-result v3

    invoke-static {v1}, Lcom/jo0sef/flow/Ui;->dp(F)I

    move-result v1

    invoke-virtual {v0, v3, v2, v1, v2}, Landroid/widget/TextView;->setPaddingRelative(IIII)V

    iget-object v0, p0, Lcom/jo0sef/flow/BrowserView;->toast:Landroid/widget/TextView;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setAlpha(F)V

    .line 53
    new-instance v0, Landroid/widget/FrameLayout$LayoutParams;

    const/high16 v1, 0x42080000    # 34.0f

    invoke-static {v1}, Lcom/jo0sef/flow/Ui;->dp(F)I

    move-result v1

    invoke-direct {v0, v7, v1, v8}, Landroid/widget/FrameLayout$LayoutParams;-><init>(III)V

    iget p1, p1, Lcom/jo0sef/flow/MainActivity;->bottomInset:I

    const/high16 v1, 0x42a80000    # 84.0f

    invoke-static {v1}, Lcom/jo0sef/flow/Ui;->dp(F)I

    move-result v1

    add-int/2addr p1, v1

    iput p1, v0, Landroid/widget/FrameLayout$LayoutParams;->bottomMargin:I

    iget-object p1, p0, Lcom/jo0sef/flow/BrowserView;->toast:Landroid/widget/TextView;

    invoke-virtual {p0, p1, v0}, Lcom/jo0sef/flow/BrowserView;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 54
    sget-object p1, Lcom/jo0sef/flow/S;->sp:Landroid/content/SharedPreferences;

    const-string v0, "browserhome"

    const-string v1, "https://www.google.com"

    invoke-interface {p1, v0, v1}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    iget-object v0, p0, Lcom/jo0sef/flow/BrowserView;->web:Landroid/webkit/WebView;

    invoke-virtual {v0, p1}, Landroid/webkit/WebView;->loadUrl(Ljava/lang/String;)V

    invoke-virtual {p0}, Lcom/jo0sef/flow/BrowserView;->upd()V

    return-void
.end method


# virtual methods
.method close()V
    .locals 1

    .line 69
    iget-object v0, p0, Lcom/jo0sef/flow/BrowserView;->web:Landroid/webkit/WebView;

    invoke-virtual {v0}, Landroid/webkit/WebView;->stopLoading()V

    iget-object v0, p0, Lcom/jo0sef/flow/BrowserView;->web:Landroid/webkit/WebView;

    invoke-virtual {v0}, Landroid/webkit/WebView;->destroy()V

    iget-object v0, p0, Lcom/jo0sef/flow/BrowserView;->a:Lcom/jo0sef/flow/MainActivity;

    invoke-virtual {v0, p0}, Lcom/jo0sef/flow/MainActivity;->closeOverlay(Landroid/view/View;)V

    return-void
.end method

.method downloadCurrent()V
    .locals 2

    .line 65
    iget-object v0, p0, Lcom/jo0sef/flow/BrowserView;->web:Landroid/webkit/WebView;

    invoke-virtual {v0}, Landroid/webkit/WebView;->getUrl()Ljava/lang/String;

    move-result-object v0

    if-nez v0, :cond_0

    return-void

    :cond_0
    :try_start_0
    new-instance v1, Ljava/net/URI;

    invoke-direct {v1, v0}, Ljava/net/URI;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1}, Ljava/net/URI;->getHost()Ljava/lang/String;

    move-result-object v1
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    const/4 v1, 0x0

    .line 66
    :goto_0
    invoke-static {v1}, Lcom/jo0sef/flow/S;->platformHost(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_1

    invoke-virtual {p0}, Lcom/jo0sef/flow/BrowserView;->close()V

    iget-object v1, p0, Lcom/jo0sef/flow/BrowserView;->a:Lcom/jo0sef/flow/MainActivity;

    invoke-virtual {v1, v0}, Lcom/jo0sef/flow/MainActivity;->startLink(Ljava/lang/String;)V

    return-void

    .line 67
    :cond_1
    invoke-static {v0}, Lcom/jo0sef/flow/Mgr;->add(Ljava/lang/String;)Lcom/jo0sef/flow/Job;

    invoke-virtual {p0}, Lcom/jo0sef/flow/BrowserView;->flash()V

    return-void
.end method

.method flash()V
    .locals 3

    .line 63
    iget-object v0, p0, Lcom/jo0sef/flow/BrowserView;->toast:Landroid/widget/TextView;

    invoke-virtual {v0}, Landroid/widget/TextView;->animate()Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    const/high16 v1, 0x3f800000    # 1.0f

    invoke-virtual {v0, v1}, Landroid/view/ViewPropertyAnimator;->alpha(F)Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    const-wide/16 v1, 0xc8

    invoke-virtual {v0, v1, v2}, Landroid/view/ViewPropertyAnimator;->setDuration(J)Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    new-instance v1, Lcom/jo0sef/flow/BrowserView$$ExternalSyntheticLambda7;

    invoke-direct {v1, p0}, Lcom/jo0sef/flow/BrowserView$$ExternalSyntheticLambda7;-><init>(Lcom/jo0sef/flow/BrowserView;)V

    invoke-virtual {v0, v1}, Landroid/view/ViewPropertyAnimator;->withEndAction(Ljava/lang/Runnable;)Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/ViewPropertyAnimator;->start()V

    return-void
.end method

.method go(Ljava/lang/String;)V
    .locals 5

    .line 58
    invoke-virtual {p1}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_0

    return-void

    :cond_0
    invoke-virtual {p1}, Ljava/lang/String;->toLowerCase()Ljava/lang/String;

    move-result-object v0

    const-string v1, "http://"

    .line 59
    invoke-virtual {v0, v1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v1

    const/4 v2, 0x0

    if-nez v1, :cond_3

    const-string v1, "https://"

    invoke-virtual {v0, v1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_1

    goto :goto_0

    :cond_1
    const-string v0, "."

    invoke-virtual {p1, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_2

    const-string v0, " "

    invoke-virtual {p1, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_2

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    goto :goto_0

    .line 60
    :cond_2
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    sget-object v1, Lcom/jo0sef/flow/BrowserView;->ENGINES:[Ljava/lang/String;

    sget-object v3, Lcom/jo0sef/flow/S;->sp:Landroid/content/SharedPreferences;

    const-string v4, "engine"

    invoke-interface {v3, v4, v2}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v3

    const/4 v4, 0x2

    invoke-static {v4, v3}, Ljava/lang/Math;->min(II)I

    move-result v3

    invoke-static {v2, v3}, Ljava/lang/Math;->max(II)I

    move-result v3

    aget-object v1, v1, v3

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {p1}, Landroid/net/Uri;->encode(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    .line 61
    :cond_3
    :goto_0
    iget-object v0, p0, Lcom/jo0sef/flow/BrowserView;->field:Landroid/widget/EditText;

    invoke-virtual {v0}, Landroid/widget/EditText;->clearFocus()V

    iget-object v0, p0, Lcom/jo0sef/flow/BrowserView;->a:Lcom/jo0sef/flow/MainActivity;

    const-string v1, "input_method"

    invoke-virtual {v0, v1}, Lcom/jo0sef/flow/MainActivity;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/view/inputmethod/InputMethodManager;

    iget-object v1, p0, Lcom/jo0sef/flow/BrowserView;->field:Landroid/widget/EditText;

    invoke-virtual {v1}, Landroid/widget/EditText;->getWindowToken()Landroid/os/IBinder;

    move-result-object v1

    invoke-virtual {v0, v1, v2}, Landroid/view/inputmethod/InputMethodManager;->hideSoftInputFromWindow(Landroid/os/IBinder;I)Z

    iget-object v0, p0, Lcom/jo0sef/flow/BrowserView;->web:Landroid/webkit/WebView;

    invoke-virtual {v0, p1}, Landroid/webkit/WebView;->loadUrl(Ljava/lang/String;)V

    return-void
.end method

.method synthetic lambda$flash$7$com-jo0sef-flow-BrowserView()V
    .locals 3

    .line 63
    iget-object v0, p0, Lcom/jo0sef/flow/BrowserView;->toast:Landroid/widget/TextView;

    invoke-virtual {v0}, Landroid/widget/TextView;->animate()Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/view/ViewPropertyAnimator;->alpha(F)Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    const-wide/16 v1, 0x640

    invoke-virtual {v0, v1, v2}, Landroid/view/ViewPropertyAnimator;->setStartDelay(J)Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    const-wide/16 v1, 0x12c

    invoke-virtual {v0, v1, v2}, Landroid/view/ViewPropertyAnimator;->setDuration(J)Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/ViewPropertyAnimator;->start()V

    return-void
.end method

.method synthetic lambda$new$0$com-jo0sef-flow-BrowserView(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;J)V
    .locals 0

    .line 33
    invoke-static {p1}, Lcom/jo0sef/flow/Mgr;->add(Ljava/lang/String;)Lcom/jo0sef/flow/Job;

    invoke-virtual {p0}, Lcom/jo0sef/flow/BrowserView;->flash()V

    return-void
.end method

.method synthetic lambda$new$1$com-jo0sef-flow-BrowserView(Landroid/view/View;)V
    .locals 0

    .line 37
    invoke-virtual {p0}, Lcom/jo0sef/flow/BrowserView;->close()V

    return-void
.end method

.method synthetic lambda$new$2$com-jo0sef-flow-BrowserView(Landroid/widget/TextView;ILandroid/view/KeyEvent;)Z
    .locals 0

    .line 40
    iget-object p1, p0, Lcom/jo0sef/flow/BrowserView;->field:Landroid/widget/EditText;

    invoke-virtual {p1}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcom/jo0sef/flow/BrowserView;->go(Ljava/lang/String;)V

    const/4 p1, 0x1

    return p1
.end method

.method synthetic lambda$new$3$com-jo0sef-flow-BrowserView(Landroid/view/View;)V
    .locals 0

    .line 41
    iget-object p1, p0, Lcom/jo0sef/flow/BrowserView;->web:Landroid/webkit/WebView;

    invoke-virtual {p1}, Landroid/webkit/WebView;->reload()V

    return-void
.end method

.method synthetic lambda$new$4$com-jo0sef-flow-BrowserView(Landroid/view/View;)V
    .locals 0

    .line 46
    iget-object p1, p0, Lcom/jo0sef/flow/BrowserView;->web:Landroid/webkit/WebView;

    invoke-virtual {p1}, Landroid/webkit/WebView;->canGoBack()Z

    move-result p1

    if-eqz p1, :cond_0

    iget-object p1, p0, Lcom/jo0sef/flow/BrowserView;->web:Landroid/webkit/WebView;

    invoke-virtual {p1}, Landroid/webkit/WebView;->goBack()V

    :cond_0
    return-void
.end method

.method synthetic lambda$new$5$com-jo0sef-flow-BrowserView(Landroid/view/View;)V
    .locals 0

    .line 47
    iget-object p1, p0, Lcom/jo0sef/flow/BrowserView;->web:Landroid/webkit/WebView;

    invoke-virtual {p1}, Landroid/webkit/WebView;->canGoForward()Z

    move-result p1

    if-eqz p1, :cond_0

    iget-object p1, p0, Lcom/jo0sef/flow/BrowserView;->web:Landroid/webkit/WebView;

    invoke-virtual {p1}, Landroid/webkit/WebView;->goForward()V

    :cond_0
    return-void
.end method

.method synthetic lambda$new$6$com-jo0sef-flow-BrowserView(Landroid/view/View;)V
    .locals 0

    .line 49
    invoke-virtual {p0}, Lcom/jo0sef/flow/BrowserView;->downloadCurrent()V

    return-void
.end method

.method upd()V
    .locals 4

    .line 56
    iget-object v0, p0, Lcom/jo0sef/flow/BrowserView;->web:Landroid/webkit/WebView;

    invoke-virtual {v0}, Landroid/webkit/WebView;->getUrl()Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_0

    iget-object v1, p0, Lcom/jo0sef/flow/BrowserView;->field:Landroid/widget/EditText;

    invoke-virtual {v1}, Landroid/widget/EditText;->hasFocus()Z

    move-result v1

    if-nez v1, :cond_0

    iget-object v1, p0, Lcom/jo0sef/flow/BrowserView;->field:Landroid/widget/EditText;

    invoke-virtual {v1, v0}, Landroid/widget/EditText;->setText(Ljava/lang/CharSequence;)V

    :cond_0
    iget-object v0, p0, Lcom/jo0sef/flow/BrowserView;->back:Landroid/widget/ImageView;

    iget-object v1, p0, Lcom/jo0sef/flow/BrowserView;->web:Landroid/webkit/WebView;

    invoke-virtual {v1}, Landroid/webkit/WebView;->canGoBack()Z

    move-result v1

    const/high16 v2, 0x3f800000    # 1.0f

    const v3, 0x3eb33333    # 0.35f

    if-eqz v1, :cond_1

    move v1, v2

    goto :goto_0

    :cond_1
    move v1, v3

    :goto_0
    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setAlpha(F)V

    iget-object v0, p0, Lcom/jo0sef/flow/BrowserView;->fwd:Landroid/widget/ImageView;

    iget-object v1, p0, Lcom/jo0sef/flow/BrowserView;->web:Landroid/webkit/WebView;

    invoke-virtual {v1}, Landroid/webkit/WebView;->canGoForward()Z

    move-result v1

    if-eqz v1, :cond_2

    goto :goto_1

    :cond_2
    move v2, v3

    :goto_1
    invoke-virtual {v0, v2}, Landroid/widget/ImageView;->setAlpha(F)V

    return-void
.end method
