.class public Lcom/jo0sef/flow/MainActivity;
.super Landroid/app/Activity;
.source "MainActivity.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/jo0sef/flow/MainActivity$UriCb;
    }
.end annotation


# static fields
.field static authed:Z = false

.field static cur:Lcom/jo0sef/flow/MainActivity; = null

.field static lastTab:I = -0x1


# instance fields
.field askedShared:Z

.field askedSupport:Z

.field bottomInset:I

.field content:Landroid/widget/FrameLayout;

.field cover:Landroid/view/View;

.field locked:Z

.field mini:Landroid/widget/LinearLayout;

.field miniArt:Landroid/widget/ImageView;

.field miniPlay:Landroid/widget/ImageView;

.field miniTitle:Landroid/widget/TextView;

.field final overlays:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Landroid/view/View;",
            ">;"
        }
    .end annotation
.end field

.field pendingPick:Lcom/jo0sef/flow/MainActivity$UriCb;

.field pickingFile:Z

.field playListener:Ljava/lang/Runnable;

.field playerView:Lcom/jo0sef/flow/PlayerView;

.field root:Landroid/widget/FrameLayout;

.field screens:[Lcom/jo0sef/flow/Screen;

.field supportShowing:Z

.field tab:I

.field tabbar:Landroid/widget/LinearLayout;

.field topInset:I

.field views:[Landroid/view/View;


# direct methods
.method static constructor <clinit>()V
    .locals 0

    return-void
.end method

.method public constructor <init>()V
    .locals 2

    .line 24
    invoke-direct {p0}, Landroid/app/Activity;-><init>()V

    const/4 v0, 0x4

    new-array v1, v0, [Lcom/jo0sef/flow/Screen;

    .line 26
    iput-object v1, p0, Lcom/jo0sef/flow/MainActivity;->screens:[Lcom/jo0sef/flow/Screen;

    new-array v0, v0, [Landroid/view/View;

    iput-object v0, p0, Lcom/jo0sef/flow/MainActivity;->views:[Landroid/view/View;

    .line 27
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/jo0sef/flow/MainActivity;->overlays:Ljava/util/List;

    return-void
.end method

.method static synthetic lambda$build$2(Landroid/view/View;)V
    .locals 0

    .line 60
    invoke-static {}, Lcom/jo0sef/flow/Player;->toggle()V

    return-void
.end method

.method static synthetic lambda$showImage$6(Landroid/view/ScaleGestureDetector;Landroid/view/View;Landroid/view/MotionEvent;)Z
    .locals 0

    .line 112
    invoke-virtual {p0, p2}, Landroid/view/ScaleGestureDetector;->onTouchEvent(Landroid/view/MotionEvent;)Z

    const/4 p0, 0x1

    return p0
.end method


# virtual methods
.method askAuth()V
    .locals 3

    const-string v0, "keyguard"

    .line 189
    invoke-virtual {p0, v0}, Lcom/jo0sef/flow/MainActivity;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/app/KeyguardManager;

    const-string v1, "Unlock Flow"

    const-string v2, "\u0627\u0641\u062a\u062d \u0641\u0644\u0648"

    .line 190
    invoke-static {v1, v2}, Lcom/jo0sef/flow/S;->l(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    const-string v2, "Flow"

    invoke-virtual {v0, v2, v1}, Landroid/app/KeyguardManager;->createConfirmDeviceCredentialIntent(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Landroid/content/Intent;

    move-result-object v0

    if-eqz v0, :cond_0

    const/16 v1, 0xc

    invoke-virtual {p0, v0, v1}, Lcom/jo0sef/flow/MainActivity;->startActivityForResult(Landroid/content/Intent;I)V

    :cond_0
    return-void
.end method

.method askBattery()V
    .locals 3

    :try_start_0
    const-string v0, "power"

    .line 202
    invoke-virtual {p0, v0}, Lcom/jo0sef/flow/MainActivity;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/os/PowerManager;

    invoke-virtual {p0}, Lcom/jo0sef/flow/MainActivity;->getPackageName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/os/PowerManager;->isIgnoringBatteryOptimizations(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_0

    return-void

    .line 203
    :cond_0
    invoke-static {p0}, Lcom/jo0sef/flow/Ui;->builder(Landroid/content/Context;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    const-string v1, "Keep downloads running"

    const-string v2, "\u062e\u0644\u064a \u0627\u0644\u062a\u0646\u0632\u064a\u0644 \u064a\u0643\u0645\u0644"

    invoke-static {v1, v2}, Lcom/jo0sef/flow/S;->l(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    const-string v1, "To keep downloading with the screen off or the app closed, allow Flow to ignore battery optimization."

    const-string v2, "\u0639\u0634\u0627\u0646 \u0627\u0644\u062a\u0646\u0632\u064a\u0644 \u064a\u0643\u0645\u0644 \u0648\u0627\u0644\u0634\u0627\u0634\u0629 \u0645\u0642\u0641\u0648\u0644\u0629 \u0623\u0648 \u0627\u0644\u062a\u0637\u0628\u064a\u0642 \u0645\u0642\u0641\u0648\u0644\u060c \u0627\u0633\u0645\u062d \u0644\u0641\u0644\u0648 \u064a\u062a\u062c\u0627\u0647\u0644 \u062a\u0648\u0641\u064a\u0631 \u0627\u0644\u0628\u0637\u0627\u0631\u064a\u0629."

    invoke-static {v1, v2}, Lcom/jo0sef/flow/S;->l(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/app/AlertDialog$Builder;->setMessage(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    const-string v1, "Allow"

    const-string v2, "\u0627\u0633\u0645\u062d"

    .line 204
    invoke-static {v1, v2}, Lcom/jo0sef/flow/S;->l(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    new-instance v2, Lcom/jo0sef/flow/MainActivity$$ExternalSyntheticLambda10;

    invoke-direct {v2, p0}, Lcom/jo0sef/flow/MainActivity$$ExternalSyntheticLambda10;-><init>(Lcom/jo0sef/flow/MainActivity;)V

    invoke-virtual {v0, v1, v2}, Landroid/app/AlertDialog$Builder;->setPositiveButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    const-string v1, "Not now"

    const-string v2, "\u0645\u0634 \u062f\u0644\u0648\u0642\u062a\u064a"

    invoke-static {v1, v2}, Lcom/jo0sef/flow/S;->l(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Landroid/app/AlertDialog$Builder;->setNegativeButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    invoke-virtual {v0}, Landroid/app/AlertDialog$Builder;->create()Landroid/app/AlertDialog;

    move-result-object v0

    invoke-static {v0}, Lcom/jo0sef/flow/Ui;->show(Landroid/app/AlertDialog;)Landroid/app/AlertDialog;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    :catch_0
    return-void
.end method

.method askShared()V
    .locals 4

    const-string v0, "package:"

    .line 173
    :try_start_0
    sget v1, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v2, 0x1e

    const/4 v3, 0x1

    if-lt v1, v2, :cond_0

    iput-boolean v3, p0, Lcom/jo0sef/flow/MainActivity;->pickingFile:Z

    new-instance v1, Landroid/content/Intent;

    const-string v2, "android.settings.MANAGE_APP_ALL_FILES_ACCESS_PERMISSION"

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0}, Lcom/jo0sef/flow/MainActivity;->getPackageName()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v0

    invoke-direct {v1, v2, v0}, Landroid/content/Intent;-><init>(Ljava/lang/String;Landroid/net/Uri;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :try_start_1
    invoke-virtual {p0, v1}, Lcom/jo0sef/flow/MainActivity;->startActivity(Landroid/content/Intent;)V
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_0
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    goto :goto_0

    :catch_0
    :try_start_2
    new-instance v0, Landroid/content/Intent;

    const-string v1, "android.settings.MANAGE_ALL_FILES_ACCESS_PERMISSION"

    invoke-direct {v0, v1}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0, v0}, Lcom/jo0sef/flow/MainActivity;->startActivity(Landroid/content/Intent;)V

    goto :goto_0

    .line 174
    :cond_0
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x1d

    if-ge v0, v1, :cond_1

    const/4 v0, 0x2

    new-array v0, v0, [Ljava/lang/String;

    const-string v1, "android.permission.READ_EXTERNAL_STORAGE"

    const/4 v2, 0x0

    aput-object v1, v0, v2

    const-string v1, "android.permission.WRITE_EXTERNAL_STORAGE"

    aput-object v1, v0, v3

    const/16 v1, 0x8

    invoke-virtual {p0, v0, v1}, Lcom/jo0sef/flow/MainActivity;->requestPermissions([Ljava/lang/String;I)V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    :catchall_0
    :cond_1
    :goto_0
    return-void
.end method

.method build()V
    .locals 18

    move-object/from16 v6, p0

    .line 49
    iget-object v0, v6, Lcom/jo0sef/flow/MainActivity;->root:Landroid/widget/FrameLayout;

    invoke-virtual {v0}, Landroid/widget/FrameLayout;->removeAllViews()V

    iget-object v0, v6, Lcom/jo0sef/flow/MainActivity;->overlays:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->clear()V

    const/4 v0, 0x0

    iput-object v0, v6, Lcom/jo0sef/flow/MainActivity;->playerView:Lcom/jo0sef/flow/PlayerView;

    .line 50
    iget-object v0, v6, Lcom/jo0sef/flow/MainActivity;->root:Landroid/widget/FrameLayout;

    new-instance v1, Lcom/jo0sef/flow/Ui$Aurora;

    invoke-direct {v1, v6}, Lcom/jo0sef/flow/Ui$Aurora;-><init>(Landroid/content/Context;)V

    new-instance v2, Landroid/widget/FrameLayout$LayoutParams;

    const/4 v7, -0x1

    invoke-direct {v2, v7, v7}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v0, v1, v2}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 51
    new-instance v0, Landroid/widget/FrameLayout;

    invoke-direct {v0, v6}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;)V

    iput-object v0, v6, Lcom/jo0sef/flow/MainActivity;->content:Landroid/widget/FrameLayout;

    iget-object v1, v6, Lcom/jo0sef/flow/MainActivity;->root:Landroid/widget/FrameLayout;

    new-instance v2, Landroid/widget/FrameLayout$LayoutParams;

    invoke-direct {v2, v7, v7}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v1, v0, v2}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 52
    iget-object v0, v6, Lcom/jo0sef/flow/MainActivity;->screens:[Lcom/jo0sef/flow/Screen;

    new-instance v1, Lcom/jo0sef/flow/AddScreen;

    invoke-direct {v1, v6}, Lcom/jo0sef/flow/AddScreen;-><init>(Lcom/jo0sef/flow/MainActivity;)V

    const/4 v8, 0x0

    aput-object v1, v0, v8

    iget-object v0, v6, Lcom/jo0sef/flow/MainActivity;->screens:[Lcom/jo0sef/flow/Screen;

    new-instance v1, Lcom/jo0sef/flow/DownloadsScreen;

    invoke-direct {v1, v6}, Lcom/jo0sef/flow/DownloadsScreen;-><init>(Lcom/jo0sef/flow/MainActivity;)V

    const/4 v9, 0x1

    aput-object v1, v0, v9

    iget-object v0, v6, Lcom/jo0sef/flow/MainActivity;->screens:[Lcom/jo0sef/flow/Screen;

    new-instance v1, Lcom/jo0sef/flow/FilesScreen;

    invoke-direct {v1, v6}, Lcom/jo0sef/flow/FilesScreen;-><init>(Lcom/jo0sef/flow/MainActivity;)V

    const/4 v10, 0x2

    aput-object v1, v0, v10

    iget-object v0, v6, Lcom/jo0sef/flow/MainActivity;->screens:[Lcom/jo0sef/flow/Screen;

    new-instance v1, Lcom/jo0sef/flow/SettingsScreen;

    invoke-direct {v1, v6}, Lcom/jo0sef/flow/SettingsScreen;-><init>(Lcom/jo0sef/flow/MainActivity;)V

    const/4 v11, 0x3

    aput-object v1, v0, v11

    move v0, v8

    :goto_0
    const/16 v12, 0x8

    const/4 v13, 0x4

    if-ge v0, v13, :cond_0

    .line 53
    iget-object v1, v6, Lcom/jo0sef/flow/MainActivity;->views:[Landroid/view/View;

    iget-object v2, v6, Lcom/jo0sef/flow/MainActivity;->screens:[Lcom/jo0sef/flow/Screen;

    aget-object v2, v2, v0

    invoke-virtual {v2}, Lcom/jo0sef/flow/Screen;->build()Landroid/view/View;

    move-result-object v2

    aput-object v2, v1, v0

    iget-object v1, v6, Lcom/jo0sef/flow/MainActivity;->views:[Landroid/view/View;

    aget-object v1, v1, v0

    invoke-virtual {v1, v12}, Landroid/view/View;->setVisibility(I)V

    iget-object v1, v6, Lcom/jo0sef/flow/MainActivity;->content:Landroid/widget/FrameLayout;

    iget-object v2, v6, Lcom/jo0sef/flow/MainActivity;->views:[Landroid/view/View;

    aget-object v2, v2, v0

    new-instance v3, Landroid/widget/FrameLayout$LayoutParams;

    invoke-direct {v3, v7, v7}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v1, v2, v3}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    .line 55
    :cond_0
    new-instance v0, Landroid/widget/LinearLayout;

    invoke-direct {v0, v6}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    iput-object v0, v6, Lcom/jo0sef/flow/MainActivity;->mini:Landroid/widget/LinearLayout;

    const/16 v14, 0x10

    invoke-virtual {v0, v14}, Landroid/widget/LinearLayout;->setGravity(I)V

    iget-object v0, v6, Lcom/jo0sef/flow/MainActivity;->mini:Landroid/widget/LinearLayout;

    const/high16 v1, 0x41200000    # 10.0f

    invoke-static {v1}, Lcom/jo0sef/flow/Ui;->dp(F)I

    move-result v2

    const/high16 v3, 0x40000000    # 2.0f

    invoke-static {v3}, Lcom/jo0sef/flow/Ui;->dp(F)I

    move-result v3

    invoke-virtual {v0, v2, v8, v3, v8}, Landroid/widget/LinearLayout;->setPaddingRelative(IIII)V

    iget-object v0, v6, Lcom/jo0sef/flow/MainActivity;->mini:Landroid/widget/LinearLayout;

    const/high16 v2, 0x41c00000    # 24.0f

    invoke-static {v0, v2}, Lcom/jo0sef/flow/Ui;->glass(Landroid/view/View;F)V

    .line 56
    new-instance v0, Landroid/widget/ImageView;

    invoke-direct {v0, v6}, Landroid/widget/ImageView;-><init>(Landroid/content/Context;)V

    iput-object v0, v6, Lcom/jo0sef/flow/MainActivity;->miniArt:Landroid/widget/ImageView;

    sget-object v2, Landroid/widget/ImageView$ScaleType;->CENTER_CROP:Landroid/widget/ImageView$ScaleType;

    invoke-virtual {v0, v2}, Landroid/widget/ImageView;->setScaleType(Landroid/widget/ImageView$ScaleType;)V

    iget-object v0, v6, Lcom/jo0sef/flow/MainActivity;->miniArt:Landroid/widget/ImageView;

    invoke-virtual {v0, v9}, Landroid/widget/ImageView;->setClipToOutline(Z)V

    .line 57
    iget-object v0, v6, Lcom/jo0sef/flow/MainActivity;->miniArt:Landroid/widget/ImageView;

    new-instance v2, Lcom/jo0sef/flow/MainActivity$1;

    invoke-direct {v2, v6}, Lcom/jo0sef/flow/MainActivity$1;-><init>(Lcom/jo0sef/flow/MainActivity;)V

    invoke-virtual {v0, v2}, Landroid/widget/ImageView;->setOutlineProvider(Landroid/view/ViewOutlineProvider;)V

    .line 58
    iget-object v0, v6, Lcom/jo0sef/flow/MainActivity;->mini:Landroid/widget/LinearLayout;

    iget-object v2, v6, Lcom/jo0sef/flow/MainActivity;->miniArt:Landroid/widget/ImageView;

    const/high16 v3, 0x42200000    # 40.0f

    invoke-static {v3}, Lcom/jo0sef/flow/Ui;->dp(F)I

    move-result v4

    invoke-static {v3}, Lcom/jo0sef/flow/Ui;->dp(F)I

    move-result v3

    invoke-static {v4, v3}, Lcom/jo0sef/flow/Ui;->lp(II)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v3

    invoke-virtual {v0, v2, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    const/high16 v0, 0x41600000    # 14.0f

    .line 59
    invoke-static {}, Lcom/jo0sef/flow/S;->text()I

    move-result v2

    const-string v3, ""

    invoke-static {v6, v3, v0, v9, v2}, Lcom/jo0sef/flow/Ui;->tv(Landroid/content/Context;Ljava/lang/String;FZI)Landroid/widget/TextView;

    move-result-object v0

    iput-object v0, v6, Lcom/jo0sef/flow/MainActivity;->miniTitle:Landroid/widget/TextView;

    invoke-virtual {v0, v9}, Landroid/widget/TextView;->setMaxLines(I)V

    iget-object v0, v6, Lcom/jo0sef/flow/MainActivity;->miniTitle:Landroid/widget/TextView;

    sget-object v2, Landroid/text/TextUtils$TruncateAt;->END:Landroid/text/TextUtils$TruncateAt;

    invoke-virtual {v0, v2}, Landroid/widget/TextView;->setEllipsize(Landroid/text/TextUtils$TruncateAt;)V

    iget-object v0, v6, Lcom/jo0sef/flow/MainActivity;->miniTitle:Landroid/widget/TextView;

    invoke-static {v1}, Lcom/jo0sef/flow/Ui;->dp(F)I

    move-result v1

    const/high16 v15, 0x40c00000    # 6.0f

    invoke-static {v15}, Lcom/jo0sef/flow/Ui;->dp(F)I

    move-result v2

    invoke-virtual {v0, v1, v8, v2, v8}, Landroid/widget/TextView;->setPaddingRelative(IIII)V

    iget-object v0, v6, Lcom/jo0sef/flow/MainActivity;->mini:Landroid/widget/LinearLayout;

    iget-object v1, v6, Lcom/jo0sef/flow/MainActivity;->miniTitle:Landroid/widget/TextView;

    const/high16 v16, 0x3f800000    # 1.0f

    invoke-static/range {v16 .. v16}, Lcom/jo0sef/flow/Ui;->lpw(F)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    const v1, 0x7f02001c

    const/high16 v2, 0x42380000    # 46.0f

    const/high16 v3, 0x41c00000    # 24.0f

    .line 60
    invoke-static {}, Lcom/jo0sef/flow/S;->text()I

    move-result v4

    new-instance v5, Lcom/jo0sef/flow/MainActivity$$ExternalSyntheticLambda5;

    invoke-direct {v5}, Lcom/jo0sef/flow/MainActivity$$ExternalSyntheticLambda5;-><init>()V

    move-object/from16 v0, p0

    invoke-static/range {v0 .. v5}, Lcom/jo0sef/flow/Ui;->iconBtn(Landroid/content/Context;IFFILandroid/view/View$OnClickListener;)Landroid/widget/ImageView;

    move-result-object v0

    iput-object v0, v6, Lcom/jo0sef/flow/MainActivity;->miniPlay:Landroid/widget/ImageView;

    iget-object v1, v6, Lcom/jo0sef/flow/MainActivity;->mini:Landroid/widget/LinearLayout;

    invoke-virtual {v1, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 61
    iget-object v5, v6, Lcom/jo0sef/flow/MainActivity;->mini:Landroid/widget/LinearLayout;

    const v1, 0x7f020007

    const/high16 v3, 0x41a00000    # 20.0f

    invoke-static {}, Lcom/jo0sef/flow/S;->sub()I

    move-result v4

    new-instance v0, Lcom/jo0sef/flow/MainActivity$$ExternalSyntheticLambda6;

    invoke-direct {v0, v6}, Lcom/jo0sef/flow/MainActivity$$ExternalSyntheticLambda6;-><init>(Lcom/jo0sef/flow/MainActivity;)V

    move-object/from16 v17, v0

    move-object/from16 v0, p0

    move-object v11, v5

    move-object/from16 v5, v17

    invoke-static/range {v0 .. v5}, Lcom/jo0sef/flow/Ui;->iconBtn(Landroid/content/Context;IFFILandroid/view/View$OnClickListener;)Landroid/widget/ImageView;

    move-result-object v0

    invoke-virtual {v11, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 62
    iget-object v0, v6, Lcom/jo0sef/flow/MainActivity;->mini:Landroid/widget/LinearLayout;

    new-instance v1, Lcom/jo0sef/flow/MainActivity$$ExternalSyntheticLambda7;

    invoke-direct {v1, v6}, Lcom/jo0sef/flow/MainActivity$$ExternalSyntheticLambda7;-><init>(Lcom/jo0sef/flow/MainActivity;)V

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    iget-object v0, v6, Lcom/jo0sef/flow/MainActivity;->mini:Landroid/widget/LinearLayout;

    invoke-virtual {v0, v12}, Landroid/widget/LinearLayout;->setVisibility(I)V

    .line 63
    iget-object v0, v6, Lcom/jo0sef/flow/MainActivity;->root:Landroid/widget/FrameLayout;

    iget-object v1, v6, Lcom/jo0sef/flow/MainActivity;->mini:Landroid/widget/LinearLayout;

    new-instance v2, Landroid/widget/FrameLayout$LayoutParams;

    const/high16 v3, 0x42600000    # 56.0f

    invoke-static {v3}, Lcom/jo0sef/flow/Ui;->dp(F)I

    move-result v3

    const/16 v4, 0x50

    invoke-direct {v2, v7, v3, v4}, Landroid/widget/FrameLayout$LayoutParams;-><init>(III)V

    invoke-virtual {v0, v1, v2}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 65
    new-instance v0, Landroid/widget/LinearLayout;

    invoke-direct {v0, v6}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    iput-object v0, v6, Lcom/jo0sef/flow/MainActivity;->tabbar:Landroid/widget/LinearLayout;

    invoke-virtual {v0, v14}, Landroid/widget/LinearLayout;->setGravity(I)V

    iget-object v0, v6, Lcom/jo0sef/flow/MainActivity;->tabbar:Landroid/widget/LinearLayout;

    const/high16 v1, 0x40800000    # 4.0f

    invoke-static {v1}, Lcom/jo0sef/flow/Ui;->dp(F)I

    move-result v2

    invoke-static {v15}, Lcom/jo0sef/flow/Ui;->dp(F)I

    move-result v3

    invoke-static {v1}, Lcom/jo0sef/flow/Ui;->dp(F)I

    move-result v1

    invoke-static {v15}, Lcom/jo0sef/flow/Ui;->dp(F)I

    move-result v5

    invoke-virtual {v0, v2, v3, v1, v5}, Landroid/widget/LinearLayout;->setPaddingRelative(IIII)V

    iget-object v0, v6, Lcom/jo0sef/flow/MainActivity;->tabbar:Landroid/widget/LinearLayout;

    invoke-static {}, Lcom/jo0sef/flow/S;->light()Z

    move-result v1

    if-eqz v1, :cond_1

    const v1, -0x19080704

    goto :goto_1

    :cond_1
    invoke-static {}, Lcom/jo0sef/flow/S;->black()Z

    move-result v1

    if-eqz v1, :cond_2

    const/high16 v1, -0xe000000

    goto :goto_1

    :cond_2
    const v1, -0x19fbfbfa

    :goto_1
    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setBackgroundColor(I)V

    const v0, 0x7f02000a

    const v1, 0x7f020020

    const/high16 v2, 0x7f020000

    const v3, 0x7f020009

    .line 66
    filled-new-array {v2, v3, v0, v1}, [I

    move-result-object v0

    const-string v1, "Add"

    invoke-static {v1}, Lcom/jo0sef/flow/S;->t(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    const-string v2, "Downloads"

    invoke-static {v2}, Lcom/jo0sef/flow/S;->t(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    const-string v3, "Files"

    invoke-static {v3}, Lcom/jo0sef/flow/S;->t(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    const-string v5, "Settings"

    invoke-static {v5}, Lcom/jo0sef/flow/S;->t(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    filled-new-array {v1, v2, v3, v5}, [Ljava/lang/String;

    move-result-object v1

    move v2, v8

    :goto_2
    if-ge v2, v13, :cond_3

    .line 68
    new-instance v3, Landroid/widget/LinearLayout;

    invoke-direct {v3, v6}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    invoke-virtual {v3, v9}, Landroid/widget/LinearLayout;->setOrientation(I)V

    const/16 v5, 0x11

    invoke-virtual {v3, v5}, Landroid/widget/LinearLayout;->setGravity(I)V

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v11

    invoke-virtual {v3, v11}, Landroid/widget/LinearLayout;->setTag(Ljava/lang/Object;)V

    .line 69
    aget v11, v0, v2

    invoke-static {}, Lcom/jo0sef/flow/S;->sub()I

    move-result v12

    const/high16 v14, 0x41d00000    # 26.0f

    invoke-static {v6, v11, v14, v12}, Lcom/jo0sef/flow/Ui;->icon(Landroid/content/Context;IFI)Landroid/widget/ImageView;

    move-result-object v11

    new-instance v12, Landroid/widget/LinearLayout$LayoutParams;

    invoke-static {v14}, Lcom/jo0sef/flow/Ui;->dp(F)I

    move-result v15

    invoke-static {v14}, Lcom/jo0sef/flow/Ui;->dp(F)I

    move-result v14

    invoke-direct {v12, v15, v14}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    iput v9, v12, Landroid/widget/LinearLayout$LayoutParams;->gravity:I

    invoke-virtual {v3, v11, v12}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    aget-object v11, v1, v2

    const/high16 v12, 0x41300000    # 11.0f

    invoke-static {}, Lcom/jo0sef/flow/S;->sub()I

    move-result v14

    invoke-static {v6, v11, v12, v9, v14}, Lcom/jo0sef/flow/Ui;->tv(Landroid/content/Context;Ljava/lang/String;FZI)Landroid/widget/TextView;

    move-result-object v11

    const/high16 v12, 0x40400000    # 3.0f

    invoke-static {v12}, Lcom/jo0sef/flow/Ui;->dp(F)I

    move-result v12

    invoke-virtual {v11, v8, v12, v8, v8}, Landroid/widget/TextView;->setPaddingRelative(IIII)V

    invoke-virtual {v11, v9}, Landroid/widget/TextView;->setMaxLines(I)V

    invoke-virtual {v11, v5}, Landroid/widget/TextView;->setGravity(I)V

    new-instance v5, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v12, -0x2

    invoke-direct {v5, v7, v12}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v3, v11, v5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 70
    new-instance v5, Lcom/jo0sef/flow/MainActivity$$ExternalSyntheticLambda8;

    invoke-direct {v5, v6, v2}, Lcom/jo0sef/flow/MainActivity$$ExternalSyntheticLambda8;-><init>(Lcom/jo0sef/flow/MainActivity;I)V

    invoke-virtual {v3, v5}, Landroid/widget/LinearLayout;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    iget-object v5, v6, Lcom/jo0sef/flow/MainActivity;->tabbar:Landroid/widget/LinearLayout;

    invoke-static/range {v16 .. v16}, Lcom/jo0sef/flow/Ui;->lpw(F)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v11

    invoke-virtual {v5, v3, v11}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    invoke-virtual {v3}, Landroid/widget/LinearLayout;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v3

    check-cast v3, Landroid/widget/LinearLayout$LayoutParams;

    iput v7, v3, Landroid/widget/LinearLayout$LayoutParams;->height:I

    add-int/lit8 v2, v2, 0x1

    goto :goto_2

    .line 72
    :cond_3
    iget-object v0, v6, Lcom/jo0sef/flow/MainActivity;->root:Landroid/widget/FrameLayout;

    iget-object v1, v6, Lcom/jo0sef/flow/MainActivity;->tabbar:Landroid/widget/LinearLayout;

    new-instance v2, Landroid/widget/FrameLayout$LayoutParams;

    const/high16 v3, 0x42700000    # 60.0f

    invoke-static {v3}, Lcom/jo0sef/flow/Ui;->dp(F)I

    move-result v3

    invoke-direct {v2, v7, v3, v4}, Landroid/widget/FrameLayout$LayoutParams;-><init>(III)V

    invoke-virtual {v0, v1, v2}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 73
    new-instance v0, Lcom/jo0sef/flow/MainActivity$$ExternalSyntheticLambda9;

    invoke-direct {v0, v6}, Lcom/jo0sef/flow/MainActivity$$ExternalSyntheticLambda9;-><init>(Lcom/jo0sef/flow/MainActivity;)V

    iput-object v0, v6, Lcom/jo0sef/flow/MainActivity;->playListener:Ljava/lang/Runnable;

    sget-object v0, Lcom/jo0sef/flow/Player;->listeners:Ljava/util/List;

    iget-object v1, v6, Lcom/jo0sef/flow/MainActivity;->playListener:Ljava/lang/Runnable;

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 74
    invoke-virtual/range {p0 .. p0}, Lcom/jo0sef/flow/MainActivity;->layoutChrome()V

    sget v0, Lcom/jo0sef/flow/MainActivity;->lastTab:I

    if-gez v0, :cond_4

    sget-object v0, Lcom/jo0sef/flow/S;->sp:Landroid/content/SharedPreferences;

    const-string v1, "hometab"

    invoke-interface {v0, v1, v8}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v0

    invoke-static {v10, v0}, Ljava/lang/Math;->min(II)I

    move-result v0

    invoke-static {v8, v0}, Ljava/lang/Math;->max(II)I

    move-result v0

    sput v0, Lcom/jo0sef/flow/MainActivity;->lastTab:I

    :cond_4
    sget v0, Lcom/jo0sef/flow/MainActivity;->lastTab:I

    const/4 v1, 0x3

    invoke-static {v1, v0}, Ljava/lang/Math;->min(II)I

    move-result v0

    invoke-static {v8, v0}, Ljava/lang/Math;->max(II)I

    move-result v0

    invoke-virtual {v6, v0}, Lcom/jo0sef/flow/MainActivity;->selectTab(I)V

    invoke-virtual/range {p0 .. p0}, Lcom/jo0sef/flow/MainActivity;->playerChanged()V

    return-void
.end method

.method checkLock()V
    .locals 6

    .line 181
    sget-object v0, Lcom/jo0sef/flow/S;->sp:Landroid/content/SharedPreferences;

    const-string v1, "applock"

    const/4 v2, 0x0

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v0

    if-eqz v0, :cond_3

    sget-boolean v0, Lcom/jo0sef/flow/MainActivity;->authed:Z

    if-nez v0, :cond_3

    iget-object v0, p0, Lcom/jo0sef/flow/MainActivity;->cover:Landroid/view/View;

    if-eqz v0, :cond_0

    goto :goto_1

    :cond_0
    const-string v0, "keyguard"

    .line 182
    invoke-virtual {p0, v0}, Lcom/jo0sef/flow/MainActivity;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/app/KeyguardManager;

    const/4 v1, 0x1

    if-eqz v0, :cond_2

    .line 183
    invoke-virtual {v0}, Landroid/app/KeyguardManager;->isDeviceSecure()Z

    move-result v0

    if-nez v0, :cond_1

    goto :goto_0

    .line 184
    :cond_1
    new-instance v0, Landroid/widget/FrameLayout;

    invoke-direct {v0, p0}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Lcom/jo0sef/flow/MainActivity;->cover:Landroid/view/View;

    invoke-static {}, Lcom/jo0sef/flow/S;->bg()I

    move-result v2

    invoke-virtual {v0, v2}, Landroid/view/View;->setBackgroundColor(I)V

    iget-object v0, p0, Lcom/jo0sef/flow/MainActivity;->cover:Landroid/view/View;

    invoke-virtual {v0, v1}, Landroid/view/View;->setClickable(Z)V

    const-string v0, "Flow is locked. Tap to unlock."

    const-string v2, "\u0641\u0644\u0648 \u0645\u0642\u0641\u0648\u0644. \u0627\u0636\u063a\u0637 \u0644\u0644\u0641\u062a\u062d."

    .line 185
    invoke-static {v0, v2}, Lcom/jo0sef/flow/S;->l(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const/high16 v2, 0x41800000    # 16.0f

    invoke-static {p0, v0, v2, v1}, Lcom/jo0sef/flow/Ui;->tv(Landroid/content/Context;Ljava/lang/String;FZ)Landroid/widget/TextView;

    move-result-object v0

    invoke-static {v0}, Lcom/jo0sef/flow/Ui;->ctr(Landroid/widget/TextView;)Landroid/widget/TextView;

    move-result-object v0

    iget-object v1, p0, Lcom/jo0sef/flow/MainActivity;->cover:Landroid/view/View;

    check-cast v1, Landroid/widget/FrameLayout;

    new-instance v2, Landroid/widget/FrameLayout$LayoutParams;

    const/4 v3, -0x2

    const/16 v4, 0x11

    const/4 v5, -0x1

    invoke-direct {v2, v5, v3, v4}, Landroid/widget/FrameLayout$LayoutParams;-><init>(III)V

    invoke-virtual {v1, v0, v2}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    iget-object v0, p0, Lcom/jo0sef/flow/MainActivity;->cover:Landroid/view/View;

    new-instance v1, Lcom/jo0sef/flow/MainActivity$$ExternalSyntheticLambda21;

    invoke-direct {v1, p0}, Lcom/jo0sef/flow/MainActivity$$ExternalSyntheticLambda21;-><init>(Lcom/jo0sef/flow/MainActivity;)V

    invoke-virtual {v0, v1}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 186
    iget-object v0, p0, Lcom/jo0sef/flow/MainActivity;->root:Landroid/widget/FrameLayout;

    iget-object v1, p0, Lcom/jo0sef/flow/MainActivity;->cover:Landroid/view/View;

    new-instance v2, Landroid/widget/FrameLayout$LayoutParams;

    invoke-direct {v2, v5, v5}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v0, v1, v2}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    invoke-virtual {p0}, Lcom/jo0sef/flow/MainActivity;->askAuth()V

    return-void

    .line 183
    :cond_2
    :goto_0
    sput-boolean v1, Lcom/jo0sef/flow/MainActivity;->authed:Z

    :cond_3
    :goto_1
    return-void
.end method

.method closeOverlay(Landroid/view/View;)V
    .locals 1

    .line 102
    iget-object v0, p0, Lcom/jo0sef/flow/MainActivity;->overlays:Ljava/util/List;

    invoke-interface {v0, p1}, Ljava/util/List;->remove(Ljava/lang/Object;)Z

    iget-object v0, p0, Lcom/jo0sef/flow/MainActivity;->root:Landroid/widget/FrameLayout;

    invoke-virtual {v0, p1}, Landroid/widget/FrameLayout;->removeView(Landroid/view/View;)V

    iget-object v0, p0, Lcom/jo0sef/flow/MainActivity;->playerView:Lcom/jo0sef/flow/PlayerView;

    if-ne p1, v0, :cond_0

    invoke-virtual {v0}, Lcom/jo0sef/flow/PlayerView;->detach()V

    const/4 v0, 0x0

    iput-object v0, p0, Lcom/jo0sef/flow/MainActivity;->playerView:Lcom/jo0sef/flow/PlayerView;

    invoke-virtual {p0}, Lcom/jo0sef/flow/MainActivity;->playerChanged()V

    :cond_0
    instance-of v0, p1, Lcom/jo0sef/flow/TrashView;

    if-nez v0, :cond_1

    instance-of p1, p1, Lcom/jo0sef/flow/ToolsView;

    if-eqz p1, :cond_2

    :cond_1
    invoke-virtual {p0}, Lcom/jo0sef/flow/MainActivity;->refreshFiles()V

    :cond_2
    return-void
.end method

.method folderPrompt()V
    .locals 4

    .line 165
    invoke-static {}, Lcom/jo0sef/flow/S;->sharedAllowed()Z

    move-result v0

    if-nez v0, :cond_1

    iget-boolean v0, p0, Lcom/jo0sef/flow/MainActivity;->supportShowing:Z

    if-nez v0, :cond_1

    invoke-virtual {p0}, Lcom/jo0sef/flow/MainActivity;->isFinishing()Z

    move-result v0

    if-nez v0, :cond_1

    invoke-virtual {p0}, Lcom/jo0sef/flow/MainActivity;->isDestroyed()Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_0

    .line 166
    :cond_0
    iget-boolean v0, p0, Lcom/jo0sef/flow/MainActivity;->askedShared:Z

    if-nez v0, :cond_1

    sget-object v0, Lcom/jo0sef/flow/S;->sp:Landroid/content/SharedPreferences;

    const/4 v1, 0x0

    const-string v2, "sharedAsked"

    invoke-interface {v0, v2, v1}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v0

    if-nez v0, :cond_1

    iget-object v0, p0, Lcom/jo0sef/flow/MainActivity;->screens:[Lcom/jo0sef/flow/Screen;

    if-eqz v0, :cond_1

    const/4 v0, 0x1

    .line 167
    iput-boolean v0, p0, Lcom/jo0sef/flow/MainActivity;->askedShared:Z

    sget-object v1, Lcom/jo0sef/flow/S;->sp:Landroid/content/SharedPreferences;

    invoke-interface {v1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v1

    invoke-interface {v1, v2, v0}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->apply()V

    const-string v0, "Create the Flow folder?"

    const-string v1, "\u0646\u0639\u0645\u0644 \u0641\u0648\u0644\u062f\u0631 Flow\u061f"

    .line 168
    invoke-static {v0, v1}, Lcom/jo0sef/flow/S;->l(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const-string v1, "Flow can create a \"Flow\" folder in your phone storage. Drop files or folders into it and they appear in the app when you open it. This needs \"All files access\"."

    const-string v2, "Flow \u064a\u0642\u062f\u0631 \u064a\u0639\u0645\u0644 \u0641\u0648\u0644\u062f\u0631 \u0627\u0633\u0645\u0647 Flow \u0641\u064a \u0630\u0627\u0643\u0631\u0629 \u0627\u0644\u0645\u0648\u0628\u0627\u064a\u0644. \u062d\u0637 \u0641\u064a\u0647 \u0645\u0644\u0641\u0627\u062a \u0623\u0648 \u0641\u0648\u0644\u062f\u0631\u0627\u062a \u0648\u0647\u062a\u0638\u0647\u0631 \u0641\u064a \u0627\u0644\u062a\u0637\u0628\u064a\u0642 \u0623\u0648\u0644 \u0645\u0627 \u062a\u0641\u062a\u062d\u0647. \u062f\u0647 \u0645\u062d\u062a\u0627\u062c \u0635\u0644\u0627\u062d\u064a\u0629 \"\u0627\u0644\u0648\u0635\u0648\u0644 \u0644\u0643\u0644 \u0627\u0644\u0645\u0644\u0641\u0627\u062a\"."

    invoke-static {v1, v2}, Lcom/jo0sef/flow/S;->l(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    const-string v2, "Allow"

    const-string v3, "\u0627\u0633\u0645\u062d"

    invoke-static {v2, v3}, Lcom/jo0sef/flow/S;->l(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    new-instance v3, Lcom/jo0sef/flow/MainActivity$$ExternalSyntheticLambda4;

    invoke-direct {v3, p0}, Lcom/jo0sef/flow/MainActivity$$ExternalSyntheticLambda4;-><init>(Lcom/jo0sef/flow/MainActivity;)V

    invoke-static {p0, v0, v1, v2, v3}, Lcom/jo0sef/flow/Ui;->confirm(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/Runnable;)V

    :cond_1
    :goto_0
    return-void
.end method

.method handleIntent(Landroid/content/Intent;)V
    .locals 3

    if-nez p1, :cond_0

    return-void

    :cond_0
    const-string v0, "android.intent.action.SEND"

    .line 43
    invoke-virtual {p1}, Landroid/content/Intent;->getAction()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    const/4 v1, 0x0

    if-eqz v0, :cond_1

    const-string v0, "android.intent.extra.TEXT"

    invoke-virtual {p1, v0}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_2

    const-string v2, "https?://\\S+"

    invoke-static {v2}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v2

    invoke-virtual {v2, v0}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object v0

    invoke-virtual {v0}, Ljava/util/regex/Matcher;->find()Z

    move-result v2

    if-eqz v2, :cond_2

    invoke-virtual {v0}, Ljava/util/regex/Matcher;->group()Ljava/lang/String;

    move-result-object v0

    goto :goto_0

    :cond_1
    const-string v0, "android.intent.action.VIEW"

    .line 44
    invoke-virtual {p1}, Landroid/content/Intent;->getAction()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_2

    invoke-virtual {p1}, Landroid/content/Intent;->getData()Landroid/net/Uri;

    move-result-object v0

    if-eqz v0, :cond_2

    invoke-virtual {p1}, Landroid/content/Intent;->getDataString()Ljava/lang/String;

    move-result-object v0

    goto :goto_0

    :cond_2
    move-object v0, v1

    :goto_0
    if-eqz v0, :cond_3

    .line 45
    invoke-virtual {p1, v1}, Landroid/content/Intent;->setAction(Ljava/lang/String;)Landroid/content/Intent;

    invoke-virtual {p0, v0}, Lcom/jo0sef/flow/MainActivity;->startLink(Ljava/lang/String;)V

    :cond_3
    return-void
.end method

.method synthetic lambda$askBattery$18$com-jo0sef-flow-MainActivity(Landroid/content/DialogInterface;I)V
    .locals 0

    .line 204
    invoke-virtual {p0}, Lcom/jo0sef/flow/MainActivity;->requestBattery()V

    return-void
.end method

.method synthetic lambda$build$3$com-jo0sef-flow-MainActivity(Landroid/view/View;)V
    .locals 0

    .line 61
    invoke-virtual {p0}, Lcom/jo0sef/flow/MainActivity;->stopPlayer()V

    return-void
.end method

.method synthetic lambda$build$4$com-jo0sef-flow-MainActivity(Landroid/view/View;)V
    .locals 0

    .line 62
    invoke-virtual {p0}, Lcom/jo0sef/flow/MainActivity;->openPlayer()V

    return-void
.end method

.method synthetic lambda$build$5$com-jo0sef-flow-MainActivity(ILandroid/view/View;)V
    .locals 1

    .line 70
    iget p2, p0, Lcom/jo0sef/flow/MainActivity;->tab:I

    if-ne p1, p2, :cond_0

    const/4 p2, 0x2

    if-ne p1, p2, :cond_0

    iget-object v0, p0, Lcom/jo0sef/flow/MainActivity;->screens:[Lcom/jo0sef/flow/Screen;

    aget-object p2, v0, p2

    check-cast p2, Lcom/jo0sef/flow/FilesScreen;

    invoke-virtual {p2}, Lcom/jo0sef/flow/FilesScreen;->goRoot()V

    :cond_0
    invoke-virtual {p0, p1}, Lcom/jo0sef/flow/MainActivity;->selectTab(I)V

    return-void
.end method

.method synthetic lambda$checkLock$17$com-jo0sef-flow-MainActivity(Landroid/view/View;)V
    .locals 0

    .line 185
    invoke-virtual {p0}, Lcom/jo0sef/flow/MainActivity;->askAuth()V

    return-void
.end method

.method synthetic lambda$folderPrompt$16$com-jo0sef-flow-MainActivity()V
    .locals 0

    .line 168
    invoke-virtual {p0}, Lcom/jo0sef/flow/MainActivity;->askShared()V

    return-void
.end method

.method synthetic lambda$maybeSupport$10$com-jo0sef-flow-MainActivity(Landroid/content/DialogInterface;I)V
    .locals 1

    .line 148
    :try_start_0
    new-instance p1, Landroid/content/Intent;

    const-string p2, "android.intent.action.VIEW"

    const-string v0, "https://ipn.eg/S/youssefelbaheriy/instapay/0sXT6v"

    invoke-static {v0}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v0

    invoke-direct {p1, p2, v0}, Landroid/content/Intent;-><init>(Ljava/lang/String;Landroid/net/Uri;)V

    invoke-virtual {p0, p1}, Lcom/jo0sef/flow/MainActivity;->startActivity(Landroid/content/Intent;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :catchall_0
    return-void
.end method

.method synthetic lambda$maybeSupport$11$com-jo0sef-flow-MainActivity(Landroid/content/DialogInterface;I)V
    .locals 1

    .line 0
    const-string p1, "clipboard"

    .line 149
    invoke-virtual {p0, p1}, Lcom/jo0sef/flow/MainActivity;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroid/content/ClipboardManager;

    const-string p2, "u"

    const-string v0, "01551295248"

    invoke-static {p2, v0}, Landroid/content/ClipData;->newPlainText(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Landroid/content/ClipData;

    move-result-object p2

    invoke-virtual {p1, p2}, Landroid/content/ClipboardManager;->setPrimaryClip(Landroid/content/ClipData;)V

    const-string p1, "\u0627\u062a\u0646\u0633\u062e: 01551295248"

    invoke-static {p0, p1}, Lcom/jo0sef/flow/Ui;->toast(Landroid/content/Context;Ljava/lang/String;)V

    return-void
.end method

.method synthetic lambda$maybeSupport$12$com-jo0sef-flow-MainActivity(Landroid/content/DialogInterface;)V
    .locals 0

    .line 0
    const/4 p1, 0x0

    .line 151
    iput-boolean p1, p0, Lcom/jo0sef/flow/MainActivity;->supportShowing:Z

    :try_start_0
    invoke-virtual {p0}, Lcom/jo0sef/flow/MainActivity;->folderPrompt()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :catchall_0
    return-void
.end method

.method synthetic lambda$onCreate$0$com-jo0sef-flow-MainActivity()V
    .locals 0

    .line 31
    :try_start_0
    invoke-static {p0}, Lcom/jo0sef/flow/OldNotice;->check(Landroid/app/Activity;)V

    invoke-static {p0}, Lcom/jo0sef/flow/Updater;->auto(Landroid/app/Activity;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :catchall_0
    return-void
.end method

.method synthetic lambda$onCreate$1$com-jo0sef-flow-MainActivity(Landroid/view/View;Landroid/view/WindowInsets;)Landroid/view/WindowInsets;
    .locals 2

    .line 37
    invoke-virtual {p2}, Landroid/view/WindowInsets;->getSystemWindowInsetTop()I

    move-result p1

    invoke-virtual {p2}, Landroid/view/WindowInsets;->getSystemWindowInsetBottom()I

    move-result v0

    iget v1, p0, Lcom/jo0sef/flow/MainActivity;->topInset:I

    if-ne p1, v1, :cond_0

    iget v1, p0, Lcom/jo0sef/flow/MainActivity;->bottomInset:I

    if-eq v0, v1, :cond_1

    :cond_0
    iput p1, p0, Lcom/jo0sef/flow/MainActivity;->topInset:I

    iput v0, p0, Lcom/jo0sef/flow/MainActivity;->bottomInset:I

    invoke-virtual {p0}, Lcom/jo0sef/flow/MainActivity;->layoutChrome()V

    :cond_1
    invoke-virtual {p2}, Landroid/view/WindowInsets;->consumeSystemWindowInsets()Landroid/view/WindowInsets;

    move-result-object p1

    return-object p1
.end method

.method synthetic lambda$onResume$13$com-jo0sef-flow-MainActivity()V
    .locals 0

    .line 161
    :try_start_0
    invoke-virtual {p0}, Lcom/jo0sef/flow/MainActivity;->maybeSupport()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :catchall_0
    return-void
.end method

.method synthetic lambda$onResume$14$com-jo0sef-flow-MainActivity(I)V
    .locals 3

    .line 162
    :try_start_0
    invoke-virtual {p0}, Lcom/jo0sef/flow/MainActivity;->refreshFiles()V

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "Imported from the Flow folder: "

    const-string v2, "\u0627\u062a\u0633\u062a\u0648\u0631\u062f \u0645\u0646 \u0641\u0648\u0644\u062f\u0631 Flow: "

    invoke-static {v1, v2}, Lcom/jo0sef/flow/S;->l(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1}, Lcom/jo0sef/flow/Ui;->toast(Landroid/content/Context;Ljava/lang/String;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :catchall_0
    return-void
.end method

.method synthetic lambda$onResume$15$com-jo0sef-flow-MainActivity()V
    .locals 2

    .line 162
    invoke-static {}, Lcom/jo0sef/flow/S;->syncShared()I

    move-result v0

    if-lez v0, :cond_0

    new-instance v1, Lcom/jo0sef/flow/MainActivity$$ExternalSyntheticLambda11;

    invoke-direct {v1, p0, v0}, Lcom/jo0sef/flow/MainActivity$$ExternalSyntheticLambda11;-><init>(Lcom/jo0sef/flow/MainActivity;I)V

    invoke-virtual {p0, v1}, Lcom/jo0sef/flow/MainActivity;->runOnUiThread(Ljava/lang/Runnable;)V

    :cond_0
    return-void
.end method

.method synthetic lambda$showImage$7$com-jo0sef-flow-MainActivity(Landroid/widget/FrameLayout;Landroid/view/View;)V
    .locals 0

    .line 114
    invoke-virtual {p0, p1}, Lcom/jo0sef/flow/MainActivity;->closeOverlay(Landroid/view/View;)V

    return-void
.end method

.method synthetic lambda$showImage$8$com-jo0sef-flow-MainActivity(Ljava/io/File;I)V
    .locals 0

    .line 0
    if-nez p2, :cond_0

    .line 116
    invoke-static {p0, p1}, Lcom/jo0sef/flow/Actions;->share(Landroid/content/Context;Ljava/io/File;)V

    goto :goto_0

    :cond_0
    invoke-static {p0, p1}, Lcom/jo0sef/flow/ToolsFix;->saveDevice(Landroid/content/Context;Ljava/io/File;)V

    :goto_0
    return-void
.end method

.method synthetic lambda$showImage$9$com-jo0sef-flow-MainActivity(Ljava/io/File;Landroid/view/View;)V
    .locals 2

    .line 116
    invoke-virtual {p1}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object p2

    const-string v0, "Share"

    invoke-static {v0}, Lcom/jo0sef/flow/S;->t(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const-string v1, "Save to device"

    invoke-static {v1}, Lcom/jo0sef/flow/S;->t(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    filled-new-array {v0, v1}, [Ljava/lang/String;

    move-result-object v0

    new-instance v1, Lcom/jo0sef/flow/MainActivity$$ExternalSyntheticLambda0;

    invoke-direct {v1, p0, p1}, Lcom/jo0sef/flow/MainActivity$$ExternalSyntheticLambda0;-><init>(Lcom/jo0sef/flow/MainActivity;Ljava/io/File;)V

    invoke-static {p0, p2, v0, v1}, Lcom/jo0sef/flow/Ui;->choose(Landroid/content/Context;Ljava/lang/String;[Ljava/lang/String;Lcom/jo0sef/flow/Ui$Pick;)V

    return-void
.end method

.method synthetic lambda$startLinkEx$20$com-jo0sef-flow-MainActivity(Landroid/app/AlertDialog;Ljava/lang/String;Ljava/lang/String;Lorg/json/JSONObject;Ljava/lang/String;)V
    .locals 0

    .line 219
    invoke-virtual {p1}, Landroid/app/AlertDialog;->dismiss()V

    if-eqz p4, :cond_0

    new-instance p1, Lcom/jo0sef/flow/PickerView;

    invoke-direct {p1, p0, p4}, Lcom/jo0sef/flow/PickerView;-><init>(Lcom/jo0sef/flow/MainActivity;Lorg/json/JSONObject;)V

    invoke-virtual {p0, p1}, Lcom/jo0sef/flow/MainActivity;->overlay(Landroid/view/View;)V

    return-void

    :cond_0
    if-nez p5, :cond_1

    goto :goto_0

    :cond_1
    move-object p3, p5

    :goto_0
    invoke-virtual {p0, p2, p3}, Lcom/jo0sef/flow/MainActivity;->startLinkEx2(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method synthetic lambda$startLinkEx$21$com-jo0sef-flow-MainActivity(Landroid/app/AlertDialog;Ljava/lang/String;Ljava/lang/String;Z)V
    .locals 0

    .line 221
    invoke-virtual {p1}, Landroid/app/AlertDialog;->dismiss()V

    const/4 p1, 0x1

    invoke-virtual {p0, p2, p1}, Lcom/jo0sef/flow/MainActivity;->startLinkEx(Ljava/lang/String;Z)V

    return-void
.end method

.method synthetic lambda$startLinkEx$22$com-jo0sef-flow-MainActivity(Ljava/lang/String;Landroid/content/DialogInterface;I)V
    .locals 0

    .line 0
    const-string p2, "Updating extractors..."

    const-string p3, "\u0628\u062d\u062f\u0651\u062b \u0623\u062f\u0648\u0627\u062a \u0627\u0644\u0627\u0633\u062a\u062e\u0631\u0627\u062c..."

    .line 221
    invoke-static {p2, p3}, Lcom/jo0sef/flow/S;->l(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2

    invoke-static {p0, p2}, Lcom/jo0sef/flow/Ui;->busy(Landroid/content/Context;Ljava/lang/String;)Landroid/app/AlertDialog;

    move-result-object p2

    new-instance p3, Lcom/jo0sef/flow/MainActivity$$ExternalSyntheticLambda18;

    invoke-direct {p3, p0, p2, p1}, Lcom/jo0sef/flow/MainActivity$$ExternalSyntheticLambda18;-><init>(Lcom/jo0sef/flow/MainActivity;Landroid/app/AlertDialog;Ljava/lang/String;)V

    invoke-static {p3}, Lcom/jo0sef/flow/Engine;->update(Lcom/jo0sef/flow/Engine$Done;)V

    return-void
.end method

.method synthetic lambda$startLinkEx$23$com-jo0sef-flow-MainActivity(Landroid/app/AlertDialog;Ljava/lang/String;ZLorg/json/JSONObject;Ljava/lang/String;)V
    .locals 1

    .line 216
    invoke-virtual {p1}, Landroid/app/AlertDialog;->dismiss()V

    invoke-static {p5}, Lcom/jo0sef/flow/PlaylistFlow;->localize(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p5

    if-nez p4, :cond_3

    if-nez p5, :cond_0

    .line 218
    invoke-static {p2}, Lcom/jo0sef/flow/Mgr;->add(Ljava/lang/String;)Lcom/jo0sef/flow/Job;

    const/4 p1, 0x1

    invoke-virtual {p0, p1}, Lcom/jo0sef/flow/MainActivity;->selectTab(I)V

    return-void

    :cond_0
    const-string p1, "instagram.com"

    .line 219
    invoke-virtual {p2, p1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result p1

    if-eqz p1, :cond_1

    if-nez p3, :cond_1

    const-string p1, "Trying another way..."

    const-string p3, "\u0628\u062c\u0631\u0628 \u0637\u0631\u064a\u0642\u0629 \u062a\u0627\u0646\u064a\u0629..."

    invoke-static {p1, p3}, Lcom/jo0sef/flow/S;->l(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1}, Lcom/jo0sef/flow/Ui;->busy(Landroid/content/Context;Ljava/lang/String;)Landroid/app/AlertDialog;

    move-result-object p1

    new-instance p3, Lcom/jo0sef/flow/MainActivity$$ExternalSyntheticLambda19;

    invoke-direct {p3, p0, p1, p2, p5}, Lcom/jo0sef/flow/MainActivity$$ExternalSyntheticLambda19;-><init>(Lcom/jo0sef/flow/MainActivity;Landroid/app/AlertDialog;Ljava/lang/String;Ljava/lang/String;)V

    invoke-static {p0, p2, p3}, Lcom/jo0sef/flow/IgWeb;->fetch(Landroid/content/Context;Ljava/lang/String;Lcom/jo0sef/flow/Engine$Result;)V

    return-void

    .line 220
    :cond_1
    invoke-static {p0}, Lcom/jo0sef/flow/Ui;->builder(Landroid/content/Context;)Landroid/app/AlertDialog$Builder;

    move-result-object p1

    const-string p4, "Could not read this link"

    const-string v0, "\u0645\u0639\u0631\u0641\u062a\u0634 \u0623\u0642\u0631\u0627 \u0627\u0644\u0631\u0627\u0628\u0637 \u062f\u0647"

    invoke-static {p4, v0}, Lcom/jo0sef/flow/S;->l(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p4

    invoke-virtual {p1, p4}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object p1

    new-instance p4, Ljava/lang/StringBuilder;

    invoke-direct {p4}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p4, p5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p5, "\n\nIf this site changed recently, try Settings > Downloads > Update now."

    const-string v0, "\n\n\u0644\u0648 \u0627\u0644\u0645\u0648\u0642\u0639 \u0627\u062a\u063a\u064a\u0631 \u0642\u0631\u064a\u0628\u060c \u062c\u0631\u0628 \u0627\u0644\u0625\u0639\u062f\u0627\u062f\u0627\u062a > \u0627\u0644\u062a\u0646\u0632\u064a\u0644\u0627\u062a > \u062d\u062f\u0651\u062b \u062f\u0644\u0648\u0642\u062a\u064a."

    invoke-static {p5, v0}, Lcom/jo0sef/flow/S;->l(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p5

    invoke-virtual {p4, p5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p4

    invoke-virtual {p1, p4}, Landroid/app/AlertDialog$Builder;->setMessage(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object p1

    if-nez p3, :cond_2

    const-string p3, "Try updating extractors"

    const-string p4, "\u062c\u0631\u0651\u0628 \u062a\u062d\u062f\u0651\u062b \u0623\u062f\u0648\u0627\u062a \u0627\u0644\u0627\u0633\u062a\u062e\u0631\u0627\u062c"

    .line 221
    invoke-static {p3, p4}, Lcom/jo0sef/flow/S;->l(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p3

    new-instance p4, Lcom/jo0sef/flow/MainActivity$$ExternalSyntheticLambda20;

    invoke-direct {p4, p0, p2}, Lcom/jo0sef/flow/MainActivity$$ExternalSyntheticLambda20;-><init>(Lcom/jo0sef/flow/MainActivity;Ljava/lang/String;)V

    invoke-virtual {p1, p3, p4}, Landroid/app/AlertDialog$Builder;->setPositiveButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    :cond_2
    const-string p2, "OK"

    const/4 p3, 0x0

    .line 222
    invoke-virtual {p1, p2, p3}, Landroid/app/AlertDialog$Builder;->setNegativeButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    invoke-virtual {p1}, Landroid/app/AlertDialog$Builder;->create()Landroid/app/AlertDialog;

    move-result-object p1

    invoke-static {p1}, Lcom/jo0sef/flow/Ui;->show(Landroid/app/AlertDialog;)Landroid/app/AlertDialog;

    return-void

    .line 224
    :cond_3
    new-instance p1, Lcom/jo0sef/flow/PickerView;

    invoke-direct {p1, p0, p4}, Lcom/jo0sef/flow/PickerView;-><init>(Lcom/jo0sef/flow/MainActivity;Lorg/json/JSONObject;)V

    invoke-virtual {p0, p1}, Lcom/jo0sef/flow/MainActivity;->overlay(Landroid/view/View;)V

    return-void
.end method

.method synthetic lambda$startLinkEx2$19$com-jo0sef-flow-MainActivity(Ljava/lang/String;Landroid/content/DialogInterface;I)V
    .locals 0

    .line 210
    new-instance p2, Lcom/jo0sef/flow/BrowserView;

    invoke-direct {p2, p0}, Lcom/jo0sef/flow/BrowserView;-><init>(Lcom/jo0sef/flow/MainActivity;)V

    invoke-virtual {p0, p2}, Lcom/jo0sef/flow/MainActivity;->overlay(Landroid/view/View;)V

    invoke-virtual {p2, p1}, Lcom/jo0sef/flow/BrowserView;->go(Ljava/lang/String;)V

    return-void
.end method

.method layoutChrome()V
    .locals 9

    .line 78
    iget-object v0, p0, Lcom/jo0sef/flow/MainActivity;->tabbar:Landroid/widget/LinearLayout;

    invoke-virtual {v0}, Landroid/widget/LinearLayout;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v0

    check-cast v0, Landroid/widget/FrameLayout$LayoutParams;

    const/4 v1, 0x0

    invoke-virtual {v0, v1, v1, v1, v1}, Landroid/widget/FrameLayout$LayoutParams;->setMargins(IIII)V

    const/high16 v2, 0x42700000    # 60.0f

    invoke-static {v2}, Lcom/jo0sef/flow/Ui;->dp(F)I

    move-result v3

    iget v4, p0, Lcom/jo0sef/flow/MainActivity;->bottomInset:I

    add-int/2addr v3, v4

    iput v3, v0, Landroid/widget/FrameLayout$LayoutParams;->height:I

    iget-object v3, p0, Lcom/jo0sef/flow/MainActivity;->tabbar:Landroid/widget/LinearLayout;

    const/high16 v4, 0x40800000    # 4.0f

    invoke-static {v4}, Lcom/jo0sef/flow/Ui;->dp(F)I

    move-result v5

    const/high16 v6, 0x40c00000    # 6.0f

    invoke-static {v6}, Lcom/jo0sef/flow/Ui;->dp(F)I

    move-result v7

    invoke-static {v4}, Lcom/jo0sef/flow/Ui;->dp(F)I

    move-result v4

    invoke-static {v6}, Lcom/jo0sef/flow/Ui;->dp(F)I

    move-result v6

    iget v8, p0, Lcom/jo0sef/flow/MainActivity;->bottomInset:I

    add-int/2addr v6, v8

    invoke-virtual {v3, v5, v7, v4, v6}, Landroid/widget/LinearLayout;->setPaddingRelative(IIII)V

    iget-object v3, p0, Lcom/jo0sef/flow/MainActivity;->tabbar:Landroid/widget/LinearLayout;

    invoke-virtual {v3, v0}, Landroid/widget/LinearLayout;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 79
    invoke-static {v2}, Lcom/jo0sef/flow/Ui;->dp(F)I

    move-result v0

    iget v2, p0, Lcom/jo0sef/flow/MainActivity;->bottomInset:I

    add-int/2addr v0, v2

    const/high16 v2, 0x41000000    # 8.0f

    invoke-static {v2}, Lcom/jo0sef/flow/Ui;->dp(F)I

    move-result v2

    add-int/2addr v0, v2

    .line 80
    iget-object v2, p0, Lcom/jo0sef/flow/MainActivity;->mini:Landroid/widget/LinearLayout;

    invoke-virtual {v2}, Landroid/widget/LinearLayout;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v2

    check-cast v2, Landroid/widget/FrameLayout$LayoutParams;

    const/high16 v3, 0x41900000    # 18.0f

    invoke-static {v3}, Lcom/jo0sef/flow/Ui;->dp(F)I

    move-result v4

    invoke-static {v3}, Lcom/jo0sef/flow/Ui;->dp(F)I

    move-result v3

    invoke-virtual {v2, v4, v1, v3, v0}, Landroid/widget/FrameLayout$LayoutParams;->setMargins(IIII)V

    iget-object v0, p0, Lcom/jo0sef/flow/MainActivity;->mini:Landroid/widget/LinearLayout;

    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 81
    invoke-virtual {p0}, Lcom/jo0sef/flow/MainActivity;->updateContentMargin()V

    iget-object v0, p0, Lcom/jo0sef/flow/MainActivity;->content:Landroid/widget/FrameLayout;

    iget v2, p0, Lcom/jo0sef/flow/MainActivity;->topInset:I

    invoke-virtual {v0, v1, v2, v1, v1}, Landroid/widget/FrameLayout;->setPaddingRelative(IIII)V

    return-void
.end method

.method maybeSupport()V
    .locals 8

    .line 142
    invoke-virtual {p0}, Lcom/jo0sef/flow/MainActivity;->isFinishing()Z

    move-result v0

    if-nez v0, :cond_6

    invoke-virtual {p0}, Lcom/jo0sef/flow/MainActivity;->isDestroyed()Z

    move-result v0

    if-nez v0, :cond_6

    iget-boolean v0, p0, Lcom/jo0sef/flow/MainActivity;->supportShowing:Z

    if-eqz v0, :cond_0

    goto/16 :goto_1

    .line 143
    :cond_0
    new-instance v0, Ljava/text/SimpleDateFormat;

    const-string v1, "yyyyMMdd"

    sget-object v2, Ljava/util/Locale;->US:Ljava/util/Locale;

    invoke-direct {v0, v1, v2}, Ljava/text/SimpleDateFormat;-><init>(Ljava/lang/String;Ljava/util/Locale;)V

    new-instance v1, Ljava/util/Date;

    invoke-direct {v1}, Ljava/util/Date;-><init>()V

    invoke-virtual {v0, v1}, Ljava/text/SimpleDateFormat;->format(Ljava/util/Date;)Ljava/lang/String;

    move-result-object v0

    .line 144
    iget-boolean v1, p0, Lcom/jo0sef/flow/MainActivity;->askedSupport:Z

    if-nez v1, :cond_5

    sget-object v1, Lcom/jo0sef/flow/S;->sp:Landroid/content/SharedPreferences;

    const-string v2, ""

    const-string v3, "supportDay"

    invoke-interface {v1, v3, v2}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_1

    goto/16 :goto_0

    :cond_1
    const/4 v1, 0x1

    .line 145
    iput-boolean v1, p0, Lcom/jo0sef/flow/MainActivity;->supportShowing:Z

    .line 146
    iput-boolean v1, p0, Lcom/jo0sef/flow/MainActivity;->askedSupport:Z

    sget-object v2, Lcom/jo0sef/flow/S;->sp:Landroid/content/SharedPreferences;

    invoke-interface {v2}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v2

    invoke-interface {v2, v3, v0}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 147
    invoke-static {p0}, Lcom/jo0sef/flow/Ui;->builder(Landroid/content/Context;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    const-string v2, "\u200f\u0627\u062f\u0639\u0645 Flow"

    invoke-virtual {v0, v2}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    const-string v2, "\u200fFlow \u0645\u062c\u0627\u0646\u064a\u060c \u0648\u062a\u0639\u0628\u062a \u0641\u064a\u0647 \u0639\u0634\u0627\u0646 \u064a\u0641\u064a\u062f\u0643 \u2764\n\u200f\u0644\u0648 \u0639\u062c\u0628\u0643 \u0648\u062d\u0627\u0628\u0628 \u062a\u062f\u0639\u0645\u0646\u064a\u060c \u062a\u0642\u062f\u0631 \u062a\u062f\u0639\u0645\u0646\u064a \u0639\u0644\u0649 \u0625\u0646\u0633\u062a\u0627 \u0628\u0627\u064a \u0623\u0648 \u0627\u062a\u0635\u0627\u0644\u0627\u062a \u0643\u0627\u0634.\n\u200f\u0634\u0643\u0631\u0627 \u0644\u0627\u0633\u062a\u062e\u062f\u0627\u0645\u0643 Flow."

    invoke-virtual {v0, v2}, Landroid/app/AlertDialog$Builder;->setMessage(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    new-instance v2, Lcom/jo0sef/flow/MainActivity$$ExternalSyntheticLambda22;

    invoke-direct {v2, p0}, Lcom/jo0sef/flow/MainActivity$$ExternalSyntheticLambda22;-><init>(Lcom/jo0sef/flow/MainActivity;)V

    const-string v3, "InstaPay"

    .line 148
    invoke-virtual {v0, v3, v2}, Landroid/app/AlertDialog$Builder;->setPositiveButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    new-instance v2, Lcom/jo0sef/flow/MainActivity$$ExternalSyntheticLambda23;

    invoke-direct {v2, p0}, Lcom/jo0sef/flow/MainActivity$$ExternalSyntheticLambda23;-><init>(Lcom/jo0sef/flow/MainActivity;)V

    const-string v3, "\u0627\u0646\u0633\u062e \u0631\u0642\u0645 \u0643\u0627\u0634"

    .line 149
    invoke-virtual {v0, v3, v2}, Landroid/app/AlertDialog$Builder;->setNeutralButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    const-string v2, "\u0628\u0639\u062f\u064a\u0646"

    const/4 v3, 0x0

    .line 150
    invoke-virtual {v0, v2, v3}, Landroid/app/AlertDialog$Builder;->setNegativeButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    .line 151
    invoke-virtual {v0}, Landroid/app/AlertDialog$Builder;->create()Landroid/app/AlertDialog;

    move-result-object v0

    new-instance v2, Lcom/jo0sef/flow/MainActivity$$ExternalSyntheticLambda24;

    invoke-direct {v2, p0}, Lcom/jo0sef/flow/MainActivity$$ExternalSyntheticLambda24;-><init>(Lcom/jo0sef/flow/MainActivity;)V

    invoke-virtual {v0, v2}, Landroid/app/AlertDialog;->setOnDismissListener(Landroid/content/DialogInterface$OnDismissListener;)V

    const/4 v2, 0x0

    invoke-virtual {v0, v2}, Landroid/app/AlertDialog;->setCanceledOnTouchOutside(Z)V

    invoke-virtual {v0, v2}, Landroid/app/AlertDialog;->setCancelable(Z)V

    invoke-static {v0}, Lcom/jo0sef/flow/Ui;->show(Landroid/app/AlertDialog;)Landroid/app/AlertDialog;

    .line 153
    :try_start_0
    invoke-virtual {v0}, Landroid/app/AlertDialog;->getWindow()Landroid/view/Window;

    move-result-object v2

    invoke-virtual {v2}, Landroid/view/Window;->getDecorView()Landroid/view/View;

    move-result-object v2

    invoke-virtual {v2, v1}, Landroid/view/View;->setLayoutDirection(I)V

    const v1, 0x102000b

    .line 154
    invoke-virtual {v0, v1}, Landroid/app/AlertDialog;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/TextView;

    const/4 v2, 0x5

    const/4 v4, 0x4

    if-eqz v1, :cond_2

    invoke-virtual {v1, v4}, Landroid/widget/TextView;->setTextDirection(I)V

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setTextAlignment(I)V

    .line 155
    :cond_2
    invoke-virtual {p0}, Lcom/jo0sef/flow/MainActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    const-string v5, "alertTitle"

    const-string v6, "id"

    const-string v7, "android"

    invoke-virtual {v1, v5, v6, v7}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result v1

    if-eqz v1, :cond_3

    invoke-virtual {v0, v1}, Landroid/app/AlertDialog;->findViewById(I)Landroid/view/View;

    move-result-object v0

    move-object v3, v0

    check-cast v3, Landroid/widget/TextView;

    :cond_3
    if-eqz v3, :cond_4

    invoke-virtual {v3, v4}, Landroid/widget/TextView;->setTextDirection(I)V

    invoke-virtual {v3, v2}, Landroid/widget/TextView;->setTextAlignment(I)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :catchall_0
    :cond_4
    return-void

    .line 144
    :cond_5
    :goto_0
    invoke-virtual {p0}, Lcom/jo0sef/flow/MainActivity;->folderPrompt()V

    :cond_6
    :goto_1
    return-void
.end method

.method minimizePlayer()V
    .locals 1

    .line 126
    iget-object v0, p0, Lcom/jo0sef/flow/MainActivity;->playerView:Lcom/jo0sef/flow/PlayerView;

    if-eqz v0, :cond_0

    invoke-virtual {p0, v0}, Lcom/jo0sef/flow/MainActivity;->closeOverlay(Landroid/view/View;)V

    :cond_0
    return-void
.end method

.method protected onActivityResult(IILandroid/content/Intent;)V
    .locals 4

    .line 235
    invoke-super {p0, p1, p2, p3}, Landroid/app/Activity;->onActivityResult(IILandroid/content/Intent;)V

    const/16 v0, 0xc

    const/4 v1, 0x0

    const/4 v2, -0x1

    if-ne p1, v0, :cond_1

    if-ne p2, v2, :cond_0

    const/4 p1, 0x1

    .line 236
    sput-boolean p1, Lcom/jo0sef/flow/MainActivity;->authed:Z

    iget-object p1, p0, Lcom/jo0sef/flow/MainActivity;->cover:Landroid/view/View;

    if-eqz p1, :cond_0

    iget-object p2, p0, Lcom/jo0sef/flow/MainActivity;->root:Landroid/widget/FrameLayout;

    invoke-virtual {p2, p1}, Landroid/widget/FrameLayout;->removeView(Landroid/view/View;)V

    iput-object v1, p0, Lcom/jo0sef/flow/MainActivity;->cover:Landroid/view/View;

    :cond_0
    return-void

    :cond_1
    const/4 v0, 0x0

    .line 237
    iput-boolean v0, p0, Lcom/jo0sef/flow/MainActivity;->pickingFile:Z

    const/16 v3, 0xd

    if-ne p1, v3, :cond_3

    if-ne p2, v2, :cond_2

    if-eqz p3, :cond_2

    .line 238
    invoke-virtual {p3}, Landroid/content/Intent;->getData()Landroid/net/Uri;

    move-result-object p1

    if-eqz p1, :cond_2

    iget-object p1, p0, Lcom/jo0sef/flow/MainActivity;->pendingPick:Lcom/jo0sef/flow/MainActivity$UriCb;

    if-eqz p1, :cond_2

    new-instance p1, Ljava/util/ArrayList;

    invoke-direct {p1}, Ljava/util/ArrayList;-><init>()V

    invoke-virtual {p3}, Landroid/content/Intent;->getData()Landroid/net/Uri;

    move-result-object p2

    invoke-interface {p1, p2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    iget-object p2, p0, Lcom/jo0sef/flow/MainActivity;->pendingPick:Lcom/jo0sef/flow/MainActivity$UriCb;

    iput-object v1, p0, Lcom/jo0sef/flow/MainActivity;->pendingPick:Lcom/jo0sef/flow/MainActivity$UriCb;

    invoke-interface {p2, p1}, Lcom/jo0sef/flow/MainActivity$UriCb;->on(Ljava/util/List;)V

    :cond_2
    return-void

    :cond_3
    const/16 v3, 0xb

    if-ne p1, v3, :cond_6

    if-ne p2, v2, :cond_6

    if-eqz p3, :cond_6

    .line 239
    iget-object p1, p0, Lcom/jo0sef/flow/MainActivity;->pendingPick:Lcom/jo0sef/flow/MainActivity$UriCb;

    if-eqz p1, :cond_6

    .line 240
    new-instance p1, Ljava/util/ArrayList;

    invoke-direct {p1}, Ljava/util/ArrayList;-><init>()V

    invoke-virtual {p3}, Landroid/content/Intent;->getClipData()Landroid/content/ClipData;

    move-result-object p2

    if-eqz p2, :cond_4

    :goto_0
    invoke-virtual {p3}, Landroid/content/Intent;->getClipData()Landroid/content/ClipData;

    move-result-object p2

    invoke-virtual {p2}, Landroid/content/ClipData;->getItemCount()I

    move-result p2

    if-ge v0, p2, :cond_5

    invoke-virtual {p3}, Landroid/content/Intent;->getClipData()Landroid/content/ClipData;

    move-result-object p2

    invoke-virtual {p2, v0}, Landroid/content/ClipData;->getItemAt(I)Landroid/content/ClipData$Item;

    move-result-object p2

    invoke-virtual {p2}, Landroid/content/ClipData$Item;->getUri()Landroid/net/Uri;

    move-result-object p2

    invoke-interface {p1, p2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    :cond_4
    invoke-virtual {p3}, Landroid/content/Intent;->getData()Landroid/net/Uri;

    move-result-object p2

    if-eqz p2, :cond_5

    invoke-virtual {p3}, Landroid/content/Intent;->getData()Landroid/net/Uri;

    move-result-object p2

    invoke-interface {p1, p2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 241
    :cond_5
    iget-object p2, p0, Lcom/jo0sef/flow/MainActivity;->pendingPick:Lcom/jo0sef/flow/MainActivity$UriCb;

    iput-object v1, p0, Lcom/jo0sef/flow/MainActivity;->pendingPick:Lcom/jo0sef/flow/MainActivity$UriCb;

    invoke-interface {p2, p1}, Lcom/jo0sef/flow/MainActivity$UriCb;->on(Ljava/util/List;)V

    :cond_6
    return-void
.end method

.method public dispatchTouchEvent(Landroid/view/MotionEvent;)Z
    .locals 1

    invoke-static {p0, p1}, Lcom/jo0sef/flow/BackSwipe;->handle(Landroid/app/Activity;Landroid/view/MotionEvent;)Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    return v0

    :cond_0
    invoke-super {p0, p1}, Landroid/app/Activity;->dispatchTouchEvent(Landroid/view/MotionEvent;)Z

    move-result v0

    return v0
.end method

.method public onBackPressed()V
    .locals 3

    .line 104
    iget-object v0, p0, Lcom/jo0sef/flow/MainActivity;->overlays:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v0

    const/4 v1, 0x1

    if-nez v0, :cond_2

    iget-object v0, p0, Lcom/jo0sef/flow/MainActivity;->overlays:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v2

    sub-int/2addr v2, v1

    invoke-interface {v0, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/view/View;

    instance-of v1, v0, Lcom/jo0sef/flow/BrowserView;

    if-eqz v1, :cond_0

    move-object v1, v0

    check-cast v1, Lcom/jo0sef/flow/BrowserView;

    iget-object v2, v1, Lcom/jo0sef/flow/BrowserView;->web:Landroid/webkit/WebView;

    invoke-virtual {v2}, Landroid/webkit/WebView;->canGoBack()Z

    move-result v2

    if-eqz v2, :cond_0

    iget-object v0, v1, Lcom/jo0sef/flow/BrowserView;->web:Landroid/webkit/WebView;

    invoke-virtual {v0}, Landroid/webkit/WebView;->goBack()V

    return-void

    :cond_0
    iget-object v1, p0, Lcom/jo0sef/flow/MainActivity;->playerView:Lcom/jo0sef/flow/PlayerView;

    if-ne v0, v1, :cond_1

    invoke-virtual {p0}, Lcom/jo0sef/flow/MainActivity;->minimizePlayer()V

    goto :goto_0

    :cond_1
    invoke-virtual {p0, v0}, Lcom/jo0sef/flow/MainActivity;->closeOverlay(Landroid/view/View;)V

    :goto_0
    return-void

    .line 105
    :cond_2
    iget-object v0, p0, Lcom/jo0sef/flow/MainActivity;->screens:[Lcom/jo0sef/flow/Screen;

    iget v2, p0, Lcom/jo0sef/flow/MainActivity;->tab:I

    aget-object v0, v0, v2

    invoke-virtual {v0}, Lcom/jo0sef/flow/Screen;->back()Z

    move-result v0

    if-eqz v0, :cond_3

    return-void

    .line 106
    :cond_3
    invoke-virtual {p0, v1}, Lcom/jo0sef/flow/MainActivity;->moveTaskToBack(Z)Z

    return-void
.end method

.method protected onCreate(Landroid/os/Bundle;)V
    .locals 3

    .line 31
    invoke-super {p0, p1}, Landroid/app/Activity;->onCreate(Landroid/os/Bundle;)V

    sput-object p0, Lcom/jo0sef/flow/MainActivity;->cur:Lcom/jo0sef/flow/MainActivity;

    invoke-static {p0}, Lcom/jo0sef/flow/S;->init(Landroid/content/Context;)V

    invoke-virtual {p0}, Lcom/jo0sef/flow/MainActivity;->getResources()Landroid/content/res/Resources;

    move-result-object p1

    invoke-virtual {p1}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object p1

    iget p1, p1, Landroid/util/DisplayMetrics;->density:F

    sput p1, Lcom/jo0sef/flow/Ui;->density:F

    invoke-static {}, Lcom/jo0sef/flow/Mgr;->load()V

    :try_start_0
    invoke-static {}, Lcom/jo0sef/flow/Mgr;->resumePending()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :catchall_0
    sget-object p1, Lcom/jo0sef/flow/Updater;->main:Landroid/os/Handler;

    new-instance v0, Lcom/jo0sef/flow/MainActivity$$ExternalSyntheticLambda2;

    invoke-direct {v0, p0}, Lcom/jo0sef/flow/MainActivity$$ExternalSyntheticLambda2;-><init>(Lcom/jo0sef/flow/MainActivity;)V

    const-wide/16 v1, 0xfa0

    invoke-virtual {p1, v0, v1, v2}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    invoke-static {p0}, Lcom/jo0sef/flow/Engine;->init(Landroid/content/Context;)V

    invoke-static {}, Lcom/jo0sef/flow/Engine;->updateIfDue()V

    .line 32
    sget p1, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v0, 0x21

    if-lt p1, v0, :cond_0

    const-string p1, "android.permission.POST_NOTIFICATIONS"

    invoke-virtual {p0, p1}, Lcom/jo0sef/flow/MainActivity;->checkSelfPermission(Ljava/lang/String;)I

    move-result v0

    if-eqz v0, :cond_0

    filled-new-array {p1}, [Ljava/lang/String;

    move-result-object p1

    const/4 v0, 0x7

    invoke-virtual {p0, p1, v0}, Lcom/jo0sef/flow/MainActivity;->requestPermissions([Ljava/lang/String;I)V

    .line 33
    :cond_0
    invoke-virtual {p0}, Lcom/jo0sef/flow/MainActivity;->getWindow()Landroid/view/Window;

    move-result-object p1

    invoke-virtual {p1}, Landroid/view/Window;->getDecorView()Landroid/view/View;

    move-result-object p1

    invoke-static {}, Lcom/jo0sef/flow/S;->light()Z

    move-result v0

    const/4 v1, 0x0

    if-eqz v0, :cond_1

    const/16 v0, 0x2000

    goto :goto_0

    :cond_1
    move v0, v1

    :goto_0
    const/16 v2, 0x700

    or-int/2addr v0, v2

    invoke-virtual {p1, v0}, Landroid/view/View;->setSystemUiVisibility(I)V

    .line 34
    invoke-virtual {p0}, Lcom/jo0sef/flow/MainActivity;->getWindow()Landroid/view/Window;

    move-result-object p1

    invoke-virtual {p1, v1}, Landroid/view/Window;->setStatusBarColor(I)V

    invoke-virtual {p0}, Lcom/jo0sef/flow/MainActivity;->getWindow()Landroid/view/Window;

    move-result-object p1

    invoke-virtual {p1, v1}, Landroid/view/Window;->setNavigationBarColor(I)V

    const/high16 p1, 0x41e00000    # 28.0f

    .line 35
    invoke-static {p1}, Lcom/jo0sef/flow/Ui;->dp(F)I

    move-result p1

    iput p1, p0, Lcom/jo0sef/flow/MainActivity;->topInset:I

    const/high16 p1, 0x41800000    # 16.0f

    invoke-static {p1}, Lcom/jo0sef/flow/Ui;->dp(F)I

    move-result p1

    iput p1, p0, Lcom/jo0sef/flow/MainActivity;->bottomInset:I

    .line 36
    new-instance p1, Landroid/widget/FrameLayout;

    invoke-direct {p1, p0}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;)V

    iput-object p1, p0, Lcom/jo0sef/flow/MainActivity;->root:Landroid/widget/FrameLayout;

    invoke-static {}, Lcom/jo0sef/flow/S;->isAr()Z

    move-result v0

    invoke-virtual {p1, v0}, Landroid/widget/FrameLayout;->setLayoutDirection(I)V

    iget-object p1, p0, Lcom/jo0sef/flow/MainActivity;->root:Landroid/widget/FrameLayout;

    invoke-virtual {p0, p1}, Lcom/jo0sef/flow/MainActivity;->setContentView(Landroid/view/View;)V

    .line 37
    iget-object p1, p0, Lcom/jo0sef/flow/MainActivity;->root:Landroid/widget/FrameLayout;

    new-instance v0, Lcom/jo0sef/flow/MainActivity$$ExternalSyntheticLambda3;

    invoke-direct {v0, p0}, Lcom/jo0sef/flow/MainActivity$$ExternalSyntheticLambda3;-><init>(Lcom/jo0sef/flow/MainActivity;)V

    invoke-virtual {p1, v0}, Landroid/widget/FrameLayout;->setOnApplyWindowInsetsListener(Landroid/view/View$OnApplyWindowInsetsListener;)V

    .line 38
    invoke-virtual {p0}, Lcom/jo0sef/flow/MainActivity;->build()V

    invoke-virtual {p0}, Lcom/jo0sef/flow/MainActivity;->getIntent()Landroid/content/Intent;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcom/jo0sef/flow/MainActivity;->handleIntent(Landroid/content/Intent;)V

    return-void
.end method

.method protected onDestroy()V
    .locals 2

    .line 76
    sget-object v0, Lcom/jo0sef/flow/Player;->listeners:Ljava/util/List;

    iget-object v1, p0, Lcom/jo0sef/flow/MainActivity;->playListener:Ljava/lang/Runnable;

    invoke-interface {v0, v1}, Ljava/util/List;->remove(Ljava/lang/Object;)Z

    iget-object v0, p0, Lcom/jo0sef/flow/MainActivity;->playerView:Lcom/jo0sef/flow/PlayerView;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Lcom/jo0sef/flow/PlayerView;->detach()V

    :cond_0
    invoke-super {p0}, Landroid/app/Activity;->onDestroy()V

    sget-object v0, Lcom/jo0sef/flow/MainActivity;->cur:Lcom/jo0sef/flow/MainActivity;

    if-ne v0, p0, :cond_1

    const/4 v0, 0x0

    sput-object v0, Lcom/jo0sef/flow/MainActivity;->cur:Lcom/jo0sef/flow/MainActivity;

    :cond_1
    return-void
.end method

.method protected onNewIntent(Landroid/content/Intent;)V
    .locals 0

    .line 40
    invoke-super {p0, p1}, Landroid/app/Activity;->onNewIntent(Landroid/content/Intent;)V

    invoke-virtual {p0, p1}, Lcom/jo0sef/flow/MainActivity;->handleIntent(Landroid/content/Intent;)V

    return-void
.end method

.method public onRequestPermissionsResult(I[Ljava/lang/String;[I)V
    .locals 0

    .line 177
    invoke-super {p0, p1, p2, p3}, Landroid/app/Activity;->onRequestPermissionsResult(I[Ljava/lang/String;[I)V

    const/16 p2, 0x8

    if-ne p1, p2, :cond_0

    invoke-virtual {p0}, Lcom/jo0sef/flow/MainActivity;->onResume()V

    :cond_0
    return-void
.end method

.method protected onResume()V
    .locals 4

    invoke-static {}, Lcom/jo0sef/flow/ToolsFix;->autoSave()V

    .line 160
    invoke-super {p0}, Landroid/app/Activity;->onResume()V

    .line 161
    iget-object v0, p0, Lcom/jo0sef/flow/MainActivity;->root:Landroid/widget/FrameLayout;

    new-instance v1, Lcom/jo0sef/flow/MainActivity$$ExternalSyntheticLambda13;

    invoke-direct {v1, p0}, Lcom/jo0sef/flow/MainActivity$$ExternalSyntheticLambda13;-><init>(Lcom/jo0sef/flow/MainActivity;)V

    const-wide/16 v2, 0x3e8

    invoke-virtual {v0, v1, v2, v3}, Landroid/widget/FrameLayout;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 162
    invoke-static {}, Lcom/jo0sef/flow/S;->sharedAllowed()Z

    move-result v0

    if-eqz v0, :cond_0

    new-instance v0, Ljava/lang/Thread;

    new-instance v1, Lcom/jo0sef/flow/MainActivity$$ExternalSyntheticLambda14;

    invoke-direct {v1, p0}, Lcom/jo0sef/flow/MainActivity$$ExternalSyntheticLambda14;-><init>(Lcom/jo0sef/flow/MainActivity;)V

    invoke-direct {v0, v1}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;)V

    invoke-virtual {v0}, Ljava/lang/Thread;->start()V

    :cond_0
    return-void
.end method

.method protected onStart()V
    .locals 0

    .line 179
    invoke-super {p0}, Landroid/app/Activity;->onStart()V

    invoke-virtual {p0}, Lcom/jo0sef/flow/MainActivity;->checkLock()V

    return-void
.end method

.method protected onStop()V
    .locals 4

    .line 138
    invoke-super {p0}, Landroid/app/Activity;->onStop()V

    sget-boolean v0, Lcom/jo0sef/flow/Player;->audio:Z

    if-nez v0, :cond_0

    const/4 v0, 0x0

    invoke-static {v0}, Lcom/jo0sef/flow/Player;->setSurface(Landroid/view/Surface;)V

    :cond_0
    sget-object v0, Lcom/jo0sef/flow/S;->sp:Landroid/content/SharedPreferences;

    const-string v1, "applock"

    const/4 v2, 0x0

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v0

    if-eqz v0, :cond_1

    sget-object v0, Lcom/jo0sef/flow/S;->sp:Landroid/content/SharedPreferences;

    const-string v1, "lockleave"

    const/4 v3, 0x1

    invoke-interface {v0, v1, v3}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v0

    if-eqz v0, :cond_1

    iget-boolean v0, p0, Lcom/jo0sef/flow/MainActivity;->pickingFile:Z

    if-nez v0, :cond_1

    sput-boolean v2, Lcom/jo0sef/flow/MainActivity;->authed:Z

    :cond_1
    return-void
.end method

.method openBrowser()V
    .locals 1

    .line 97
    new-instance v0, Lcom/jo0sef/flow/BrowserView;

    invoke-direct {v0, p0}, Lcom/jo0sef/flow/BrowserView;-><init>(Lcom/jo0sef/flow/MainActivity;)V

    invoke-virtual {p0, v0}, Lcom/jo0sef/flow/MainActivity;->overlay(Landroid/view/View;)V

    return-void
.end method

.method openPlayer()V
    .locals 1

    .line 123
    invoke-static {}, Lcom/jo0sef/flow/Player;->active()Z

    move-result v0

    if-eqz v0, :cond_1

    iget-object v0, p0, Lcom/jo0sef/flow/MainActivity;->playerView:Lcom/jo0sef/flow/PlayerView;

    if-eqz v0, :cond_0

    goto :goto_0

    .line 124
    :cond_0
    new-instance v0, Lcom/jo0sef/flow/PlayerView;

    invoke-direct {v0, p0}, Lcom/jo0sef/flow/PlayerView;-><init>(Lcom/jo0sef/flow/MainActivity;)V

    iput-object v0, p0, Lcom/jo0sef/flow/MainActivity;->playerView:Lcom/jo0sef/flow/PlayerView;

    invoke-virtual {p0, v0}, Lcom/jo0sef/flow/MainActivity;->overlay(Landroid/view/View;)V

    invoke-virtual {p0}, Lcom/jo0sef/flow/MainActivity;->playerChanged()V

    :cond_1
    :goto_0
    return-void
.end method

.method openTools()V
    .locals 1

    .line 98
    new-instance v0, Lcom/jo0sef/flow/ToolsView;

    invoke-direct {v0, p0}, Lcom/jo0sef/flow/ToolsView;-><init>(Lcom/jo0sef/flow/MainActivity;)V

    invoke-virtual {p0, v0}, Lcom/jo0sef/flow/MainActivity;->overlay(Landroid/view/View;)V

    return-void
.end method

.method openTrash()V
    .locals 1

    .line 96
    new-instance v0, Lcom/jo0sef/flow/TrashView;

    invoke-direct {v0, p0}, Lcom/jo0sef/flow/TrashView;-><init>(Lcom/jo0sef/flow/MainActivity;)V

    invoke-virtual {p0, v0}, Lcom/jo0sef/flow/MainActivity;->overlay(Landroid/view/View;)V

    return-void
.end method

.method overlay(Landroid/view/View;)V
    .locals 3

    .line 101
    iget-object v0, p0, Lcom/jo0sef/flow/MainActivity;->overlays:Ljava/util/List;

    invoke-interface {v0, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    iget-object v0, p0, Lcom/jo0sef/flow/MainActivity;->root:Landroid/widget/FrameLayout;

    new-instance v1, Landroid/widget/FrameLayout$LayoutParams;

    const/4 v2, -0x1

    invoke-direct {v1, v2, v2}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v0, p1, v1}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    return-void
.end method

.method pickFiles(Ljava/lang/String;Lcom/jo0sef/flow/MainActivity$UriCb;)V
    .locals 2

    .line 230
    iput-object p2, p0, Lcom/jo0sef/flow/MainActivity;->pendingPick:Lcom/jo0sef/flow/MainActivity$UriCb;

    const/4 p2, 0x1

    iput-boolean p2, p0, Lcom/jo0sef/flow/MainActivity;->pickingFile:Z

    new-instance v0, Landroid/content/Intent;

    const-string v1, "android.intent.action.OPEN_DOCUMENT"

    invoke-direct {v0, v1}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    const-string v1, "android.intent.category.OPENABLE"

    invoke-virtual {v0, v1}, Landroid/content/Intent;->addCategory(Ljava/lang/String;)Landroid/content/Intent;

    const-string v1, "android.intent.extra.ALLOW_MULTIPLE"

    invoke-virtual {v0, v1, p2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Z)Landroid/content/Intent;

    const-string p2, ","

    .line 231
    invoke-virtual {p1, p2}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v1

    if-eqz v1, :cond_0

    const-string v1, "*/*"

    invoke-virtual {v0, v1}, Landroid/content/Intent;->setType(Ljava/lang/String;)Landroid/content/Intent;

    const-string v1, "android.intent.extra.MIME_TYPES"

    invoke-virtual {p1, p2}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, v1, p1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;[Ljava/lang/String;)Landroid/content/Intent;

    goto :goto_0

    :cond_0
    invoke-virtual {v0, p1}, Landroid/content/Intent;->setType(Ljava/lang/String;)Landroid/content/Intent;

    :goto_0
    const/16 p1, 0xb

    .line 232
    invoke-virtual {p0, v0, p1}, Lcom/jo0sef/flow/MainActivity;->startActivityForResult(Landroid/content/Intent;I)V

    return-void
.end method

.method pickFolder(Lcom/jo0sef/flow/MainActivity$UriCb;)V
    .locals 1

    .line 178
    iput-object p1, p0, Lcom/jo0sef/flow/MainActivity;->pendingPick:Lcom/jo0sef/flow/MainActivity$UriCb;

    const/4 p1, 0x1

    iput-boolean p1, p0, Lcom/jo0sef/flow/MainActivity;->pickingFile:Z

    new-instance p1, Landroid/content/Intent;

    const-string v0, "android.intent.action.OPEN_DOCUMENT_TREE"

    invoke-direct {p1, v0}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    const/16 v0, 0xd

    invoke-virtual {p0, p1, v0}, Lcom/jo0sef/flow/MainActivity;->startActivityForResult(Landroid/content/Intent;I)V

    return-void
.end method

.method playFile(Ljava/io/File;)V
    .locals 1

    .line 121
    iget-object v0, p0, Lcom/jo0sef/flow/MainActivity;->playerView:Lcom/jo0sef/flow/PlayerView;

    if-eqz v0, :cond_0

    invoke-virtual {p0, v0}, Lcom/jo0sef/flow/MainActivity;->closeOverlay(Landroid/view/View;)V

    :cond_0
    invoke-static {p0, p1}, Lcom/jo0sef/flow/Player;->start(Landroid/content/Context;Ljava/io/File;)V

    invoke-virtual {p0}, Lcom/jo0sef/flow/MainActivity;->openPlayer()V

    return-void
.end method

.method playerChanged()V
    .locals 6

    .line 129
    invoke-static {}, Lcom/jo0sef/flow/Player;->active()Z

    move-result v0

    const/4 v1, 0x1

    const/4 v2, 0x0

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/jo0sef/flow/MainActivity;->playerView:Lcom/jo0sef/flow/PlayerView;

    if-nez v0, :cond_0

    move v0, v1

    goto :goto_0

    :cond_0
    move v0, v2

    :goto_0
    iget-object v3, p0, Lcom/jo0sef/flow/MainActivity;->mini:Landroid/widget/LinearLayout;

    invoke-virtual {v3}, Landroid/widget/LinearLayout;->getVisibility()I

    move-result v3

    if-nez v3, :cond_1

    goto :goto_1

    :cond_1
    move v1, v2

    .line 130
    :goto_1
    iget-object v3, p0, Lcom/jo0sef/flow/MainActivity;->mini:Landroid/widget/LinearLayout;

    if-eqz v0, :cond_2

    move v4, v2

    goto :goto_2

    :cond_2
    const/16 v4, 0x8

    :goto_2
    invoke-virtual {v3, v4}, Landroid/widget/LinearLayout;->setVisibility(I)V

    if-eq v0, v1, :cond_3

    invoke-virtual {p0}, Lcom/jo0sef/flow/MainActivity;->updateContentMargin()V

    :cond_3
    if-eqz v0, :cond_7

    .line 132
    iget-object v0, p0, Lcom/jo0sef/flow/MainActivity;->miniTitle:Landroid/widget/TextView;

    sget-object v1, Lcom/jo0sef/flow/Player;->title:Ljava/lang/String;

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    iget-object v0, p0, Lcom/jo0sef/flow/MainActivity;->miniPlay:Landroid/widget/ImageView;

    invoke-static {}, Lcom/jo0sef/flow/Player;->playing()Z

    move-result v1

    if-eqz v1, :cond_4

    const v1, 0x7f02001a

    goto :goto_3

    :cond_4
    const v1, 0x7f02001c

    :goto_3
    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setImageResource(I)V

    .line 133
    sget-object v0, Lcom/jo0sef/flow/Player;->cover:Landroid/graphics/Bitmap;

    if-eqz v0, :cond_5

    iget-object v0, p0, Lcom/jo0sef/flow/MainActivity;->miniArt:Landroid/widget/ImageView;

    sget-object v1, Lcom/jo0sef/flow/Player;->cover:Landroid/graphics/Bitmap;

    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setImageBitmap(Landroid/graphics/Bitmap;)V

    iget-object v0, p0, Lcom/jo0sef/flow/MainActivity;->miniArt:Landroid/widget/ImageView;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    goto :goto_5

    :cond_5
    iget-object v0, p0, Lcom/jo0sef/flow/MainActivity;->miniArt:Landroid/widget/ImageView;

    sget-boolean v1, Lcom/jo0sef/flow/Player;->audio:Z

    if-eqz v1, :cond_6

    const v1, 0x7f020017

    goto :goto_4

    :cond_6
    const v1, 0x7f020016

    :goto_4
    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setImageResource(I)V

    iget-object v0, p0, Lcom/jo0sef/flow/MainActivity;->miniArt:Landroid/widget/ImageView;

    invoke-static {}, Lcom/jo0sef/flow/S;->accent()I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setColorFilter(I)V

    iget-object v0, p0, Lcom/jo0sef/flow/MainActivity;->miniArt:Landroid/widget/ImageView;

    invoke-static {}, Lcom/jo0sef/flow/S;->accent()I

    move-result v1

    const v3, 0x3e4ccccd    # 0.2f

    invoke-static {v1, v3}, Lcom/jo0sef/flow/S;->alpha(IF)I

    move-result v1

    const/high16 v3, 0x41100000    # 9.0f

    invoke-static {v1, v3}, Lcom/jo0sef/flow/Ui;->rect(IF)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    iget-object v0, p0, Lcom/jo0sef/flow/MainActivity;->miniArt:Landroid/widget/ImageView;

    const/high16 v1, 0x41000000    # 8.0f

    invoke-static {v1}, Lcom/jo0sef/flow/Ui;->dp(F)I

    move-result v3

    invoke-static {v1}, Lcom/jo0sef/flow/Ui;->dp(F)I

    move-result v4

    invoke-static {v1}, Lcom/jo0sef/flow/Ui;->dp(F)I

    move-result v5

    invoke-static {v1}, Lcom/jo0sef/flow/Ui;->dp(F)I

    move-result v1

    invoke-virtual {v0, v3, v4, v5, v1}, Landroid/widget/ImageView;->setPaddingRelative(IIII)V

    .line 134
    :goto_5
    sget-object v0, Lcom/jo0sef/flow/Player;->cover:Landroid/graphics/Bitmap;

    if-eqz v0, :cond_7

    iget-object v0, p0, Lcom/jo0sef/flow/MainActivity;->miniArt:Landroid/widget/ImageView;

    invoke-virtual {v0}, Landroid/widget/ImageView;->clearColorFilter()V

    iget-object v0, p0, Lcom/jo0sef/flow/MainActivity;->miniArt:Landroid/widget/ImageView;

    invoke-virtual {v0, v2, v2, v2, v2}, Landroid/widget/ImageView;->setPaddingRelative(IIII)V

    :cond_7
    return-void
.end method

.method rebuild()V
    .locals 0

    .line 93
    invoke-virtual {p0}, Lcom/jo0sef/flow/MainActivity;->recreate()V

    return-void
.end method

.method refreshFiles()V
    .locals 2

    invoke-static {}, Lcom/jo0sef/flow/ToolsFix;->autoSave()V


    .line 94
    iget-object v0, p0, Lcom/jo0sef/flow/MainActivity;->screens:[Lcom/jo0sef/flow/Screen;

    const/4 v1, 0x2

    aget-object v0, v0, v1

    check-cast v0, Lcom/jo0sef/flow/FilesScreen;

    invoke-virtual {v0}, Lcom/jo0sef/flow/FilesScreen;->reload()V

    return-void
.end method

.method requestBattery()V
    .locals 4

    const-string v0, "package:"

    .line 207
    :try_start_0
    new-instance v1, Landroid/content/Intent;

    const-string v2, "android.settings.REQUEST_IGNORE_BATTERY_OPTIMIZATIONS"

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0}, Lcom/jo0sef/flow/MainActivity;->getPackageName()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v0

    invoke-direct {v1, v2, v0}, Landroid/content/Intent;-><init>(Ljava/lang/String;Landroid/net/Uri;)V

    invoke-virtual {p0, v1}, Lcom/jo0sef/flow/MainActivity;->startActivity(Landroid/content/Intent;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    :catch_0
    return-void
.end method

.method selectTab(I)V
    .locals 7

    .line 88
    iget v0, p0, Lcom/jo0sef/flow/MainActivity;->tab:I

    if-ne p1, v0, :cond_0

    iget-object v0, p0, Lcom/jo0sef/flow/MainActivity;->views:[Landroid/view/View;

    aget-object v0, v0, p1

    invoke-virtual {v0}, Landroid/view/View;->getVisibility()I

    move-result v0

    if-eqz v0, :cond_1

    :cond_0
    iget-object v0, p0, Lcom/jo0sef/flow/MainActivity;->screens:[Lcom/jo0sef/flow/Screen;

    iget v1, p0, Lcom/jo0sef/flow/MainActivity;->tab:I

    aget-object v0, v0, v1

    invoke-virtual {v0}, Lcom/jo0sef/flow/Screen;->onHide()V

    .line 89
    :cond_1
    iput p1, p0, Lcom/jo0sef/flow/MainActivity;->tab:I

    sput p1, Lcom/jo0sef/flow/MainActivity;->lastTab:I

    const/4 v0, 0x0

    move v1, v0

    :goto_0
    const/4 v2, 0x4

    if-ge v1, v2, :cond_3

    iget-object v2, p0, Lcom/jo0sef/flow/MainActivity;->views:[Landroid/view/View;

    aget-object v2, v2, v1

    if-ne v1, p1, :cond_2

    move v3, v0

    goto :goto_1

    :cond_2
    const/16 v3, 0x8

    :goto_1
    invoke-virtual {v2, v3}, Landroid/view/View;->setVisibility(I)V

    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_3
    move v1, v0

    :goto_2
    if-ge v1, v2, :cond_7

    .line 90
    iget-object v3, p0, Lcom/jo0sef/flow/MainActivity;->tabbar:Landroid/widget/LinearLayout;

    invoke-virtual {v3, v1}, Landroid/widget/LinearLayout;->getChildAt(I)Landroid/view/View;

    move-result-object v3

    check-cast v3, Landroid/widget/LinearLayout;

    const/4 v4, 0x1

    if-ne v1, p1, :cond_4

    move v5, v4

    goto :goto_3

    :cond_4
    move v5, v0

    :goto_3
    if-eqz v5, :cond_5

    invoke-static {}, Lcom/jo0sef/flow/S;->accent()I

    move-result v5

    goto :goto_4

    :cond_5
    invoke-static {}, Lcom/jo0sef/flow/S;->light()Z

    move-result v5

    if-eqz v5, :cond_6

    const v5, -0x757167

    goto :goto_4

    :cond_6
    const v5, -0x71716d

    :goto_4
    invoke-virtual {v3, v0}, Landroid/widget/LinearLayout;->getChildAt(I)Landroid/view/View;

    move-result-object v6

    check-cast v6, Landroid/widget/ImageView;

    invoke-virtual {v6, v5}, Landroid/widget/ImageView;->setColorFilter(I)V

    invoke-virtual {v3, v4}, Landroid/widget/LinearLayout;->getChildAt(I)Landroid/view/View;

    move-result-object v4

    check-cast v4, Landroid/widget/TextView;

    invoke-virtual {v4, v5}, Landroid/widget/TextView;->setTextColor(I)V

    const/4 v4, 0x0

    invoke-virtual {v3, v4}, Landroid/widget/LinearLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    add-int/lit8 v1, v1, 0x1

    goto :goto_2

    .line 91
    :cond_7
    iget-object v0, p0, Lcom/jo0sef/flow/MainActivity;->screens:[Lcom/jo0sef/flow/Screen;

    aget-object p1, v0, p1

    invoke-virtual {p1}, Lcom/jo0sef/flow/Screen;->onShow()V

    return-void
.end method

.method showImage(Ljava/io/File;)V
    .locals 13

    .line 109
    new-instance v0, Landroid/widget/FrameLayout;

    invoke-direct {v0, p0}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;)V

    const/high16 v1, -0x1000000

    invoke-virtual {v0, v1}, Landroid/widget/FrameLayout;->setBackgroundColor(I)V

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Landroid/widget/FrameLayout;->setClickable(Z)V

    .line 110
    new-instance v2, Landroid/widget/ImageView;

    invoke-direct {v2, p0}, Landroid/widget/ImageView;-><init>(Landroid/content/Context;)V

    sget-object v3, Landroid/widget/ImageView$ScaleType;->FIT_CENTER:Landroid/widget/ImageView$ScaleType;

    invoke-virtual {v2, v3}, Landroid/widget/ImageView;->setScaleType(Landroid/widget/ImageView$ScaleType;)V

    const/16 v3, 0x800

    invoke-static {p1, v3}, Lcom/jo0sef/flow/Thumbs;->decodeFile(Ljava/io/File;I)Landroid/graphics/Bitmap;

    move-result-object v3

    invoke-virtual {v2, v3}, Landroid/widget/ImageView;->setImageBitmap(Landroid/graphics/Bitmap;)V

    new-instance v3, Landroid/widget/FrameLayout$LayoutParams;

    const/4 v4, -0x1

    invoke-direct {v3, v4, v4}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v0, v2, v3}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 111
    new-instance v3, Landroid/view/ScaleGestureDetector;

    new-instance v5, Lcom/jo0sef/flow/MainActivity$2;

    invoke-direct {v5, p0, v2}, Lcom/jo0sef/flow/MainActivity$2;-><init>(Lcom/jo0sef/flow/MainActivity;Landroid/widget/ImageView;)V

    invoke-direct {v3, p0, v5}, Landroid/view/ScaleGestureDetector;-><init>(Landroid/content/Context;Landroid/view/ScaleGestureDetector$OnScaleGestureListener;)V

    .line 112
    new-instance v5, Lcom/jo0sef/flow/MainActivity$$ExternalSyntheticLambda15;

    invoke-direct {v5, v3}, Lcom/jo0sef/flow/MainActivity$$ExternalSyntheticLambda15;-><init>(Landroid/view/ScaleGestureDetector;)V

    invoke-virtual {v2, v5}, Landroid/widget/ImageView;->setOnTouchListener(Landroid/view/View$OnTouchListener;)V

    .line 113
    new-instance v2, Landroid/widget/LinearLayout;

    invoke-direct {v2, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/16 v3, 0x10

    invoke-virtual {v2, v3}, Landroid/widget/LinearLayout;->setGravity(I)V

    const/high16 v3, 0x40c00000    # 6.0f

    invoke-static {v3}, Lcom/jo0sef/flow/Ui;->dp(F)I

    move-result v5

    invoke-static {v3}, Lcom/jo0sef/flow/Ui;->dp(F)I

    move-result v3

    const/4 v6, 0x0

    invoke-virtual {v2, v5, v6, v3, v6}, Landroid/widget/LinearLayout;->setPaddingRelative(IIII)V

    const/high16 v3, 0x41d00000    # 26.0f

    invoke-static {v2, v3}, Lcom/jo0sef/flow/Ui;->glass(Landroid/view/View;F)V

    const v8, 0x7f020001

    const/high16 v9, 0x42400000    # 48.0f

    const/high16 v10, 0x41c00000    # 24.0f

    const/4 v11, -0x1

    .line 114
    new-instance v12, Lcom/jo0sef/flow/MainActivity$$ExternalSyntheticLambda16;

    invoke-direct {v12, p0, v0}, Lcom/jo0sef/flow/MainActivity$$ExternalSyntheticLambda16;-><init>(Lcom/jo0sef/flow/MainActivity;Landroid/widget/FrameLayout;)V

    move-object v7, p0

    invoke-static/range {v7 .. v12}, Lcom/jo0sef/flow/Ui;->iconBtn(Landroid/content/Context;IFFILandroid/view/View$OnClickListener;)Landroid/widget/ImageView;

    move-result-object v3

    invoke-virtual {v2, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 115
    invoke-virtual {p1}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v3

    invoke-static {v3}, Lcom/jo0sef/flow/S;->cleanTitle(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    const/high16 v5, 0x41700000    # 15.0f

    invoke-static {p0, v3, v5, v1, v4}, Lcom/jo0sef/flow/Ui;->tv(Landroid/content/Context;Ljava/lang/String;FZI)Landroid/widget/TextView;

    move-result-object v3

    invoke-virtual {v3, v1}, Landroid/widget/TextView;->setMaxLines(I)V

    sget-object v1, Landroid/text/TextUtils$TruncateAt;->MIDDLE:Landroid/text/TextUtils$TruncateAt;

    invoke-virtual {v3, v1}, Landroid/widget/TextView;->setEllipsize(Landroid/text/TextUtils$TruncateAt;)V

    const/high16 v1, 0x3f800000    # 1.0f

    invoke-static {v1}, Lcom/jo0sef/flow/Ui;->lpw(F)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v1

    invoke-virtual {v2, v3, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    const v8, 0x7f020015

    const/high16 v10, 0x41b00000    # 22.0f

    .line 116
    new-instance v12, Lcom/jo0sef/flow/MainActivity$$ExternalSyntheticLambda17;

    invoke-direct {v12, p0, p1}, Lcom/jo0sef/flow/MainActivity$$ExternalSyntheticLambda17;-><init>(Lcom/jo0sef/flow/MainActivity;Ljava/io/File;)V

    invoke-static/range {v7 .. v12}, Lcom/jo0sef/flow/Ui;->iconBtn(Landroid/content/Context;IFFILandroid/view/View$OnClickListener;)Landroid/widget/ImageView;

    move-result-object p1

    invoke-virtual {v2, p1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 117
    new-instance p1, Landroid/widget/FrameLayout$LayoutParams;

    const/high16 v1, 0x42500000    # 52.0f

    invoke-static {v1}, Lcom/jo0sef/flow/Ui;->dp(F)I

    move-result v1

    const/16 v3, 0x30

    invoke-direct {p1, v4, v1, v3}, Landroid/widget/FrameLayout$LayoutParams;-><init>(III)V

    const/high16 v1, 0x41600000    # 14.0f

    invoke-static {v1}, Lcom/jo0sef/flow/Ui;->dp(F)I

    move-result v3

    iget v4, p0, Lcom/jo0sef/flow/MainActivity;->topInset:I

    const/high16 v5, 0x41000000    # 8.0f

    invoke-static {v5}, Lcom/jo0sef/flow/Ui;->dp(F)I

    move-result v5

    add-int/2addr v4, v5

    invoke-static {v1}, Lcom/jo0sef/flow/Ui;->dp(F)I

    move-result v1

    invoke-virtual {p1, v3, v4, v1, v6}, Landroid/widget/FrameLayout$LayoutParams;->setMargins(IIII)V

    invoke-virtual {v0, v2, p1}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    invoke-virtual {p0, v0}, Lcom/jo0sef/flow/MainActivity;->overlay(Landroid/view/View;)V

    return-void
.end method

.method showInFiles(Ljava/io/File;)V
    .locals 2

    const/4 v0, 0x2

    .line 95
    invoke-virtual {p0, v0}, Lcom/jo0sef/flow/MainActivity;->selectTab(I)V

    iget-object v1, p0, Lcom/jo0sef/flow/MainActivity;->screens:[Lcom/jo0sef/flow/Screen;

    aget-object v0, v1, v0

    check-cast v0, Lcom/jo0sef/flow/FilesScreen;

    if-eqz p1, :cond_0

    invoke-virtual {p1}, Ljava/io/File;->exists()Z

    move-result v1

    if-eqz v1, :cond_0

    goto :goto_0

    :cond_0
    invoke-static {}, Lcom/jo0sef/flow/S;->docs()Ljava/io/File;

    move-result-object p1

    :goto_0
    invoke-virtual {v0, p1}, Lcom/jo0sef/flow/FilesScreen;->open(Ljava/io/File;)V

    return-void
.end method

.method startLink(Ljava/lang/String;)V
    .locals 2

    const/4 v0, 0x0

    .line 195
    invoke-virtual {p0, v0}, Lcom/jo0sef/flow/MainActivity;->selectTab(I)V

    .line 196
    :try_start_0
    new-instance v1, Ljava/net/URI;

    invoke-direct {v1, p1}, Ljava/net/URI;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1}, Ljava/net/URI;->getHost()Ljava/lang/String;

    move-result-object v1
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    const/4 v1, 0x0

    .line 197
    :goto_0
    invoke-static {v1}, Lcom/jo0sef/flow/S;->platformHost(Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_0

    invoke-static {p1}, Lcom/jo0sef/flow/Mgr;->add(Ljava/lang/String;)Lcom/jo0sef/flow/Job;

    const/4 p1, 0x1

    invoke-virtual {p0, p1}, Lcom/jo0sef/flow/MainActivity;->selectTab(I)V

    return-void

    .line 198
    :cond_0
    invoke-virtual {p0, p1, v0}, Lcom/jo0sef/flow/MainActivity;->startLinkEx(Ljava/lang/String;Z)V

    return-void
.end method

.method startLinkEx(Ljava/lang/String;Z)V
    .locals 2

    invoke-static {p0, p1}, Lcom/jo0sef/flow/PlaylistFlow;->intercept(Lcom/jo0sef/flow/MainActivity;Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_0

    return-void

    :cond_0
    const-string v0, "Reading the link..."

    const-string v1, "\u0628\u0642\u0631\u0627 \u0627\u0644\u0631\u0627\u0628\u0637..."

    .line 214
    invoke-static {v0, v1}, Lcom/jo0sef/flow/S;->l(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-static {p0, v0}, Lcom/jo0sef/flow/Ui;->busy(Landroid/content/Context;Ljava/lang/String;)Landroid/app/AlertDialog;

    move-result-object v0

    .line 215
    new-instance v1, Lcom/jo0sef/flow/MainActivity$$ExternalSyntheticLambda12;

    invoke-direct {v1, p0, v0, p1, p2}, Lcom/jo0sef/flow/MainActivity$$ExternalSyntheticLambda12;-><init>(Lcom/jo0sef/flow/MainActivity;Landroid/app/AlertDialog;Ljava/lang/String;Z)V

    invoke-static {p1, v1}, Lcom/jo0sef/flow/Engine;->extract(Ljava/lang/String;Lcom/jo0sef/flow/Engine$Result;)V

    return-void
.end method

.method startLinkEx2(Ljava/lang/String;Ljava/lang/String;)V
    .locals 3

    .line 209
    invoke-static {p0}, Lcom/jo0sef/flow/Ui;->builder(Landroid/content/Context;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    const-string v1, "Could not read this link"

    const-string v2, "\u0645\u0639\u0631\u0641\u062a\u0634 \u0623\u0642\u0631\u0627 \u0627\u0644\u0631\u0627\u0628\u0637 \u062f\u0647"

    invoke-static {v1, v2}, Lcom/jo0sef/flow/S;->l(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    invoke-virtual {v0, p2}, Landroid/app/AlertDialog$Builder;->setMessage(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object p2

    const-string v0, "Open in Browser"

    const-string v1, "\u0627\u0641\u062a\u062d \u0641\u064a \u0627\u0644\u0645\u062a\u0635\u0641\u062d"

    .line 210
    invoke-static {v0, v1}, Lcom/jo0sef/flow/S;->l(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    new-instance v1, Lcom/jo0sef/flow/MainActivity$$ExternalSyntheticLambda1;

    invoke-direct {v1, p0, p1}, Lcom/jo0sef/flow/MainActivity$$ExternalSyntheticLambda1;-><init>(Lcom/jo0sef/flow/MainActivity;Ljava/lang/String;)V

    invoke-virtual {p2, v0, v1}, Landroid/app/AlertDialog$Builder;->setPositiveButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    const-string p1, "OK"

    const/4 v0, 0x0

    .line 211
    invoke-virtual {p2, p1, v0}, Landroid/app/AlertDialog$Builder;->setNegativeButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    invoke-virtual {p2}, Landroid/app/AlertDialog$Builder;->create()Landroid/app/AlertDialog;

    move-result-object p1

    invoke-static {p1}, Lcom/jo0sef/flow/Ui;->show(Landroid/app/AlertDialog;)Landroid/app/AlertDialog;

    return-void
.end method

.method stopPlayer()V
    .locals 1

    .line 127
    iget-object v0, p0, Lcom/jo0sef/flow/MainActivity;->playerView:Lcom/jo0sef/flow/PlayerView;

    if-eqz v0, :cond_0

    invoke-virtual {p0, v0}, Lcom/jo0sef/flow/MainActivity;->closeOverlay(Landroid/view/View;)V

    :cond_0
    invoke-static {}, Lcom/jo0sef/flow/Player;->stop()V

    return-void
.end method

.method updateContentMargin()V
    .locals 4

    const/high16 v0, 0x42700000    # 60.0f

    .line 84
    invoke-static {v0}, Lcom/jo0sef/flow/Ui;->dp(F)I

    move-result v0

    iget v1, p0, Lcom/jo0sef/flow/MainActivity;->bottomInset:I

    add-int/2addr v0, v1

    iget-object v1, p0, Lcom/jo0sef/flow/MainActivity;->mini:Landroid/widget/LinearLayout;

    invoke-virtual {v1}, Landroid/widget/LinearLayout;->getVisibility()I

    move-result v1

    const/4 v2, 0x0

    if-nez v1, :cond_0

    const/4 v1, 0x1

    goto :goto_0

    :cond_0
    move v1, v2

    .line 85
    :goto_0
    iget-object v3, p0, Lcom/jo0sef/flow/MainActivity;->content:Landroid/widget/FrameLayout;

    invoke-virtual {v3}, Landroid/widget/FrameLayout;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v3

    check-cast v3, Landroid/widget/FrameLayout$LayoutParams;

    if-eqz v1, :cond_1

    const/high16 v1, 0x42800000    # 64.0f

    invoke-static {v1}, Lcom/jo0sef/flow/Ui;->dp(F)I

    move-result v2

    :cond_1
    add-int/2addr v0, v2

    iput v0, v3, Landroid/widget/FrameLayout$LayoutParams;->bottomMargin:I

    iget-object v0, p0, Lcom/jo0sef/flow/MainActivity;->content:Landroid/widget/FrameLayout;

    invoke-virtual {v0, v3}, Landroid/widget/FrameLayout;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    return-void
.end method
