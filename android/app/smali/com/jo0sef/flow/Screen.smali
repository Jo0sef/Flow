.class abstract Lcom/jo0sef/flow/Screen;
.super Ljava/lang/Object;
.source "Screens.java"


# instance fields
.field final a:Lcom/jo0sef/flow/MainActivity;

.field view:Landroid/view/View;


# direct methods
.method constructor <init>(Lcom/jo0sef/flow/MainActivity;)V
    .locals 0

    .line 30
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/jo0sef/flow/Screen;->a:Lcom/jo0sef/flow/MainActivity;

    return-void
.end method

.method static kindColor(I)I
    .locals 1

    const/4 v0, 0x7

    new-array v0, v0, [I

    .line 41
    fill-array-data v0, :array_0

    aget p0, v0, p0

    return p0

    nop

    :array_0
    .array-data 4
        -0x29f6
        -0xc8a1
        -0xf57b01
        -0x60f6
        -0x71716d
        -0x40a50e
        -0x71716d
    .end array-data
.end method

.method static kindIcon(Landroid/content/Context;II)Landroid/widget/ImageView;
    .locals 1

    const/4 v0, 0x7

    new-array v0, v0, [I

    .line 38
    fill-array-data v0, :array_0

    .line 39
    aget p1, v0, p1

    const/high16 v0, 0x41d00000    # 26.0f

    invoke-static {p0, p1, v0, p2}, Lcom/jo0sef/flow/Ui;->icon(Landroid/content/Context;IFI)Landroid/widget/ImageView;

    move-result-object p0

    return-object p0

    nop

    :array_0
    .array-data 4
        0x7f02000a
        0x7f020010
        0x7f020016
        0x7f020017
        0x7f020008
        0x7f020008
        0x7f020008
    .end array-data
.end method


# virtual methods
.method back()Z
    .locals 1

    const/4 v0, 0x0

    return v0
.end method

.method abstract build()Landroid/view/View;
.end method

.method c()Landroid/content/Context;
    .locals 1

    .line 35
    iget-object v0, p0, Lcom/jo0sef/flow/Screen;->a:Lcom/jo0sef/flow/MainActivity;

    return-object v0
.end method

.method header(Ljava/lang/String;)Landroid/widget/TextView;
    .locals 3

    .line 36
    iget-object v0, p0, Lcom/jo0sef/flow/Screen;->a:Lcom/jo0sef/flow/MainActivity;

    const/high16 v1, 0x42000000    # 32.0f

    const/4 v2, 0x1

    invoke-static {v0, p1, v1, v2}, Lcom/jo0sef/flow/Ui;->tv(Landroid/content/Context;Ljava/lang/String;FZ)Landroid/widget/TextView;

    move-result-object p1

    const/high16 v0, 0x40800000    # 4.0f

    invoke-static {v0}, Lcom/jo0sef/flow/Ui;->dp(F)I

    move-result v0

    const/4 v1, 0x0

    invoke-virtual {p1, v1, v1, v1, v0}, Landroid/widget/TextView;->setPaddingRelative(IIII)V

    return-object p1
.end method

.method onHide()V
    .locals 0

    return-void
.end method

.method onShow()V
    .locals 0

    return-void
.end method
