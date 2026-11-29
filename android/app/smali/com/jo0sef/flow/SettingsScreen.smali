.class Lcom/jo0sef/flow/SettingsScreen;
.super Lcom/jo0sef/flow/Screen;
.source "SettingsScreen.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/jo0sef/flow/SettingsScreen$Fill;
    }
.end annotation


# static fields
.field static final BLUE:I = -0xf57b01

.field static final BROWN:I = -0x5d7ba2

.field static final GRAY:I = -0x71716d

.field static final GREEN:I = -0xcf2ea8

.field static final INDIGO:I = -0xa1a31a

.field static final ORANGE:I = -0x60f6

.field static final PINK:I = -0xc8a1

.field static final PURPLE:I = -0x40a50e

.field static final RED:I = -0xbac6

.field static final TEAL:I = -0x9b2d01

.field static final YELLOW:I = -0x29f6


# instance fields
.field final builders:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Ljava/lang/Runnable;",
            ">;"
        }
    .end annotation
.end field

.field engineRow:Landroid/widget/TextView;

.field host:Landroid/widget/FrameLayout;

.field final stack:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Landroid/view/View;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method constructor <init>(Lcom/jo0sef/flow/MainActivity;)V
    .locals 0

    .line 24
    invoke-direct {p0, p1}, Lcom/jo0sef/flow/Screen;-><init>(Lcom/jo0sef/flow/MainActivity;)V

    .line 25
    new-instance p1, Ljava/util/ArrayList;

    invoke-direct {p1}, Ljava/util/ArrayList;-><init>()V

    iput-object p1, p0, Lcom/jo0sef/flow/SettingsScreen;->stack:Ljava/util/ArrayList;

    new-instance p1, Ljava/util/ArrayList;

    invoke-direct {p1}, Ljava/util/ArrayList;-><init>()V

    iput-object p1, p0, Lcom/jo0sef/flow/SettingsScreen;->builders:Ljava/util/ArrayList;

    return-void
.end method

.method static synthetic lambda$action$4(Ljava/lang/Runnable;Landroid/view/View;)V
    .locals 0

    .line 84
    invoke-interface {p0}, Ljava/lang/Runnable;->run()V

    return-void
.end method

.method static synthetic lambda$check$7(Ljava/lang/Runnable;Landroid/view/View;)V
    .locals 0

    .line 90
    invoke-interface {p0}, Ljava/lang/Runnable;->run()V

    return-void
.end method

.method static synthetic lambda$danger$5(Ljava/lang/Runnable;Landroid/view/View;)V
    .locals 0

    .line 85
    invoke-interface {p0}, Ljava/lang/Runnable;->run()V

    return-void
.end method

.method static synthetic lambda$nav$3(Ljava/lang/Runnable;Landroid/view/View;)V
    .locals 0

    .line 81
    invoke-interface {p0}, Ljava/lang/Runnable;->run()V

    return-void
.end method

.method static synthetic lambda$protection$43()V
    .locals 3

    .line 214
    sget-object v0, Lcom/jo0sef/flow/S;->sp:Landroid/content/SharedPreferences;

    const-string v1, "applock"

    const/4 v2, 0x0

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    sput-boolean v0, Lcom/jo0sef/flow/MainActivity;->authed:Z

    :cond_0
    return-void
.end method

.method static synthetic lambda$push2$0()V
    .locals 0

    return-void
.end method

.method static synthetic lambda$seg$8(Lcom/jo0sef/flow/Ui$Pick;ILandroid/view/View;)V
    .locals 0

    .line 98
    invoke-interface {p0, p1}, Lcom/jo0sef/flow/Ui$Pick;->on(I)V

    return-void
.end method

.method static synthetic lambda$sw$6(Ljava/lang/String;Ljava/lang/Runnable;Z)V
    .locals 1

    .line 87
    sget-object v0, Lcom/jo0sef/flow/S;->sp:Landroid/content/SharedPreferences;

    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    invoke-interface {v0, p0, p2}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    invoke-interface {p0}, Landroid/content/SharedPreferences$Editor;->apply()V

    if-eqz p1, :cond_0

    invoke-interface {p1}, Ljava/lang/Runnable;->run()V

    :cond_0
    return-void
.end method


# virtual methods
.method about(Landroid/widget/LinearLayout;)V
    .locals 9

    .line 144
    invoke-virtual {p0, p1}, Lcom/jo0sef/flow/SettingsScreen;->brand(Landroid/widget/LinearLayout;)V

    const/4 v0, 0x0

    invoke-virtual {p0, p1, v0}, Lcom/jo0sef/flow/SettingsScreen;->card(Landroid/widget/LinearLayout;Ljava/lang/String;)Landroid/widget/LinearLayout;

    move-result-object v0

    const v3, 0x7f020012

    const v4, -0xf57b01

    const-string v1, "Version"

    .line 145
    invoke-static {v1}, Lcom/jo0sef/flow/S;->t(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-static {}, Lcom/jo0sef/flow/Updater;->myVersion()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, " ("

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {}, Lcom/jo0sef/flow/Updater;->myCode()J

    move-result-wide v6

    invoke-virtual {v1, v6, v7}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v2, ")"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    move-object v1, p0

    move-object v2, v0

    invoke-virtual/range {v1 .. v6}, Lcom/jo0sef/flow/SettingsScreen;->plain(Landroid/widget/LinearLayout;IILjava/lang/String;Ljava/lang/String;)V

    const v3, 0x7f020006

    const/16 v4, -0x60f6

    const-string v1, "Last update check"

    const-string v2, "\u0622\u062e\u0631 \u0641\u062d\u0635 \u0644\u0644\u062a\u062d\u062f\u064a\u062b"

    .line 146
    invoke-static {v1, v2}, Lcom/jo0sef/flow/S;->l(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    invoke-static {}, Lcom/jo0sef/flow/Updater;->lastResult()Ljava/lang/String;

    move-result-object v6

    move-object v1, p0

    move-object v2, v0

    invoke-virtual/range {v1 .. v6}, Lcom/jo0sef/flow/SettingsScreen;->plain(Landroid/widget/LinearLayout;IILjava/lang/String;Ljava/lang/String;)V

    const v3, 0x7f020009

    const v4, -0xcf2ea8

    const-string v1, "Update automatically from GitHub"

    const-string v2, "\u062d\u062f\u0651\u062b \u062a\u0644\u0642\u0627\u0626\u064a \u0645\u0646 GitHub"

    .line 147
    invoke-static {v1, v2}, Lcom/jo0sef/flow/S;->l(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    const-string v6, "autoupdate"

    const/4 v7, 0x1

    const/4 v8, 0x0

    move-object v1, p0

    move-object v2, v0

    invoke-virtual/range {v1 .. v8}, Lcom/jo0sef/flow/SettingsScreen;->sw(Landroid/widget/LinearLayout;IILjava/lang/String;Ljava/lang/String;ZLjava/lang/Runnable;)V

    const v4, -0xf57b01

    const-string v1, "Check for app update"

    const-string v2, "\u062f\u0648\u0651\u0631 \u0639\u0644\u0649 \u062a\u062d\u062f\u064a\u062b \u0644\u0644\u062a\u0637\u0628\u064a\u0642"

    .line 148
    invoke-static {v1, v2}, Lcom/jo0sef/flow/S;->l(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    new-instance v6, Lcom/jo0sef/flow/SettingsScreen$$ExternalSyntheticLambda1;

    invoke-direct {v6, p0}, Lcom/jo0sef/flow/SettingsScreen$$ExternalSyntheticLambda1;-><init>(Lcom/jo0sef/flow/SettingsScreen;)V

    move-object v1, p0

    move-object v2, v0

    invoke-virtual/range {v1 .. v6}, Lcom/jo0sef/flow/SettingsScreen;->action(Landroid/widget/LinearLayout;IILjava/lang/String;Ljava/lang/Runnable;)V

    const v3, 0x7f020024

    const v4, -0xcf2ea8

    const-string v1, "Extractor engine"

    const-string v2, "\u0645\u062d\u0631\u0643 \u0627\u0644\u0627\u0633\u062a\u062e\u0631\u0627\u062c"

    .line 149
    invoke-static {v1, v2}, Lcom/jo0sef/flow/S;->l(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "v"

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    sget v2, Lcom/jo0sef/flow/Engine;->version:I

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    move-object v1, p0

    move-object v2, v0

    invoke-virtual/range {v1 .. v6}, Lcom/jo0sef/flow/SettingsScreen;->plain(Landroid/widget/LinearLayout;IILjava/lang/String;Ljava/lang/String;)V

    const v3, 0x7f020008

    const v4, -0x71716d

    const-string v1, "Source code"

    const-string v2, "\u0627\u0644\u0643\u0648\u062f \u0627\u0644\u0645\u0635\u062f\u0631\u064a"

    .line 150
    invoke-static {v1, v2}, Lcom/jo0sef/flow/S;->l(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    const-string v6, "GitHub"

    new-instance v7, Lcom/jo0sef/flow/SettingsScreen$$ExternalSyntheticLambda2;

    invoke-direct {v7, p0}, Lcom/jo0sef/flow/SettingsScreen$$ExternalSyntheticLambda2;-><init>(Lcom/jo0sef/flow/SettingsScreen;)V

    move-object v1, p0

    move-object v2, v0

    invoke-virtual/range {v1 .. v7}, Lcom/jo0sef/flow/SettingsScreen;->nav(Landroid/widget/LinearLayout;IILjava/lang/String;Ljava/lang/String;Ljava/lang/Runnable;)V

    const-string v0, "Flow downloads files and public videos with several fast connections at once, keeps them in My Files, and has a few tools (ringtone, extract audio). It is free, has no ads, and is made for personal use."

    const-string v1, "\u0641\u0644\u0648 \u0628\u064a\u062d\u0645\u0644 \u0627\u0644\u0645\u0644\u0641\u0627\u062a \u0648\u0627\u0644\u0641\u064a\u062f\u064a\u0648\u0647\u0627\u062a \u0627\u0644\u0639\u0627\u0645\u0629 \u0628\u0639\u062f\u0629 \u0627\u062a\u0635\u0627\u0644\u0627\u062a \u0633\u0631\u064a\u0639\u0629 \u0645\u0639 \u0628\u0639\u0636\u060c \u0648\u0628\u064a\u062d\u0641\u0638\u0647\u0627 \u0641\u064a \u0645\u0644\u0641\u0627\u062a\u064a\u060c \u0648\u0641\u064a\u0647 \u0623\u062f\u0648\u0627\u062a (\u0646\u063a\u0645\u0629 \u0631\u0646\u064a\u0646\u060c \u0648\u0627\u0633\u062a\u062e\u0631\u0627\u062c \u0627\u0644\u0635\u0648\u062a). \u0645\u062c\u0627\u0646\u064a\u060c \u0645\u0646 \u063a\u064a\u0631 \u0625\u0639\u0644\u0627\u0646\u0627\u062a\u060c \u0648\u0645\u0639\u0645\u0648\u0644 \u0644\u0644\u0627\u0633\u062a\u062e\u062f\u0627\u0645 \u0627\u0644\u0634\u062e\u0635\u064a."

    .line 151
    invoke-static {v0, v1}, Lcom/jo0sef/flow/S;->l(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, p1, v0}, Lcom/jo0sef/flow/SettingsScreen;->text(Landroid/widget/LinearLayout;Ljava/lang/String;)V

    return-void
.end method

.method action(Landroid/widget/LinearLayout;IILjava/lang/String;Ljava/lang/Runnable;)V
    .locals 6

    const/4 v5, 0x0

    move-object v0, p0

    move-object v1, p1

    move v2, p2

    move v3, p3

    move-object v4, p4

    .line 84
    invoke-virtual/range {v0 .. v5}, Lcom/jo0sef/flow/SettingsScreen;->rowBase(Landroid/widget/LinearLayout;IILjava/lang/String;Ljava/lang/String;)Landroid/widget/LinearLayout;

    move-result-object p1

    new-instance p2, Lcom/jo0sef/flow/SettingsScreen$$ExternalSyntheticLambda59;

    invoke-direct {p2, p5}, Lcom/jo0sef/flow/SettingsScreen$$ExternalSyntheticLambda59;-><init>(Ljava/lang/Runnable;)V

    invoke-virtual {p1, p2}, Landroid/widget/LinearLayout;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    return-void
.end method

.method appearance(Landroid/widget/LinearLayout;)V
    .locals 17

    move-object/from16 v6, p0

    const-string v0, "Background"

    const-string v1, "\u0627\u0644\u062e\u0644\u0641\u064a\u0629"

    .line 180
    invoke-static {v0, v1}, Lcom/jo0sef/flow/S;->l(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    const-string v0, "Aurora"

    const-string v1, "\u0623\u0648\u0631\u0648\u0631\u0627"

    invoke-static {v0, v1}, Lcom/jo0sef/flow/S;->l(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const-string v1, "Light"

    invoke-static {v1}, Lcom/jo0sef/flow/S;->t(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    const-string v3, "Pure black"

    const-string v4, "\u0623\u0633\u0648\u062f \u062e\u0627\u0644\u0635"

    invoke-static {v3, v4}, Lcom/jo0sef/flow/S;->l(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    filled-new-array {v0, v1, v3}, [Ljava/lang/String;

    move-result-object v3

    invoke-static {}, Lcom/jo0sef/flow/S;->mode()I

    move-result v4

    new-instance v5, Lcom/jo0sef/flow/SettingsScreen$$ExternalSyntheticLambda36;

    invoke-direct {v5, v6}, Lcom/jo0sef/flow/SettingsScreen$$ExternalSyntheticLambda36;-><init>(Lcom/jo0sef/flow/SettingsScreen;)V

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    invoke-virtual/range {v0 .. v5}, Lcom/jo0sef/flow/SettingsScreen;->seg(Landroid/widget/LinearLayout;Ljava/lang/String;[Ljava/lang/String;ILcom/jo0sef/flow/Ui$Pick;)V

    const/4 v0, 0x0

    .line 181
    invoke-virtual {v6, v1, v0}, Lcom/jo0sef/flow/SettingsScreen;->card(Landroid/widget/LinearLayout;Ljava/lang/String;)Landroid/widget/LinearLayout;

    move-result-object v0

    const/high16 v1, 0x41800000    # 16.0f

    invoke-static {v1}, Lcom/jo0sef/flow/Ui;->dp(F)I

    move-result v2

    const/high16 v3, 0x41600000    # 14.0f

    invoke-static {v3}, Lcom/jo0sef/flow/Ui;->dp(F)I

    move-result v4

    invoke-static {v1}, Lcom/jo0sef/flow/Ui;->dp(F)I

    move-result v5

    const/high16 v7, 0x41a00000    # 20.0f

    invoke-static {v7}, Lcom/jo0sef/flow/Ui;->dp(F)I

    move-result v7

    invoke-virtual {v0, v2, v4, v5, v7}, Landroid/widget/LinearLayout;->setPaddingRelative(IIII)V

    iget-object v2, v6, Lcom/jo0sef/flow/SettingsScreen;->a:Lcom/jo0sef/flow/MainActivity;

    const-string v4, "Color theme"

    const-string v5, "\u0644\u0648\u0646 \u0627\u0644\u062b\u064a\u0645"

    invoke-static {v4, v5}, Lcom/jo0sef/flow/S;->l(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    const/4 v5, 0x1

    invoke-static {v2, v4, v1, v5}, Lcom/jo0sef/flow/Ui;->tv(Landroid/content/Context;Ljava/lang/String;FZ)Landroid/widget/TextView;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    const/4 v1, 0x0

    move v2, v1

    :goto_0
    const/4 v4, 0x3

    if-ge v2, v4, :cond_3

    .line 183
    new-instance v7, Landroid/widget/LinearLayout;

    iget-object v8, v6, Lcom/jo0sef/flow/SettingsScreen;->a:Lcom/jo0sef/flow/MainActivity;

    invoke-direct {v7, v8}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/16 v8, 0x11

    invoke-virtual {v7, v8}, Landroid/widget/LinearLayout;->setGravity(I)V

    const/high16 v9, 0x40400000    # 3.0f

    invoke-virtual {v7, v9}, Landroid/widget/LinearLayout;->setWeightSum(F)V

    move v10, v1

    :goto_1
    const/4 v11, -0x1

    if-ge v10, v4, :cond_2

    mul-int/lit8 v12, v2, 0x3

    add-int/2addr v12, v10

    .line 185
    new-instance v13, Landroid/widget/FrameLayout;

    iget-object v14, v6, Lcom/jo0sef/flow/SettingsScreen;->a:Lcom/jo0sef/flow/MainActivity;

    invoke-direct {v13, v14}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;)V

    new-instance v14, Landroid/view/View;

    iget-object v15, v6, Lcom/jo0sef/flow/SettingsScreen;->a:Lcom/jo0sef/flow/MainActivity;

    invoke-direct {v14, v15}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    new-instance v15, Landroid/graphics/drawable/GradientDrawable;

    sget-object v4, Landroid/graphics/drawable/GradientDrawable$Orientation;->TL_BR:Landroid/graphics/drawable/GradientDrawable$Orientation;

    sget-object v16, Lcom/jo0sef/flow/S;->PALETTE:[[I

    aget-object v3, v16, v12

    invoke-direct {v15, v4, v3}, Landroid/graphics/drawable/GradientDrawable;-><init>(Landroid/graphics/drawable/GradientDrawable$Orientation;[I)V

    invoke-virtual {v15, v5}, Landroid/graphics/drawable/GradientDrawable;->setShape(I)V

    invoke-static {}, Lcom/jo0sef/flow/S;->accentIdx()I

    move-result v3

    if-ne v12, v3, :cond_0

    invoke-static {v9}, Lcom/jo0sef/flow/Ui;->dp(F)I

    move-result v3

    invoke-virtual {v15, v3, v11}, Landroid/graphics/drawable/GradientDrawable;->setStroke(II)V

    :cond_0
    invoke-virtual {v14, v15}, Landroid/view/View;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 186
    new-instance v3, Landroid/widget/FrameLayout$LayoutParams;

    const/high16 v4, 0x42800000    # 64.0f

    invoke-static {v4}, Lcom/jo0sef/flow/Ui;->dp(F)I

    move-result v15

    invoke-static {v4}, Lcom/jo0sef/flow/Ui;->dp(F)I

    move-result v5

    invoke-direct {v3, v15, v5, v8}, Landroid/widget/FrameLayout$LayoutParams;-><init>(III)V

    invoke-virtual {v13, v14, v3}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    invoke-static {}, Lcom/jo0sef/flow/S;->accentIdx()I

    move-result v3

    if-ne v12, v3, :cond_1

    iget-object v3, v6, Lcom/jo0sef/flow/SettingsScreen;->a:Lcom/jo0sef/flow/MainActivity;

    const v5, 0x7f020003

    const/high16 v14, 0x41c00000    # 24.0f

    invoke-static {v3, v5, v14, v11}, Lcom/jo0sef/flow/Ui;->icon(Landroid/content/Context;IFI)Landroid/widget/ImageView;

    move-result-object v3

    new-instance v5, Landroid/widget/FrameLayout$LayoutParams;

    invoke-static {v14}, Lcom/jo0sef/flow/Ui;->dp(F)I

    move-result v11

    invoke-static {v14}, Lcom/jo0sef/flow/Ui;->dp(F)I

    move-result v14

    invoke-direct {v5, v11, v14, v8}, Landroid/widget/FrameLayout$LayoutParams;-><init>(III)V

    invoke-virtual {v13, v3, v5}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 187
    :cond_1
    new-instance v3, Lcom/jo0sef/flow/SettingsScreen$$ExternalSyntheticLambda37;

    invoke-direct {v3, v6, v12}, Lcom/jo0sef/flow/SettingsScreen$$ExternalSyntheticLambda37;-><init>(Lcom/jo0sef/flow/SettingsScreen;I)V

    invoke-virtual {v13, v3}, Landroid/widget/FrameLayout;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    new-instance v3, Landroid/widget/LinearLayout$LayoutParams;

    invoke-static {v4}, Lcom/jo0sef/flow/Ui;->dp(F)I

    move-result v4

    const/high16 v5, 0x3f800000    # 1.0f

    invoke-direct {v3, v1, v4, v5}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v7, v13, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    add-int/lit8 v10, v10, 0x1

    const/high16 v3, 0x41600000    # 14.0f

    const/4 v4, 0x3

    const/4 v5, 0x1

    goto/16 :goto_1

    :cond_2
    const/4 v3, -0x2

    .line 189
    invoke-static {v11, v3}, Lcom/jo0sef/flow/Ui;->lp(II)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v3

    const/4 v4, 0x0

    const/high16 v5, 0x41600000    # 14.0f

    invoke-static {v3, v4, v5, v4, v4}, Lcom/jo0sef/flow/Ui;->margins(Landroid/widget/LinearLayout$LayoutParams;FFFF)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v3

    invoke-virtual {v0, v7, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    add-int/lit8 v2, v2, 0x1

    move v3, v5

    const/4 v5, 0x1

    goto/16 :goto_0

    :cond_3
    return-void
.end method

.method back()Z
    .locals 2

    .line 31
    iget-object v0, p0, Lcom/jo0sef/flow/SettingsScreen;->stack:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v0

    const/4 v1, 0x1

    if-le v0, v1, :cond_0

    invoke-virtual {p0}, Lcom/jo0sef/flow/SettingsScreen;->pop()V

    return v1

    :cond_0
    const/4 v0, 0x0

    return v0
.end method

.method brand(Landroid/widget/LinearLayout;)V
    .locals 11

    .line 131
    new-instance v0, Landroid/widget/LinearLayout;

    iget-object v1, p0, Lcom/jo0sef/flow/SettingsScreen;->a:Lcom/jo0sef/flow/MainActivity;

    invoke-direct {v0, v1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/16 v1, 0x10

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setGravity(I)V

    const/high16 v2, 0x40800000    # 4.0f

    invoke-static {v2}, Lcom/jo0sef/flow/Ui;->dp(F)I

    move-result v3

    const/high16 v4, 0x41000000    # 8.0f

    invoke-static {v4}, Lcom/jo0sef/flow/Ui;->dp(F)I

    move-result v5

    invoke-static {v2}, Lcom/jo0sef/flow/Ui;->dp(F)I

    move-result v6

    const/4 v7, 0x0

    invoke-virtual {v0, v3, v5, v7, v6}, Landroid/widget/LinearLayout;->setPaddingRelative(IIII)V

    .line 132
    new-instance v3, Landroid/widget/ImageView;

    iget-object v5, p0, Lcom/jo0sef/flow/SettingsScreen;->a:Lcom/jo0sef/flow/MainActivity;

    invoke-direct {v3, v5}, Landroid/widget/ImageView;-><init>(Landroid/content/Context;)V

    const/high16 v5, 0x7f030000

    invoke-virtual {v3, v5}, Landroid/widget/ImageView;->setImageResource(I)V

    const/4 v5, 0x1

    invoke-virtual {v3, v5}, Landroid/widget/ImageView;->setClipToOutline(Z)V

    .line 133
    new-instance v6, Lcom/jo0sef/flow/SettingsScreen$1;

    invoke-direct {v6, p0}, Lcom/jo0sef/flow/SettingsScreen$1;-><init>(Lcom/jo0sef/flow/SettingsScreen;)V

    invoke-virtual {v3, v6}, Landroid/widget/ImageView;->setOutlineProvider(Landroid/view/ViewOutlineProvider;)V

    const/high16 v6, 0x42900000    # 72.0f

    .line 134
    invoke-static {v6}, Lcom/jo0sef/flow/Ui;->dp(F)I

    move-result v8

    invoke-static {v6}, Lcom/jo0sef/flow/Ui;->dp(F)I

    move-result v6

    invoke-static {v8, v6}, Lcom/jo0sef/flow/Ui;->lp(II)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v6

    const/high16 v8, 0x41600000    # 14.0f

    invoke-static {v8}, Lcom/jo0sef/flow/Ui;->dp(F)I

    move-result v8

    invoke-virtual {v6, v8}, Landroid/widget/LinearLayout$LayoutParams;->setMarginEnd(I)V

    invoke-virtual {v0, v3, v6}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 135
    new-instance v3, Landroid/widget/LinearLayout;

    iget-object v6, p0, Lcom/jo0sef/flow/SettingsScreen;->a:Lcom/jo0sef/flow/MainActivity;

    invoke-direct {v3, v6}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    invoke-virtual {v3, v5}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 136
    new-instance v6, Landroid/widget/LinearLayout;

    iget-object v8, p0, Lcom/jo0sef/flow/SettingsScreen;->a:Lcom/jo0sef/flow/MainActivity;

    invoke-direct {v6, v8}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    invoke-virtual {v6, v1}, Landroid/widget/LinearLayout;->setGravity(I)V

    iget-object v1, p0, Lcom/jo0sef/flow/SettingsScreen;->a:Lcom/jo0sef/flow/MainActivity;

    const-string v8, "Flow"

    const/high16 v9, 0x41d00000    # 26.0f

    invoke-static {v1, v8, v9, v5}, Lcom/jo0sef/flow/Ui;->tv(Landroid/content/Context;Ljava/lang/String;FZ)Landroid/widget/TextView;

    move-result-object v1

    invoke-virtual {v6, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 137
    iget-object v1, p0, Lcom/jo0sef/flow/SettingsScreen;->a:Lcom/jo0sef/flow/MainActivity;

    new-instance v8, Ljava/lang/StringBuilder;

    const-string v9, "v"

    invoke-direct {v8, v9}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-static {}, Lcom/jo0sef/flow/Updater;->myVersion()Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    const/high16 v9, 0x41400000    # 12.0f

    const/4 v10, -0x1

    invoke-static {v1, v8, v9, v5, v10}, Lcom/jo0sef/flow/Ui;->tv(Landroid/content/Context;Ljava/lang/String;FZI)Landroid/widget/TextView;

    move-result-object v1

    const/16 v5, 0x11

    invoke-virtual {v1, v5}, Landroid/widget/TextView;->setGravity(I)V

    invoke-static {}, Lcom/jo0sef/flow/S;->accent()I

    move-result v5

    const/high16 v8, 0x41200000    # 10.0f

    invoke-static {v5, v8}, Lcom/jo0sef/flow/Ui;->rect(IF)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v5

    invoke-virtual {v1, v5}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    const/high16 v5, 0x42380000    # 46.0f

    invoke-static {v5}, Lcom/jo0sef/flow/Ui;->dp(F)I

    move-result v5

    const/high16 v8, 0x41a00000    # 20.0f

    invoke-static {v8}, Lcom/jo0sef/flow/Ui;->dp(F)I

    move-result v8

    invoke-static {v5, v8}, Lcom/jo0sef/flow/Ui;->lp(II)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v5

    invoke-static {v4}, Lcom/jo0sef/flow/Ui;->dp(F)I

    move-result v4

    invoke-virtual {v5, v4}, Landroid/widget/LinearLayout$LayoutParams;->setMarginStart(I)V

    invoke-virtual {v6, v1, v5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 138
    invoke-virtual {v3, v6}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    iget-object v1, p0, Lcom/jo0sef/flow/SettingsScreen;->a:Lcom/jo0sef/flow/MainActivity;

    const-string v4, "Free. For personal use."

    const-string v5, "\u0645\u062c\u0627\u0646\u064a. \u0644\u0644\u0627\u0633\u062a\u062e\u062f\u0627\u0645 \u0627\u0644\u0634\u062e\u0635\u064a."

    invoke-static {v4, v5}, Lcom/jo0sef/flow/S;->l(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    const/high16 v5, 0x41500000    # 13.0f

    invoke-static {}, Lcom/jo0sef/flow/S;->sub()I

    move-result v6

    invoke-static {v1, v4, v5, v7, v6}, Lcom/jo0sef/flow/Ui;->tv(Landroid/content/Context;Ljava/lang/String;FZI)Landroid/widget/TextView;

    move-result-object v1

    invoke-static {v2}, Lcom/jo0sef/flow/Ui;->dp(F)I

    move-result v2

    invoke-virtual {v1, v7, v2, v7, v7}, Landroid/widget/TextView;->setPaddingRelative(IIII)V

    invoke-virtual {v3, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 139
    invoke-virtual {v0, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    invoke-virtual {p1, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    return-void
.end method

.method browser(Landroid/widget/LinearLayout;)V
    .locals 11

    .line 203
    sget-object v0, Lcom/jo0sef/flow/S;->sp:Landroid/content/SharedPreferences;

    const-string v1, "browserhome"

    const-string v2, "https://www.google.com"

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const/4 v1, 0x0

    .line 204
    invoke-virtual {p0, p1, v1}, Lcom/jo0sef/flow/SettingsScreen;->card(Landroid/widget/LinearLayout;Ljava/lang/String;)Landroid/widget/LinearLayout;

    move-result-object v3

    const v4, 0x7f02000f

    const/16 v5, -0x60f6

    const-string v1, "Home page"

    const-string v2, "\u0627\u0644\u0635\u0641\u062d\u0629 \u0627\u0644\u0631\u0626\u064a\u0633\u064a\u0629"

    invoke-static {v1, v2}, Lcom/jo0sef/flow/S;->l(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    const-string v1, "https://"

    const-string v2, ""

    invoke-virtual {v0, v1, v2}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v7

    new-instance v8, Lcom/jo0sef/flow/SettingsScreen$$ExternalSyntheticLambda47;

    invoke-direct {v8, p0, v0}, Lcom/jo0sef/flow/SettingsScreen$$ExternalSyntheticLambda47;-><init>(Lcom/jo0sef/flow/SettingsScreen;Ljava/lang/String;)V

    move-object v2, p0

    invoke-virtual/range {v2 .. v8}, Lcom/jo0sef/flow/SettingsScreen;->nav(Landroid/widget/LinearLayout;IILjava/lang/String;Ljava/lang/String;Ljava/lang/Runnable;)V

    const-string v0, "Search engine"

    const-string v1, "\u0645\u062d\u0631\u0643 \u0627\u0644\u0628\u062d\u062b"

    .line 205
    invoke-static {v0, v1}, Lcom/jo0sef/flow/S;->l(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, p1, v0}, Lcom/jo0sef/flow/SettingsScreen;->card(Landroid/widget/LinearLayout;Ljava/lang/String;)Landroid/widget/LinearLayout;

    move-result-object p1

    sget-object v0, Lcom/jo0sef/flow/S;->sp:Landroid/content/SharedPreferences;

    const-string v1, "engine"

    const/4 v8, 0x0

    invoke-interface {v0, v1, v8}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v0

    const-string v1, "Bing"

    const-string v2, "DuckDuckGo"

    const-string v3, "Google"

    filled-new-array {v3, v1, v2}, [Ljava/lang/String;

    move-result-object v9

    move v10, v8

    :goto_0
    const/4 v1, 0x3

    if-ge v10, v1, :cond_1

    const v3, 0x7f02001f

    const v4, -0xf57b01

    .line 206
    aget-object v5, v9, v10

    if-ne v10, v0, :cond_0

    const/4 v1, 0x1

    move v6, v1

    goto :goto_1

    :cond_0
    move v6, v8

    :goto_1
    new-instance v7, Lcom/jo0sef/flow/SettingsScreen$$ExternalSyntheticLambda48;

    invoke-direct {v7, p0, v10}, Lcom/jo0sef/flow/SettingsScreen$$ExternalSyntheticLambda48;-><init>(Lcom/jo0sef/flow/SettingsScreen;I)V

    move-object v1, p0

    move-object v2, p1

    invoke-virtual/range {v1 .. v7}, Lcom/jo0sef/flow/SettingsScreen;->check(Landroid/widget/LinearLayout;IILjava/lang/String;ZLjava/lang/Runnable;)V

    add-int/lit8 v10, v10, 0x1

    goto :goto_0

    :cond_1
    return-void
.end method

.method build()Landroid/view/View;
    .locals 2

    .line 29
    new-instance v0, Landroid/widget/FrameLayout;

    iget-object v1, p0, Lcom/jo0sef/flow/SettingsScreen;->a:Lcom/jo0sef/flow/MainActivity;

    invoke-direct {v0, v1}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Lcom/jo0sef/flow/SettingsScreen;->host:Landroid/widget/FrameLayout;

    new-instance v0, Lcom/jo0sef/flow/SettingsScreen$$ExternalSyntheticLambda0;

    invoke-direct {v0, p0}, Lcom/jo0sef/flow/SettingsScreen$$ExternalSyntheticLambda0;-><init>(Lcom/jo0sef/flow/SettingsScreen;)V

    const/4 v1, 0x0

    invoke-virtual {p0, v1, v0}, Lcom/jo0sef/flow/SettingsScreen;->push(Ljava/lang/String;Lcom/jo0sef/flow/SettingsScreen$Fill;)V

    iget-object v0, p0, Lcom/jo0sef/flow/SettingsScreen;->host:Landroid/widget/FrameLayout;

    return-object v0
.end method

.method card(Landroid/widget/LinearLayout;Ljava/lang/String;)Landroid/widget/LinearLayout;
    .locals 7

    const/high16 v0, 0x41600000    # 14.0f

    const/4 v1, 0x1

    if-eqz p2, :cond_1

    .line 62
    iget-object v2, p0, Lcom/jo0sef/flow/SettingsScreen;->a:Lcom/jo0sef/flow/MainActivity;

    invoke-static {}, Lcom/jo0sef/flow/S;->isAr()Z

    move-result v3

    if-eqz v3, :cond_0

    sget-object v3, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    goto :goto_0

    :cond_0
    sget-object v3, Ljava/util/Locale;->US:Ljava/util/Locale;

    :goto_0
    invoke-virtual {p2, v3}, Ljava/lang/String;->toUpperCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v3

    const/high16 v4, 0x41400000    # 12.0f

    invoke-static {}, Lcom/jo0sef/flow/S;->sub()I

    move-result v5

    invoke-static {v2, v3, v4, v1, v5}, Lcom/jo0sef/flow/Ui;->tv(Landroid/content/Context;Ljava/lang/String;FZI)Landroid/widget/TextView;

    move-result-object v2

    const/high16 v3, 0x41800000    # 16.0f

    invoke-static {v3}, Lcom/jo0sef/flow/Ui;->dp(F)I

    move-result v3

    invoke-static {v0}, Lcom/jo0sef/flow/Ui;->dp(F)I

    move-result v4

    const/high16 v5, 0x40c00000    # 6.0f

    invoke-static {v5}, Lcom/jo0sef/flow/Ui;->dp(F)I

    move-result v5

    const/4 v6, 0x0

    invoke-virtual {v2, v3, v4, v6, v5}, Landroid/widget/TextView;->setPaddingRelative(IIII)V

    invoke-virtual {p1, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 63
    :cond_1
    new-instance v2, Landroid/widget/LinearLayout;

    iget-object v3, p0, Lcom/jo0sef/flow/SettingsScreen;->a:Lcom/jo0sef/flow/MainActivity;

    invoke-direct {v2, v3}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    invoke-virtual {v2, v1}, Landroid/widget/LinearLayout;->setOrientation(I)V

    const/high16 v1, 0x41a00000    # 20.0f

    invoke-static {v2, v1}, Lcom/jo0sef/flow/Ui;->glass(Landroid/view/View;F)V

    const/4 v1, -0x1

    const/4 v3, -0x2

    invoke-static {v1, v3}, Lcom/jo0sef/flow/Ui;->lp(II)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v1

    const/4 v3, 0x0

    if-nez p2, :cond_2

    goto :goto_1

    :cond_2
    move v0, v3

    :goto_1
    invoke-static {v1, v3, v0, v3, v3}, Lcom/jo0sef/flow/Ui;->margins(Landroid/widget/LinearLayout$LayoutParams;FFFF)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object p2

    invoke-virtual {p1, v2, p2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    return-object v2
.end method

.method check(Landroid/widget/LinearLayout;IILjava/lang/String;ZLjava/lang/Runnable;)V
    .locals 6

    const/4 v5, 0x0

    move-object v0, p0

    move-object v1, p1

    move v2, p2

    move v3, p3

    move-object v4, p4

    .line 90
    invoke-virtual/range {v0 .. v5}, Lcom/jo0sef/flow/SettingsScreen;->rowBase(Landroid/widget/LinearLayout;IILjava/lang/String;Ljava/lang/String;)Landroid/widget/LinearLayout;

    move-result-object p1

    if-eqz p5, :cond_0

    iget-object p2, p0, Lcom/jo0sef/flow/SettingsScreen;->a:Lcom/jo0sef/flow/MainActivity;

    const/high16 p3, 0x41a00000    # 20.0f

    invoke-static {}, Lcom/jo0sef/flow/S;->accent()I

    move-result p4

    const p5, 0x7f020003

    invoke-static {p2, p5, p3, p4}, Lcom/jo0sef/flow/Ui;->icon(Landroid/content/Context;IFI)Landroid/widget/ImageView;

    move-result-object p2

    invoke-virtual {p1, p2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    :cond_0
    new-instance p2, Lcom/jo0sef/flow/SettingsScreen$$ExternalSyntheticLambda44;

    invoke-direct {p2, p6}, Lcom/jo0sef/flow/SettingsScreen$$ExternalSyntheticLambda44;-><init>(Ljava/lang/Runnable;)V

    invoke-virtual {p1, p2}, Landroid/widget/LinearLayout;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    return-void
.end method

.method cloud(Landroid/widget/LinearLayout;)V
    .locals 8

    const-string v0, "Flow does not have its own cloud. Your files are in the app folder, so you can move them to Google Drive, OneDrive or any other storage with Share or Save to device."

    const-string v1, "\u0641\u0644\u0648 \u0645\u0639\u0646\u062f\u0648\u0634 \u0633\u062d\u0627\u0628\u0629 \u062e\u0627\u0635\u0629 \u0628\u064a\u0647. \u0645\u0644\u0641\u0627\u062a\u0643 \u0641\u064a \u0641\u0648\u0644\u062f\u0631 \u0627\u0644\u062a\u0637\u0628\u064a\u0642\u060c \u0641\u062a\u0642\u062f\u0631 \u062a\u0646\u0642\u0644\u0647\u0627 \u0644\u0640 Google Drive \u0623\u0648 OneDrive \u0623\u0648 \u0623\u064a \u062a\u062e\u0632\u064a\u0646 \u062a\u0627\u0646\u064a \u0628\u0627\u0644\u0645\u0634\u0627\u0631\u0643\u0629 \u0623\u0648 \u0627\u062d\u0641\u0638 \u0639\u0644\u0649 \u0627\u0644\u062c\u0647\u0627\u0632."

    .line 209
    invoke-static {v0, v1}, Lcom/jo0sef/flow/S;->l(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, p1, v0}, Lcom/jo0sef/flow/SettingsScreen;->text(Landroid/widget/LinearLayout;Ljava/lang/String;)V

    const/4 v0, 0x0

    .line 210
    invoke-virtual {p0, p1, v0}, Lcom/jo0sef/flow/SettingsScreen;->card(Landroid/widget/LinearLayout;Ljava/lang/String;)Landroid/widget/LinearLayout;

    move-result-object v2

    const v3, 0x7f02000a

    const v4, -0xf57b01

    const-string p1, "Open in Files app"

    const-string v0, "\u0627\u0641\u062a\u062d \u0641\u064a \u062a\u0637\u0628\u064a\u0642 \u0627\u0644\u0645\u0644\u0641\u0627\u062a"

    invoke-static {p1, v0}, Lcom/jo0sef/flow/S;->l(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    const/4 v6, 0x0

    new-instance v7, Lcom/jo0sef/flow/SettingsScreen$$ExternalSyntheticLambda51;

    invoke-direct {v7, p0}, Lcom/jo0sef/flow/SettingsScreen$$ExternalSyntheticLambda51;-><init>(Lcom/jo0sef/flow/SettingsScreen;)V

    move-object v1, p0

    invoke-virtual/range {v1 .. v7}, Lcom/jo0sef/flow/SettingsScreen;->nav(Landroid/widget/LinearLayout;IILjava/lang/String;Ljava/lang/String;Ljava/lang/Runnable;)V

    return-void
.end method

.method danger(Landroid/widget/LinearLayout;Ljava/lang/String;Ljava/lang/Runnable;)V
    .locals 6

    const/4 v2, 0x0

    const/4 v3, 0x0

    const/4 v5, 0x0

    move-object v0, p0

    move-object v1, p1

    move-object v4, p2

    .line 85
    invoke-virtual/range {v0 .. v5}, Lcom/jo0sef/flow/SettingsScreen;->rowBase(Landroid/widget/LinearLayout;IILjava/lang/String;Ljava/lang/String;)Landroid/widget/LinearLayout;

    move-result-object p1

    new-instance p2, Lcom/jo0sef/flow/SettingsScreen$$ExternalSyntheticLambda57;

    invoke-direct {p2, p3}, Lcom/jo0sef/flow/SettingsScreen$$ExternalSyntheticLambda57;-><init>(Ljava/lang/Runnable;)V

    invoke-virtual {p1, p2}, Landroid/widget/LinearLayout;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    return-void
.end method

.method divider(Landroid/widget/LinearLayout;)V
    .locals 3

    .line 66
    new-instance v0, Landroid/view/View;

    iget-object v1, p0, Lcom/jo0sef/flow/SettingsScreen;->a:Lcom/jo0sef/flow/MainActivity;

    invoke-direct {v0, v1}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    invoke-static {}, Lcom/jo0sef/flow/S;->light()Z

    move-result v1

    if-eqz v1, :cond_0

    const/high16 v1, 0x14000000

    goto :goto_0

    :cond_0
    const v1, 0x1fffffff

    :goto_0
    invoke-virtual {v0, v1}, Landroid/view/View;->setBackgroundColor(I)V

    const/high16 v1, 0x3f000000    # 0.5f

    invoke-static {v1}, Lcom/jo0sef/flow/Ui;->dp(F)I

    move-result v1

    const/4 v2, 0x1

    invoke-static {v2, v1}, Ljava/lang/Math;->max(II)I

    move-result v1

    const/4 v2, -0x1

    invoke-static {v2, v1}, Lcom/jo0sef/flow/Ui;->lp(II)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v1

    const/high16 v2, 0x42680000    # 58.0f

    invoke-static {v2}, Lcom/jo0sef/flow/Ui;->dp(F)I

    move-result v2

    invoke-virtual {v1, v2}, Landroid/widget/LinearLayout$LayoutParams;->setMarginStart(I)V

    invoke-virtual {p1, v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    return-void
.end method

.method downloads(Landroid/widget/LinearLayout;)V
    .locals 9

    .line 227
    sget-object v0, Lcom/jo0sef/flow/S;->sp:Landroid/content/SharedPreferences;

    const-string v1, "dlfolder"

    const-string v2, "Downloads"

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const-string v1, "."

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_0

    const-string v0, "Home"

    invoke-static {v0}, Lcom/jo0sef/flow/S;->t(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    :cond_0
    move-object v5, v0

    const/4 v0, 0x0

    .line 228
    invoke-virtual {p0, p1, v0}, Lcom/jo0sef/flow/SettingsScreen;->card(Landroid/widget/LinearLayout;Ljava/lang/String;)Landroid/widget/LinearLayout;

    move-result-object v8

    const v2, 0x7f02000a

    const/16 v3, -0x29f6

    const-string v0, "Download folder"

    const-string v1, "\u0645\u062c\u0644\u062f \u0627\u0644\u062a\u0646\u0632\u064a\u0644"

    invoke-static {v0, v1}, Lcom/jo0sef/flow/S;->l(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    new-instance v6, Lcom/jo0sef/flow/SettingsScreen$$ExternalSyntheticLambda39;

    invoke-direct {v6, p0}, Lcom/jo0sef/flow/SettingsScreen$$ExternalSyntheticLambda39;-><init>(Lcom/jo0sef/flow/SettingsScreen;)V

    move-object v0, p0

    move-object v1, v8

    invoke-virtual/range {v0 .. v6}, Lcom/jo0sef/flow/SettingsScreen;->nav(Landroid/widget/LinearLayout;IILjava/lang/String;Ljava/lang/String;Ljava/lang/Runnable;)V

    const v2, 0x7f020027

    const v3, -0xf57b01

    const-string v0, "Wi-Fi only"

    const-string v1, "\u0648\u0627\u064a \u0641\u0627\u064a \u0628\u0633"

    .line 229
    invoke-static {v0, v1}, Lcom/jo0sef/flow/S;->l(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    const-string v5, "wifionly"

    const/4 v6, 0x0

    const/4 v7, 0x0

    move-object v0, p0

    move-object v1, v8

    invoke-virtual/range {v0 .. v7}, Lcom/jo0sef/flow/SettingsScreen;->sw(Landroid/widget/LinearLayout;IILjava/lang/String;Ljava/lang/String;ZLjava/lang/Runnable;)V

    const v2, 0x7f020006

    const v3, -0xcf2ea8

    const-string v0, "Keep downloading in background"

    const-string v1, "\u0643\u0645\u0651\u0644 \u0627\u0644\u062a\u0646\u0632\u064a\u0644 \u0641\u064a \u0627\u0644\u062e\u0644\u0641\u064a\u0629"

    .line 230
    invoke-static {v0, v1}, Lcom/jo0sef/flow/S;->l(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    const-string v0, "Battery setting"

    const-string v1, "\u0625\u0639\u062f\u0627\u062f \u0627\u0644\u0628\u0637\u0627\u0631\u064a\u0629"

    invoke-static {v0, v1}, Lcom/jo0sef/flow/S;->l(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    new-instance v6, Lcom/jo0sef/flow/SettingsScreen$$ExternalSyntheticLambda40;

    invoke-direct {v6, p0}, Lcom/jo0sef/flow/SettingsScreen$$ExternalSyntheticLambda40;-><init>(Lcom/jo0sef/flow/SettingsScreen;)V

    move-object v0, p0

    move-object v1, v8

    invoke-virtual/range {v0 .. v6}, Lcom/jo0sef/flow/SettingsScreen;->nav(Landroid/widget/LinearLayout;IILjava/lang/String;Ljava/lang/String;Ljava/lang/Runnable;)V

    .line 231
    sget-object v0, Lcom/jo0sef/flow/S;->sp:Landroid/content/SharedPreferences;

    const-string v1, "conns"

    const/4 v2, 0x6

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v0

    const/4 v1, 0x2

    if-gt v0, v1, :cond_1

    const/4 v0, 0x0

    :goto_0
    move v4, v0

    goto :goto_1

    :cond_1
    const/4 v3, 0x4

    if-gt v0, v3, :cond_2

    const/4 v0, 0x1

    goto :goto_0

    :cond_2
    if-gt v0, v2, :cond_3

    move v4, v1

    goto :goto_1

    :cond_3
    const/4 v0, 0x3

    goto :goto_0

    :goto_1
    const-string v0, "Parallel connections"

    const-string v1, "\u0639\u062f\u062f \u0627\u0644\u0627\u062a\u0635\u0627\u0644\u0627\u062a \u0627\u0644\u0645\u062a\u0648\u0627\u0632\u064a\u0629"

    .line 232
    invoke-static {v0, v1}, Lcom/jo0sef/flow/S;->l(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    const-string v0, "6"

    const-string v1, "8"

    const-string v3, "2"

    const-string v5, "4"

    filled-new-array {v3, v5, v0, v1}, [Ljava/lang/String;

    move-result-object v3

    new-instance v5, Lcom/jo0sef/flow/SettingsScreen$$ExternalSyntheticLambda41;

    invoke-direct {v5, p0}, Lcom/jo0sef/flow/SettingsScreen$$ExternalSyntheticLambda41;-><init>(Lcom/jo0sef/flow/SettingsScreen;)V

    move-object v0, p0

    move-object v1, p1

    invoke-virtual/range {v0 .. v5}, Lcom/jo0sef/flow/SettingsScreen;->seg(Landroid/widget/LinearLayout;Ljava/lang/String;[Ljava/lang/String;ILcom/jo0sef/flow/Ui$Pick;)V

    const-string v0, "Extractors (YouTube, Facebook, Instagram, TikTok, X)"

    const-string v1, "\u0623\u062f\u0648\u0627\u062a \u0627\u0644\u0627\u0633\u062a\u062e\u0631\u0627\u062c (\u064a\u0648\u062a\u064a\u0648\u0628\u060c \u0641\u064a\u0633\u0628\u0648\u0643\u060c \u0625\u0646\u0633\u062a\u062c\u0631\u0627\u0645\u060c \u062a\u064a\u0643 \u062a\u0648\u0643\u060c X)"

    .line 233
    invoke-static {v0, v1}, Lcom/jo0sef/flow/S;->l(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, p1, v0}, Lcom/jo0sef/flow/SettingsScreen;->card(Landroid/widget/LinearLayout;Ljava/lang/String;)Landroid/widget/LinearLayout;

    move-result-object v6

    const v2, 0x7f020024

    const v3, -0xcf2ea8

    const-string v0, "Extractors"

    const-string v1, "\u0623\u062f\u0648\u0627\u062a \u0627\u0644\u0627\u0633\u062a\u062e\u0631\u0627\u062c"

    .line 234
    invoke-static {v0, v1}, Lcom/jo0sef/flow/S;->l(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-static {}, Lcom/jo0sef/flow/Engine;->status()Ljava/lang/String;

    move-result-object v5

    move-object v0, p0

    move-object v1, v6

    invoke-virtual/range {v0 .. v5}, Lcom/jo0sef/flow/SettingsScreen;->plain(Landroid/widget/LinearLayout;IILjava/lang/String;Ljava/lang/String;)V

    const v2, 0x7f020009

    const v3, -0xf57b01

    const-string v0, "Update now"

    const-string v1, "\u062d\u062f\u0651\u062b \u062f\u0644\u0648\u0642\u062a\u064a"

    .line 235
    invoke-static {v0, v1}, Lcom/jo0sef/flow/S;->l(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    new-instance v5, Lcom/jo0sef/flow/SettingsScreen$$ExternalSyntheticLambda42;

    invoke-direct {v5, p0}, Lcom/jo0sef/flow/SettingsScreen$$ExternalSyntheticLambda42;-><init>(Lcom/jo0sef/flow/SettingsScreen;)V

    move-object v0, p0

    move-object v1, v6

    invoke-virtual/range {v0 .. v5}, Lcom/jo0sef/flow/SettingsScreen;->action(Landroid/widget/LinearLayout;IILjava/lang/String;Ljava/lang/Runnable;)V

    const v2, 0x7f020006

    const/16 v3, -0x60f6

    const-string v0, "Update automatically"

    const-string v1, "\u062a\u062d\u062f\u064a\u062b \u062a\u0644\u0642\u0627\u0626\u064a"

    .line 236
    invoke-static {v0, v1}, Lcom/jo0sef/flow/S;->l(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    const-string v5, "autoengine"

    const/4 v7, 0x1

    const/4 v8, 0x0

    move-object v0, p0

    move-object v1, v6

    move v6, v7

    move-object v7, v8

    invoke-virtual/range {v0 .. v7}, Lcom/jo0sef/flow/SettingsScreen;->sw(Landroid/widget/LinearLayout;IILjava/lang/String;Ljava/lang/String;ZLjava/lang/Runnable;)V

    const-string v0, "Sites change often. Flow checks for new extractors when it opens and once a day, quietly. A new version is only kept if it passes a self-check, otherwise the old one stays. Only public videos work."

    const-string v1, "\u0627\u0644\u0645\u0648\u0627\u0642\u0639 \u0628\u062a\u062a\u063a\u064a\u0631 \u0643\u062a\u064a\u0631. \u0641\u0644\u0648 \u0628\u064a\u062f\u0648\u0651\u0631 \u0639\u0644\u0649 \u0623\u062f\u0648\u0627\u062a \u0627\u0633\u062a\u062e\u0631\u0627\u062c \u062c\u062f\u064a\u062f\u0629 \u0644\u0645\u0627 \u062a\u0641\u062a\u062d\u0647 \u0648\u0645\u0631\u0629 \u0643\u0644 \u064a\u0648\u0645\u060c \u0645\u0646 \u063a\u064a\u0631 \u0645\u0627 \u064a\u0632\u0639\u062c\u0643. \u0627\u0644\u0646\u0633\u062e\u0629 \u0627\u0644\u062c\u062f\u064a\u062f\u0629 \u0628\u062a\u062a\u062d\u0641\u0638 \u0628\u0633 \u0644\u0648 \u0639\u062f\u0651\u062a \u0641\u062d\u0635 \u0630\u0627\u062a\u064a\u060c \u0648\u0625\u0644\u0627 \u0627\u0644\u0642\u062f\u064a\u0645\u0629 \u0628\u062a\u0641\u0636\u0644. \u0627\u0644\u0641\u064a\u062f\u064a\u0648\u0647\u0627\u062a \u0627\u0644\u0639\u0627\u0645\u0629 \u0628\u0633 \u0647\u064a \u0627\u0644\u0644\u064a \u0628\u062a\u0634\u062a\u063a\u0644."

    .line 237
    invoke-static {v0, v1}, Lcom/jo0sef/flow/S;->l(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, p1, v0}, Lcom/jo0sef/flow/SettingsScreen;->footer(Landroid/widget/LinearLayout;Ljava/lang/String;)V

    return-void
.end method

.method faq(Landroid/widget/LinearLayout;)V
    .locals 11

    const-string v0, "Which sites work?"

    const-string v1, "\u0625\u064a\u0647 \u0627\u0644\u0645\u0648\u0627\u0642\u0639 \u0627\u0644\u0645\u062f\u0639\u0648\u0645\u0629\u061f"

    .line 155
    invoke-static {v0, v1}, Lcom/jo0sef/flow/S;->l(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const-string v1, "YouTube, Facebook, Instagram, TikTok and X (public videos), plus any direct file link."

    const-string v2, "\u064a\u0648\u062a\u064a\u0648\u0628\u060c \u0641\u064a\u0633\u0628\u0648\u0643\u060c \u0625\u0646\u0633\u062a\u062c\u0631\u0627\u0645\u060c \u062a\u064a\u0643 \u062a\u0648\u0643 \u0648X (\u0627\u0644\u0641\u064a\u062f\u064a\u0648\u0647\u0627\u062a \u0627\u0644\u0639\u0627\u0645\u0629)\u060c \u0648\u0623\u064a \u0631\u0627\u0628\u0637 \u0645\u0644\u0641 \u0645\u0628\u0627\u0634\u0631."

    invoke-static {v1, v2}, Lcom/jo0sef/flow/S;->l(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    filled-new-array {v0, v1}, [Ljava/lang/String;

    move-result-object v2

    const-string v0, "Why is YouTube limited to 1080p?"

    const-string v1, "\u0644\u064a\u0647 \u064a\u0648\u062a\u064a\u0648\u0628 \u0644\u062d\u062f 1080p \u0628\u0633\u061f"

    .line 156
    invoke-static {v0, v1}, Lcom/jo0sef/flow/S;->l(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const-string v1, "Higher qualities use VP9/AV1, which Flow cannot merge into one MP4. Flow offers the H.264 qualities."

    const-string v3, "\u0627\u0644\u062c\u0648\u062f\u0627\u062a \u0627\u0644\u0623\u0639\u0644\u0649 \u0628\u062a\u0633\u062a\u062e\u062f\u0645 VP9/AV1 \u0648\u0627\u0644\u0644\u064a \u0641\u0644\u0648 \u0645\u0628\u064a\u062f\u0645\u062c\u0647\u0627\u0634 \u0641\u064a MP4 \u0648\u0627\u062d\u062f. \u0641\u0644\u0648 \u0628\u064a\u0639\u0631\u0636 \u062c\u0648\u062f\u0627\u062a H.264."

    invoke-static {v1, v3}, Lcom/jo0sef/flow/S;->l(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    filled-new-array {v0, v1}, [Ljava/lang/String;

    move-result-object v3

    const-string v0, "A link stopped working"

    const-string v1, "\u0631\u0627\u0628\u0637 \u0648\u0642\u0641 \u064a\u0634\u062a\u063a\u0644"

    .line 157
    invoke-static {v0, v1}, Lcom/jo0sef/flow/S;->l(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const-string v1, "Open Settings > Downloads > Update now. Sites change often."

    const-string v4, "\u0627\u0641\u062a\u062d \u0627\u0644\u0625\u0639\u062f\u0627\u062f\u0627\u062a > \u0627\u0644\u062a\u0646\u0632\u064a\u0644\u0627\u062a > \u062d\u062f\u0651\u062b \u062f\u0644\u0648\u0642\u062a\u064a. \u0627\u0644\u0645\u0648\u0627\u0642\u0639 \u0628\u062a\u062a\u063a\u064a\u0631 \u0643\u062a\u064a\u0631."

    invoke-static {v1, v4}, Lcom/jo0sef/flow/S;->l(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    filled-new-array {v0, v1}, [Ljava/lang/String;

    move-result-object v4

    const-string v0, "Where are my files?"

    const-string v1, "\u0641\u064a\u0646 \u0645\u0644\u0641\u0627\u062a\u064a\u061f"

    .line 158
    invoke-static {v0, v1}, Lcom/jo0sef/flow/S;->l(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const-string v1, "In My Files. Use Share or Save to device to move them out of the app."

    const-string v5, "\u0641\u064a \u0645\u0644\u0641\u0627\u062a\u064a. \u0627\u0633\u062a\u062e\u062f\u0645 \u0645\u0634\u0627\u0631\u0643\u0629 \u0623\u0648 \u0627\u062d\u0641\u0638 \u0639\u0644\u0649 \u0627\u0644\u062c\u0647\u0627\u0632 \u0639\u0634\u0627\u0646 \u062a\u0646\u0642\u0644\u0647\u0645 \u0628\u0631\u0627 \u0627\u0644\u062a\u0637\u0628\u064a\u0642."

    invoke-static {v1, v5}, Lcom/jo0sef/flow/S;->l(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    filled-new-array {v0, v1}, [Ljava/lang/String;

    move-result-object v5

    const-string v0, "Can downloads continue in the background?"

    const-string v1, "\u0627\u0644\u062a\u0646\u0632\u064a\u0644 \u0628\u064a\u0643\u0645\u0644 \u0641\u064a \u0627\u0644\u062e\u0644\u0641\u064a\u0629\u061f"

    .line 159
    invoke-static {v0, v1}, Lcom/jo0sef/flow/S;->l(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const-string v1, "Yes. On Android, Flow keeps downloading with a notification after you leave the app. On iPhone, iOS only allows about 30 seconds."

    const-string v6, "\u0623\u064a\u0648\u0647. \u0639\u0644\u0649 \u0623\u0646\u062f\u0631\u0648\u064a\u062f \u0641\u0644\u0648 \u0628\u064a\u0643\u0645\u0644 \u062a\u0646\u0632\u064a\u0644 \u0645\u0639 \u0625\u0634\u0639\u0627\u0631 \u0628\u0639\u062f \u0645\u0627 \u062a\u062e\u0631\u062c \u0645\u0646 \u0627\u0644\u062a\u0637\u0628\u064a\u0642. \u0639\u0644\u0649 \u0627\u0644\u0622\u064a\u0641\u0648\u0646 iOS \u0628\u064a\u0633\u0645\u062d \u0628\u062d\u0648\u0627\u0644\u064a 30 \u062b\u0627\u0646\u064a\u0629 \u0628\u0633."

    invoke-static {v1, v6}, Lcom/jo0sef/flow/S;->l(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    filled-new-array {v0, v1}, [Ljava/lang/String;

    move-result-object v6

    const-string v0, "How do I use a ringtone?"

    const-string v1, "\u0623\u0633\u062a\u062e\u062f\u0645 \u0627\u0644\u0646\u063a\u0645\u0629 \u0625\u0632\u0627\u064a\u061f"

    .line 160
    invoke-static {v0, v1}, Lcom/jo0sef/flow/S;->l(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const-string v1, "Make it in Files > Tools > Ringtone, then share the file and set it from your phone settings."

    const-string v7, "\u0627\u0639\u0645\u0644\u0647\u0627 \u0645\u0646 \u0645\u0644\u0641\u0627\u062a\u064a > \u0623\u062f\u0648\u0627\u062a > \u0646\u063a\u0645\u0629 \u0631\u0646\u064a\u0646\u060c \u0648\u0628\u0639\u062f\u064a\u0646 \u0634\u0627\u0631\u0643\u0647\u0627 \u0648\u0638\u0628\u0637\u0647\u0627 \u0645\u0646 \u0625\u0639\u062f\u0627\u062f\u0627\u062a \u0627\u0644\u0645\u0648\u0628\u0627\u064a\u0644."

    invoke-static {v1, v7}, Lcom/jo0sef/flow/S;->l(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    filled-new-array {v0, v1}, [Ljava/lang/String;

    move-result-object v7

    filled-new-array/range {v2 .. v7}, [[Ljava/lang/String;

    move-result-object v0

    const/4 v1, 0x0

    move v2, v1

    :goto_0
    const/4 v3, 0x6

    if-ge v2, v3, :cond_0

    .line 161
    aget-object v3, v0, v2

    const/4 v4, 0x0

    invoke-virtual {p0, p1, v4}, Lcom/jo0sef/flow/SettingsScreen;->card(Landroid/widget/LinearLayout;Ljava/lang/String;)Landroid/widget/LinearLayout;

    move-result-object v4

    const/high16 v5, 0x41800000    # 16.0f

    invoke-static {v5}, Lcom/jo0sef/flow/Ui;->dp(F)I

    move-result v6

    const/high16 v7, 0x41600000    # 14.0f

    invoke-static {v7}, Lcom/jo0sef/flow/Ui;->dp(F)I

    move-result v8

    invoke-static {v5}, Lcom/jo0sef/flow/Ui;->dp(F)I

    move-result v9

    invoke-static {v7}, Lcom/jo0sef/flow/Ui;->dp(F)I

    move-result v10

    invoke-virtual {v4, v6, v8, v9, v10}, Landroid/widget/LinearLayout;->setPaddingRelative(IIII)V

    iget-object v6, p0, Lcom/jo0sef/flow/SettingsScreen;->a:Lcom/jo0sef/flow/MainActivity;

    aget-object v8, v3, v1

    const/4 v9, 0x1

    invoke-static {v6, v8, v5, v9}, Lcom/jo0sef/flow/Ui;->tv(Landroid/content/Context;Ljava/lang/String;FZ)Landroid/widget/TextView;

    move-result-object v5

    invoke-virtual {v4, v5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    iget-object v5, p0, Lcom/jo0sef/flow/SettingsScreen;->a:Lcom/jo0sef/flow/MainActivity;

    aget-object v3, v3, v9

    invoke-static {}, Lcom/jo0sef/flow/S;->sub()I

    move-result v6

    invoke-static {v5, v3, v7, v1, v6}, Lcom/jo0sef/flow/Ui;->tv(Landroid/content/Context;Ljava/lang/String;FZI)Landroid/widget/TextView;

    move-result-object v3

    const/high16 v5, 0x40c00000    # 6.0f

    invoke-static {v5}, Lcom/jo0sef/flow/Ui;->dp(F)I

    move-result v5

    invoke-virtual {v3, v1, v5, v1, v1}, Landroid/widget/TextView;->setPaddingRelative(IIII)V

    invoke-virtual {v4, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_0
    return-void
.end method

.method fileSettings(Landroid/widget/LinearLayout;)V
    .locals 18

    move-object/from16 v8, p0

    move-object/from16 v9, p1

    .line 241
    sget-object v0, Lcom/jo0sef/flow/S;->sp:Landroid/content/SharedPreferences;

    const-string v1, "sortby"

    const/4 v7, 0x0

    invoke-interface {v0, v1, v7}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v10

    const-string v0, "Sort files by"

    const-string v1, "\u062a\u0631\u062a\u064a\u0628 \u0627\u0644\u0645\u0644\u0641\u0627\u062a \u062d\u0633\u0628"

    invoke-static {v0, v1}, Lcom/jo0sef/flow/S;->l(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v8, v9, v0}, Lcom/jo0sef/flow/SettingsScreen;->card(Landroid/widget/LinearLayout;Ljava/lang/String;)Landroid/widget/LinearLayout;

    move-result-object v11

    const-string v0, "Name, A to Z"

    const-string v1, "\u0627\u0644\u0627\u0633\u0645\u060c \u0645\u0646 \u0623 \u0625\u0644\u0649 \u064a"

    .line 242
    invoke-static {v0, v1}, Lcom/jo0sef/flow/S;->l(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v12

    const-string v0, "Name, Z to A"

    const-string v1, "\u0627\u0644\u0627\u0633\u0645\u060c \u0645\u0646 \u064a \u0625\u0644\u0649 \u0623"

    invoke-static {v0, v1}, Lcom/jo0sef/flow/S;->l(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v13

    const-string v0, "Date added, newest first"

    const-string v1, "\u062a\u0627\u0631\u064a\u062e \u0627\u0644\u0625\u0636\u0627\u0641\u0629\u060c \u0627\u0644\u0623\u062d\u062f\u062b \u0627\u0644\u0623\u0648\u0644"

    invoke-static {v0, v1}, Lcom/jo0sef/flow/S;->l(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v14

    const-string v0, "Date added, oldest first"

    const-string v1, "\u062a\u0627\u0631\u064a\u062e \u0627\u0644\u0625\u0636\u0627\u0641\u0629\u060c \u0627\u0644\u0623\u0642\u062f\u0645 \u0627\u0644\u0623\u0648\u0644"

    invoke-static {v0, v1}, Lcom/jo0sef/flow/S;->l(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v15

    const-string v0, "Size, largest first"

    const-string v1, "\u0627\u0644\u062d\u062c\u0645\u060c \u0627\u0644\u0623\u0643\u0628\u0631 \u0627\u0644\u0623\u0648\u0644"

    invoke-static {v0, v1}, Lcom/jo0sef/flow/S;->l(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v16

    const-string v0, "Size, smallest first"

    const-string v1, "\u0627\u0644\u062d\u062c\u0645\u060c \u0627\u0644\u0623\u0635\u063a\u0631 \u0627\u0644\u0623\u0648\u0644"

    invoke-static {v0, v1}, Lcom/jo0sef/flow/S;->l(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v17

    filled-new-array/range {v12 .. v17}, [Ljava/lang/String;

    move-result-object v12

    const/4 v13, 0x6

    new-array v14, v13, [I

    fill-array-data v14, :array_0

    new-array v15, v13, [I

    fill-array-data v15, :array_1

    move v6, v7

    :goto_0
    if-ge v6, v13, :cond_1

    .line 243
    aget v0, v14, v6

    aget v2, v15, v6

    invoke-static {}, Lcom/jo0sef/flow/S;->accent()I

    move-result v3

    aget-object v4, v12, v6

    if-ne v0, v10, :cond_0

    const/4 v1, 0x1

    move v5, v1

    goto :goto_1

    :cond_0
    move v5, v7

    :goto_1
    new-instance v1, Lcom/jo0sef/flow/SettingsScreen$$ExternalSyntheticLambda49;

    invoke-direct {v1, v8, v0}, Lcom/jo0sef/flow/SettingsScreen$$ExternalSyntheticLambda49;-><init>(Lcom/jo0sef/flow/SettingsScreen;I)V

    move-object/from16 v0, p0

    move-object/from16 v16, v1

    move-object v1, v11

    move/from16 v17, v6

    move-object/from16 v6, v16

    invoke-virtual/range {v0 .. v6}, Lcom/jo0sef/flow/SettingsScreen;->check(Landroid/widget/LinearLayout;IILjava/lang/String;ZLjava/lang/Runnable;)V

    add-int/lit8 v6, v17, 0x1

    goto :goto_0

    :cond_1
    const/4 v10, 0x0

    .line 244
    invoke-virtual {v8, v9, v10}, Lcom/jo0sef/flow/SettingsScreen;->card(Landroid/widget/LinearLayout;Ljava/lang/String;)Landroid/widget/LinearLayout;

    move-result-object v1

    const v2, 0x7f02000a

    const/16 v3, -0x29f6

    const-string v0, "Folders first"

    const-string v4, "\u0627\u0644\u0645\u062c\u0644\u062f\u0627\u062a \u0627\u0644\u0623\u0648\u0644"

    invoke-static {v0, v4}, Lcom/jo0sef/flow/S;->l(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    const-string v5, "foldersfirst"

    const/4 v6, 0x1

    const/4 v7, 0x0

    move-object/from16 v0, p0

    invoke-virtual/range {v0 .. v7}, Lcom/jo0sef/flow/SettingsScreen;->sw(Landroid/widget/LinearLayout;IILjava/lang/String;Ljava/lang/String;ZLjava/lang/Runnable;)V

    .line 245
    invoke-virtual {v8, v9, v10}, Lcom/jo0sef/flow/SettingsScreen;->card(Landroid/widget/LinearLayout;Ljava/lang/String;)Landroid/widget/LinearLayout;

    move-result-object v7

    const v2, 0x7f020025

    const v3, -0xbac6

    const-string v0, "Trash"

    invoke-static {v0}, Lcom/jo0sef/flow/S;->t(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    const/4 v5, 0x0

    new-instance v6, Lcom/jo0sef/flow/SettingsScreen$$ExternalSyntheticLambda50;

    invoke-direct {v6, v8}, Lcom/jo0sef/flow/SettingsScreen$$ExternalSyntheticLambda50;-><init>(Lcom/jo0sef/flow/SettingsScreen;)V

    move-object/from16 v0, p0

    move-object v1, v7

    invoke-virtual/range {v0 .. v6}, Lcom/jo0sef/flow/SettingsScreen;->nav(Landroid/widget/LinearLayout;IILjava/lang/String;Ljava/lang/String;Ljava/lang/Runnable;)V

    const v2, 0x7f020006

    const/16 v3, -0x60f6

    const-string v0, "Empty Trash after 30 days"

    invoke-static {v0}, Lcom/jo0sef/flow/S;->t(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    const-string v5, "trash30"

    const/4 v6, 0x0

    move-object/from16 v0, p0

    move-object v7, v10

    invoke-virtual/range {v0 .. v7}, Lcom/jo0sef/flow/SettingsScreen;->sw(Landroid/widget/LinearLayout;IILjava/lang/String;Ljava/lang/String;ZLjava/lang/Runnable;)V

    const-string v0, "Deleted files go to Trash first."

    const-string v1, "\u0627\u0644\u0645\u0644\u0641\u0627\u062a \u0627\u0644\u0645\u062d\u0630\u0648\u0641\u0629 \u0628\u062a\u0631\u0648\u062d \u0627\u0644\u0633\u0644\u0629 \u0627\u0644\u0623\u0648\u0644."

    .line 246
    invoke-static {v0, v1}, Lcom/jo0sef/flow/S;->l(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v8, v9, v0}, Lcom/jo0sef/flow/SettingsScreen;->footer(Landroid/widget/LinearLayout;Ljava/lang/String;)V

    return-void

    :array_0
    .array-data 4
        0x0
        0x4
        0x1
        0x3
        0x2
        0x5
    .end array-data

    :array_1
    .array-data 4
        0x7f020021
        0x7f020021
        0x7f020006
        0x7f020006
        0x7f020023
        0x7f020023
    .end array-data
.end method

.method folderPage(Landroid/widget/LinearLayout;)V
    .locals 11

    .line 219
    sget-object v0, Lcom/jo0sef/flow/S;->sp:Landroid/content/SharedPreferences;

    const-string v1, "dlfolder"

    const-string v2, "Downloads"

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    const-string v3, "."

    invoke-interface {v1, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 220
    invoke-static {}, Lcom/jo0sef/flow/S;->docs()Ljava/io/File;

    move-result-object v4

    invoke-virtual {v4}, Ljava/io/File;->listFiles()[Ljava/io/File;

    move-result-object v4

    if-eqz v4, :cond_0

    invoke-static {v4}, Ljava/util/Arrays;->sort([Ljava/lang/Object;)V

    :cond_0
    if-eqz v4, :cond_2

    array-length v5, v4

    const/4 v6, 0x0

    :goto_0
    if-ge v6, v5, :cond_2

    aget-object v7, v4, v6

    invoke-virtual {v7}, Ljava/io/File;->isDirectory()Z

    move-result v8

    if-eqz v8, :cond_1

    invoke-virtual {v7}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v8, v3}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v8

    if-nez v8, :cond_1

    invoke-virtual {v7}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v7

    invoke-interface {v1, v7}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :cond_1
    add-int/lit8 v6, v6, 0x1

    goto :goto_0

    .line 221
    :cond_2
    invoke-interface {v1, v2}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_3

    const/4 v4, 0x1

    invoke-interface {v1, v4, v2}, Ljava/util/List;->add(ILjava/lang/Object;)V

    :cond_3
    const/4 v2, 0x0

    .line 222
    invoke-virtual {p0, p1, v2}, Lcom/jo0sef/flow/SettingsScreen;->card(Landroid/widget/LinearLayout;Ljava/lang/String;)Landroid/widget/LinearLayout;

    move-result-object v2

    .line 223
    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_1
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_5

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/String;

    const v6, 0x7f02000a

    const/16 v7, -0x29f6

    invoke-virtual {v3, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_4

    const-string v5, "Home"

    invoke-static {v5}, Lcom/jo0sef/flow/S;->t(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    move-object v8, v5

    goto :goto_2

    :cond_4
    move-object v8, v4

    :goto_2
    invoke-virtual {v4, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v9

    new-instance v10, Lcom/jo0sef/flow/SettingsScreen$$ExternalSyntheticLambda5;

    invoke-direct {v10, p0, v4}, Lcom/jo0sef/flow/SettingsScreen$$ExternalSyntheticLambda5;-><init>(Lcom/jo0sef/flow/SettingsScreen;Ljava/lang/String;)V

    move-object v4, p0

    move-object v5, v2

    invoke-virtual/range {v4 .. v10}, Lcom/jo0sef/flow/SettingsScreen;->check(Landroid/widget/LinearLayout;IILjava/lang/String;ZLjava/lang/Runnable;)V

    goto :goto_1

    :cond_5
    const-string v0, "New downloads are saved here. Make more folders from My Files."

    const-string v1, "\u0627\u0644\u062a\u0646\u0632\u064a\u0644\u0627\u062a \u0627\u0644\u062c\u062f\u064a\u062f\u0629 \u0628\u062a\u062a\u062d\u0641\u0638 \u0647\u0646\u0627. \u0627\u0639\u0645\u0644 \u0645\u062c\u0644\u062f\u0627\u062a \u0623\u0643\u062a\u0631 \u0645\u0646 \u0645\u0644\u0641\u0627\u062a\u064a."

    .line 224
    invoke-static {v0, v1}, Lcom/jo0sef/flow/S;->l(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, p1, v0}, Lcom/jo0sef/flow/SettingsScreen;->footer(Landroid/widget/LinearLayout;Ljava/lang/String;)V

    return-void
.end method

.method footer(Landroid/widget/LinearLayout;Ljava/lang/String;)V
    .locals 4

    .line 65
    iget-object v0, p0, Lcom/jo0sef/flow/SettingsScreen;->a:Lcom/jo0sef/flow/MainActivity;

    invoke-static {}, Lcom/jo0sef/flow/S;->sub()I

    move-result v1

    const/high16 v2, 0x41400000    # 12.0f

    const/4 v3, 0x0

    invoke-static {v0, p2, v2, v3, v1}, Lcom/jo0sef/flow/Ui;->tv(Landroid/content/Context;Ljava/lang/String;FZI)Landroid/widget/TextView;

    move-result-object p2

    const/high16 v0, 0x41800000    # 16.0f

    invoke-static {v0}, Lcom/jo0sef/flow/Ui;->dp(F)I

    move-result v1

    const/high16 v2, 0x40c00000    # 6.0f

    invoke-static {v2}, Lcom/jo0sef/flow/Ui;->dp(F)I

    move-result v2

    invoke-static {v0}, Lcom/jo0sef/flow/Ui;->dp(F)I

    move-result v0

    invoke-virtual {p2, v1, v2, v0, v3}, Landroid/widget/TextView;->setPaddingRelative(IIII)V

    invoke-virtual {p1, p2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    return-void
.end method

.method home(Landroid/widget/LinearLayout;)V
    .locals 13

    const/4 v0, 0x0

    .line 198
    invoke-virtual {p0, p1, v0}, Lcom/jo0sef/flow/SettingsScreen;->card(Landroid/widget/LinearLayout;Ljava/lang/String;)Landroid/widget/LinearLayout;

    move-result-object v0

    sget-object v1, Lcom/jo0sef/flow/S;->sp:Landroid/content/SharedPreferences;

    const-string v2, "hometab"

    const/4 v8, 0x0

    invoke-interface {v1, v2, v8}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v9

    const-string v1, "Add"

    invoke-static {v1}, Lcom/jo0sef/flow/S;->t(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    const-string v2, "Downloads"

    invoke-static {v2}, Lcom/jo0sef/flow/S;->t(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    const-string v3, "Files"

    invoke-static {v3}, Lcom/jo0sef/flow/S;->t(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    filled-new-array {v1, v2, v3}, [Ljava/lang/String;

    move-result-object v10

    const v1, 0x7f020009

    const v2, 0x7f02000a

    const/high16 v3, 0x7f020000

    filled-new-array {v3, v1, v2}, [I

    move-result-object v11

    move v12, v8

    :goto_0
    const/4 v1, 0x3

    if-ge v12, v1, :cond_1

    .line 199
    aget v3, v11, v12

    invoke-static {}, Lcom/jo0sef/flow/S;->accent()I

    move-result v4

    aget-object v5, v10, v12

    if-ne v12, v9, :cond_0

    const/4 v1, 0x1

    move v6, v1

    goto :goto_1

    :cond_0
    move v6, v8

    :goto_1
    new-instance v7, Lcom/jo0sef/flow/SettingsScreen$$ExternalSyntheticLambda54;

    invoke-direct {v7, p0, v12}, Lcom/jo0sef/flow/SettingsScreen$$ExternalSyntheticLambda54;-><init>(Lcom/jo0sef/flow/SettingsScreen;I)V

    move-object v1, p0

    move-object v2, v0

    invoke-virtual/range {v1 .. v7}, Lcom/jo0sef/flow/SettingsScreen;->check(Landroid/widget/LinearLayout;IILjava/lang/String;ZLjava/lang/Runnable;)V

    add-int/lit8 v12, v12, 0x1

    goto :goto_0

    :cond_1
    const-string v0, "The screen Flow opens on."

    const-string v1, "\u0627\u0644\u0634\u0627\u0634\u0629 \u0627\u0644\u0644\u064a \u0641\u0644\u0648 \u0628\u064a\u0641\u062a\u062d \u0639\u0644\u064a\u0647\u0627."

    .line 200
    invoke-static {v0, v1}, Lcom/jo0sef/flow/S;->l(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, p1, v0}, Lcom/jo0sef/flow/SettingsScreen;->footer(Landroid/widget/LinearLayout;Ljava/lang/String;)V

    return-void
.end method

.method synthetic lambda$about$25$com-jo0sef-flow-SettingsScreen()V
    .locals 1

    .line 148
    iget-object v0, p0, Lcom/jo0sef/flow/SettingsScreen;->a:Lcom/jo0sef/flow/MainActivity;

    invoke-static {v0}, Lcom/jo0sef/flow/Updater;->manual(Landroid/app/Activity;)V

    return-void
.end method

.method synthetic lambda$about$26$com-jo0sef-flow-SettingsScreen()V
    .locals 1

    .line 0
    const-string v0, "https://github.com/Jo0sef"

    .line 150
    invoke-virtual {p0, v0}, Lcom/jo0sef/flow/SettingsScreen;->open(Ljava/lang/String;)V

    return-void
.end method

.method synthetic lambda$appearance$34$com-jo0sef-flow-SettingsScreen(I)V
    .locals 2

    .line 180
    sget-object v0, Lcom/jo0sef/flow/S;->sp:Landroid/content/SharedPreferences;

    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    const-string v1, "appearance"

    invoke-interface {v0, v1, p1}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    invoke-interface {p1}, Landroid/content/SharedPreferences$Editor;->apply()V

    iget-object p1, p0, Lcom/jo0sef/flow/SettingsScreen;->a:Lcom/jo0sef/flow/MainActivity;

    invoke-virtual {p1}, Lcom/jo0sef/flow/MainActivity;->rebuild()V

    return-void
.end method

.method synthetic lambda$appearance$35$com-jo0sef-flow-SettingsScreen(ILandroid/view/View;)V
    .locals 1

    .line 187
    sget-object p2, Lcom/jo0sef/flow/S;->sp:Landroid/content/SharedPreferences;

    invoke-interface {p2}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p2

    const-string v0, "accent"

    invoke-interface {p2, v0, p1}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    invoke-interface {p1}, Landroid/content/SharedPreferences$Editor;->apply()V

    iget-object p1, p0, Lcom/jo0sef/flow/SettingsScreen;->a:Lcom/jo0sef/flow/MainActivity;

    invoke-virtual {p1}, Lcom/jo0sef/flow/MainActivity;->rebuild()V

    return-void
.end method

.method synthetic lambda$browser$39$com-jo0sef-flow-SettingsScreen(Ljava/lang/String;)V
    .locals 2

    .line 204
    invoke-virtual {p1}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_0

    const-string v0, "http"

    invoke-virtual {p1, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_0

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "https://"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    :cond_0
    sget-object v0, Lcom/jo0sef/flow/S;->sp:Landroid/content/SharedPreferences;

    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    const-string v1, "browserhome"

    invoke-interface {v0, v1, p1}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    invoke-interface {p1}, Landroid/content/SharedPreferences$Editor;->apply()V

    invoke-virtual {p0}, Lcom/jo0sef/flow/SettingsScreen;->refresh()V

    return-void
.end method

.method synthetic lambda$browser$40$com-jo0sef-flow-SettingsScreen(Ljava/lang/String;)V
    .locals 4

    .line 204
    iget-object v0, p0, Lcom/jo0sef/flow/SettingsScreen;->a:Lcom/jo0sef/flow/MainActivity;

    const-string v1, "Browser home page"

    const-string v2, "\u0627\u0644\u0635\u0641\u062d\u0629 \u0627\u0644\u0631\u0626\u064a\u0633\u064a\u0629 \u0644\u0644\u0645\u062a\u0635\u0641\u062d"

    invoke-static {v1, v2}, Lcom/jo0sef/flow/S;->l(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    new-instance v2, Lcom/jo0sef/flow/SettingsScreen$$ExternalSyntheticLambda67;

    invoke-direct {v2, p0}, Lcom/jo0sef/flow/SettingsScreen$$ExternalSyntheticLambda67;-><init>(Lcom/jo0sef/flow/SettingsScreen;)V

    const-string v3, "OK"

    invoke-static {v0, v1, p1, v3, v2}, Lcom/jo0sef/flow/Ui;->input(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lcom/jo0sef/flow/Ui$Text;)V

    return-void
.end method

.method synthetic lambda$browser$41$com-jo0sef-flow-SettingsScreen(I)V
    .locals 2

    .line 206
    sget-object v0, Lcom/jo0sef/flow/S;->sp:Landroid/content/SharedPreferences;

    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    const-string v1, "engine"

    invoke-interface {v0, v1, p1}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    invoke-interface {p1}, Landroid/content/SharedPreferences$Editor;->apply()V

    invoke-virtual {p0}, Lcom/jo0sef/flow/SettingsScreen;->refresh()V

    return-void
.end method

.method synthetic lambda$cloud$42$com-jo0sef-flow-SettingsScreen()V
    .locals 3

    .line 210
    :try_start_0
    new-instance v0, Landroid/content/Intent;

    const-string v1, "android.intent.action.VIEW"

    invoke-direct {v0, v1}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    const-string v1, "content://com.android.externalstorage.documents/root/primary"

    invoke-static {v1}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v1

    const-string v2, "vnd.android.document/root"

    invoke-virtual {v0, v1, v2}, Landroid/content/Intent;->setDataAndType(Landroid/net/Uri;Ljava/lang/String;)Landroid/content/Intent;

    iget-object v1, p0, Lcom/jo0sef/flow/SettingsScreen;->a:Lcom/jo0sef/flow/MainActivity;

    invoke-virtual {v1, v0}, Lcom/jo0sef/flow/MainActivity;->startActivity(Landroid/content/Intent;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    :try_start_1
    iget-object v0, p0, Lcom/jo0sef/flow/SettingsScreen;->a:Lcom/jo0sef/flow/MainActivity;

    new-instance v1, Landroid/content/Intent;

    const-string v2, "android.intent.action.GET_CONTENT"

    invoke-direct {v1, v2}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    const-string v2, "*/*"

    invoke-virtual {v1, v2}, Landroid/content/Intent;->setType(Ljava/lang/String;)Landroid/content/Intent;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/jo0sef/flow/MainActivity;->startActivity(Landroid/content/Intent;)V
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_1

    :catch_1
    :goto_0
    return-void
.end method

.method synthetic lambda$downloads$45$com-jo0sef-flow-SettingsScreen()V
    .locals 2

    .line 0
    const-string v0, "Download folder"

    const-string v1, "\u0645\u062c\u0644\u062f \u0627\u0644\u062a\u0646\u0632\u064a\u0644"

    .line 228
    invoke-static {v0, v1}, Lcom/jo0sef/flow/S;->l(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    new-instance v1, Lcom/jo0sef/flow/SettingsScreen$$ExternalSyntheticLambda38;

    invoke-direct {v1, p0}, Lcom/jo0sef/flow/SettingsScreen$$ExternalSyntheticLambda38;-><init>(Lcom/jo0sef/flow/SettingsScreen;)V

    invoke-virtual {p0, v0, v1}, Lcom/jo0sef/flow/SettingsScreen;->push(Ljava/lang/String;Lcom/jo0sef/flow/SettingsScreen$Fill;)V

    return-void
.end method

.method synthetic lambda$downloads$46$com-jo0sef-flow-SettingsScreen()V
    .locals 1

    .line 230
    iget-object v0, p0, Lcom/jo0sef/flow/SettingsScreen;->a:Lcom/jo0sef/flow/MainActivity;

    invoke-virtual {v0}, Lcom/jo0sef/flow/MainActivity;->requestBattery()V

    return-void
.end method

.method synthetic lambda$downloads$47$com-jo0sef-flow-SettingsScreen(I)V
    .locals 5

    .line 232
    sget-object v0, Lcom/jo0sef/flow/S;->sp:Landroid/content/SharedPreferences;

    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    const/4 v1, 0x6

    const/16 v2, 0x8

    const/4 v3, 0x2

    const/4 v4, 0x4

    filled-new-array {v3, v4, v1, v2}, [I

    move-result-object v1

    aget p1, v1, p1

    const-string v1, "conns"

    invoke-interface {v0, v1, p1}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    invoke-interface {p1}, Landroid/content/SharedPreferences$Editor;->apply()V

    invoke-virtual {p0}, Lcom/jo0sef/flow/SettingsScreen;->refresh()V

    return-void
.end method

.method synthetic lambda$fileSettings$49$com-jo0sef-flow-SettingsScreen(I)V
    .locals 2

    .line 243
    sget-object v0, Lcom/jo0sef/flow/S;->sp:Landroid/content/SharedPreferences;

    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    const-string v1, "sortby"

    invoke-interface {v0, v1, p1}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    invoke-interface {p1}, Landroid/content/SharedPreferences$Editor;->apply()V

    invoke-virtual {p0}, Lcom/jo0sef/flow/SettingsScreen;->refresh()V

    return-void
.end method

.method synthetic lambda$fileSettings$50$com-jo0sef-flow-SettingsScreen()V
    .locals 1

    .line 245
    iget-object v0, p0, Lcom/jo0sef/flow/SettingsScreen;->a:Lcom/jo0sef/flow/MainActivity;

    invoke-virtual {v0}, Lcom/jo0sef/flow/MainActivity;->openTrash()V

    return-void
.end method

.method synthetic lambda$folderPage$44$com-jo0sef-flow-SettingsScreen(Ljava/lang/String;)V
    .locals 2

    .line 223
    sget-object v0, Lcom/jo0sef/flow/S;->sp:Landroid/content/SharedPreferences;

    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    const-string v1, "dlfolder"

    invoke-interface {v0, v1, p1}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    invoke-interface {p1}, Landroid/content/SharedPreferences$Editor;->apply()V

    invoke-virtual {p0}, Lcom/jo0sef/flow/SettingsScreen;->refresh()V

    return-void
.end method

.method synthetic lambda$home$38$com-jo0sef-flow-SettingsScreen(I)V
    .locals 2

    .line 199
    sget-object v0, Lcom/jo0sef/flow/S;->sp:Landroid/content/SharedPreferences;

    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    const-string v1, "hometab"

    invoke-interface {v0, v1, p1}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    invoke-interface {p1}, Landroid/content/SharedPreferences$Editor;->apply()V

    invoke-virtual {p0}, Lcom/jo0sef/flow/SettingsScreen;->refresh()V

    return-void
.end method

.method synthetic lambda$language$36$com-jo0sef-flow-SettingsScreen()V
    .locals 3

    .line 194
    sget-object v0, Lcom/jo0sef/flow/S;->sp:Landroid/content/SharedPreferences;

    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    const-string v1, "lang"

    const-string v2, "en"

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->apply()V

    iget-object v0, p0, Lcom/jo0sef/flow/SettingsScreen;->a:Lcom/jo0sef/flow/MainActivity;

    invoke-virtual {v0}, Lcom/jo0sef/flow/MainActivity;->rebuild()V

    return-void
.end method

.method synthetic lambda$language$37$com-jo0sef-flow-SettingsScreen()V
    .locals 3

    .line 195
    sget-object v0, Lcom/jo0sef/flow/S;->sp:Landroid/content/SharedPreferences;

    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    const-string v1, "lang"

    const-string v2, "ar"

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->apply()V

    iget-object v0, p0, Lcom/jo0sef/flow/SettingsScreen;->a:Lcom/jo0sef/flow/MainActivity;

    invoke-virtual {v0}, Lcom/jo0sef/flow/MainActivity;->rebuild()V

    return-void
.end method

.method synthetic lambda$make$2$com-jo0sef-flow-SettingsScreen(Landroid/view/View;)V
    .locals 0

    .line 51
    invoke-virtual {p0}, Lcom/jo0sef/flow/SettingsScreen;->back()Z

    return-void
.end method

.method synthetic lambda$player$51$com-jo0sef-flow-SettingsScreen(I)V
    .locals 2

    .line 251
    sget-object v0, Lcom/jo0sef/flow/S;->sp:Landroid/content/SharedPreferences;

    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    const/4 v1, 0x6

    new-array v1, v1, [F

    fill-array-data v1, :array_0

    aget p1, v1, p1

    const-string v1, "playspeed"

    invoke-interface {v0, v1, p1}, Landroid/content/SharedPreferences$Editor;->putFloat(Ljava/lang/String;F)Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    invoke-interface {p1}, Landroid/content/SharedPreferences$Editor;->apply()V

    invoke-virtual {p0}, Lcom/jo0sef/flow/SettingsScreen;->refresh()V

    return-void

    nop

    :array_0
    .array-data 4
        0x3f000000    # 0.5f
        0x3f400000    # 0.75f
        0x3f800000    # 1.0f
        0x3fa00000    # 1.25f
        0x3fc00000    # 1.5f
        0x40000000    # 2.0f
    .end array-data
.end method

.method synthetic lambda$push2$1$com-jo0sef-flow-SettingsScreen(Ljava/lang/String;Lcom/jo0sef/flow/SettingsScreen$Fill;)V
    .locals 0

    .line 41
    invoke-virtual {p0, p1, p2}, Lcom/jo0sef/flow/SettingsScreen;->refreshTop(Ljava/lang/String;Lcom/jo0sef/flow/SettingsScreen$Fill;)V

    return-void
.end method

.method synthetic lambda$rootFill$10$com-jo0sef-flow-SettingsScreen()V
    .locals 2

    .line 110
    new-instance v0, Lcom/jo0sef/flow/SettingsScreen$$ExternalSyntheticLambda45;

    invoke-direct {v0, p0}, Lcom/jo0sef/flow/SettingsScreen$$ExternalSyntheticLambda45;-><init>(Lcom/jo0sef/flow/SettingsScreen;)V

    const-string v1, "FAQ"

    invoke-virtual {p0, v1, v0}, Lcom/jo0sef/flow/SettingsScreen;->push(Ljava/lang/String;Lcom/jo0sef/flow/SettingsScreen$Fill;)V

    return-void
.end method

.method synthetic lambda$rootFill$11$com-jo0sef-flow-SettingsScreen()V
    .locals 2

    .line 0
    const-string v0, "Support & developer"

    const-string v1, "\u0627\u0644\u062f\u0639\u0645 \u0648\u0627\u0644\u0645\u0637\u0648\u0631"

    .line 111
    invoke-static {v0, v1}, Lcom/jo0sef/flow/S;->l(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    new-instance v1, Lcom/jo0sef/flow/SettingsScreen$$ExternalSyntheticLambda58;

    invoke-direct {v1, p0}, Lcom/jo0sef/flow/SettingsScreen$$ExternalSyntheticLambda58;-><init>(Lcom/jo0sef/flow/SettingsScreen;)V

    invoke-virtual {p0, v0, v1}, Lcom/jo0sef/flow/SettingsScreen;->push(Ljava/lang/String;Lcom/jo0sef/flow/SettingsScreen$Fill;)V

    return-void
.end method

.method synthetic lambda$rootFill$12$com-jo0sef-flow-SettingsScreen()V
    .locals 2

    .line 0
    const-string v0, "Appearance & theme"

    const-string v1, "\u0627\u0644\u0634\u0643\u0644 \u0648\u0627\u0644\u062b\u064a\u0645"

    .line 113
    invoke-static {v0, v1}, Lcom/jo0sef/flow/S;->l(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    new-instance v1, Lcom/jo0sef/flow/SettingsScreen$$ExternalSyntheticLambda6;

    invoke-direct {v1, p0}, Lcom/jo0sef/flow/SettingsScreen$$ExternalSyntheticLambda6;-><init>(Lcom/jo0sef/flow/SettingsScreen;)V

    invoke-virtual {p0, v0, v1}, Lcom/jo0sef/flow/SettingsScreen;->push(Ljava/lang/String;Lcom/jo0sef/flow/SettingsScreen$Fill;)V

    return-void
.end method

.method synthetic lambda$rootFill$13$com-jo0sef-flow-SettingsScreen()V
    .locals 2

    .line 0
    const-string v0, "Language"

    .line 114
    invoke-static {v0}, Lcom/jo0sef/flow/S;->t(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    new-instance v1, Lcom/jo0sef/flow/SettingsScreen$$ExternalSyntheticLambda53;

    invoke-direct {v1, p0}, Lcom/jo0sef/flow/SettingsScreen$$ExternalSyntheticLambda53;-><init>(Lcom/jo0sef/flow/SettingsScreen;)V

    invoke-virtual {p0, v0, v1}, Lcom/jo0sef/flow/SettingsScreen;->push(Ljava/lang/String;Lcom/jo0sef/flow/SettingsScreen$Fill;)V

    return-void
.end method

.method synthetic lambda$rootFill$14$com-jo0sef-flow-SettingsScreen()V
    .locals 2

    .line 0
    const-string v0, "Home page"

    const-string v1, "\u0627\u0644\u0635\u0641\u062d\u0629 \u0627\u0644\u0631\u0626\u064a\u0633\u064a\u0629"

    .line 115
    invoke-static {v0, v1}, Lcom/jo0sef/flow/S;->l(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    new-instance v1, Lcom/jo0sef/flow/SettingsScreen$$ExternalSyntheticLambda60;

    invoke-direct {v1, p0}, Lcom/jo0sef/flow/SettingsScreen$$ExternalSyntheticLambda60;-><init>(Lcom/jo0sef/flow/SettingsScreen;)V

    invoke-virtual {p0, v0, v1}, Lcom/jo0sef/flow/SettingsScreen;->push(Ljava/lang/String;Lcom/jo0sef/flow/SettingsScreen$Fill;)V

    return-void
.end method

.method synthetic lambda$rootFill$15$com-jo0sef-flow-SettingsScreen()V
    .locals 2

    .line 0
    const-string v0, "Browser"

    .line 116
    invoke-static {v0}, Lcom/jo0sef/flow/S;->t(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    new-instance v1, Lcom/jo0sef/flow/SettingsScreen$$ExternalSyntheticLambda52;

    invoke-direct {v1, p0}, Lcom/jo0sef/flow/SettingsScreen$$ExternalSyntheticLambda52;-><init>(Lcom/jo0sef/flow/SettingsScreen;)V

    invoke-virtual {p0, v0, v1}, Lcom/jo0sef/flow/SettingsScreen;->push(Ljava/lang/String;Lcom/jo0sef/flow/SettingsScreen$Fill;)V

    return-void
.end method

.method synthetic lambda$rootFill$16$com-jo0sef-flow-SettingsScreen()V
    .locals 2

    .line 0
    const-string v0, "Downloads"

    .line 118
    invoke-static {v0}, Lcom/jo0sef/flow/S;->t(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    new-instance v1, Lcom/jo0sef/flow/SettingsScreen$$ExternalSyntheticLambda3;

    invoke-direct {v1, p0}, Lcom/jo0sef/flow/SettingsScreen$$ExternalSyntheticLambda3;-><init>(Lcom/jo0sef/flow/SettingsScreen;)V

    invoke-virtual {p0, v0, v1}, Lcom/jo0sef/flow/SettingsScreen;->push(Ljava/lang/String;Lcom/jo0sef/flow/SettingsScreen$Fill;)V

    return-void
.end method

.method synthetic lambda$rootFill$17$com-jo0sef-flow-SettingsScreen()V
    .locals 2

    .line 0
    const-string v0, "File settings"

    const-string v1, "\u0625\u0639\u062f\u0627\u062f\u0627\u062a \u0627\u0644\u0645\u0644\u0641\u0627\u062a"

    .line 119
    invoke-static {v0, v1}, Lcom/jo0sef/flow/S;->l(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    new-instance v1, Lcom/jo0sef/flow/SettingsScreen$$ExternalSyntheticLambda56;

    invoke-direct {v1, p0}, Lcom/jo0sef/flow/SettingsScreen$$ExternalSyntheticLambda56;-><init>(Lcom/jo0sef/flow/SettingsScreen;)V

    invoke-virtual {p0, v0, v1}, Lcom/jo0sef/flow/SettingsScreen;->push(Ljava/lang/String;Lcom/jo0sef/flow/SettingsScreen$Fill;)V

    return-void
.end method

.method synthetic lambda$rootFill$18$com-jo0sef-flow-SettingsScreen()V
    .locals 2

    .line 0
    const-string v0, "Cloud storage"

    const-string v1, "\u0627\u0644\u062a\u062e\u0632\u064a\u0646 \u0627\u0644\u0633\u062d\u0627\u0628\u064a"

    .line 120
    invoke-static {v0, v1}, Lcom/jo0sef/flow/S;->l(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    new-instance v1, Lcom/jo0sef/flow/SettingsScreen$$ExternalSyntheticLambda15;

    invoke-direct {v1, p0}, Lcom/jo0sef/flow/SettingsScreen$$ExternalSyntheticLambda15;-><init>(Lcom/jo0sef/flow/SettingsScreen;)V

    invoke-virtual {p0, v0, v1}, Lcom/jo0sef/flow/SettingsScreen;->push(Ljava/lang/String;Lcom/jo0sef/flow/SettingsScreen$Fill;)V

    return-void
.end method

.method synthetic lambda$rootFill$19$com-jo0sef-flow-SettingsScreen()V
    .locals 2

    .line 0
    const-string v0, "Protection"

    const-string v1, "\u0627\u0644\u062d\u0645\u0627\u064a\u0629"

    .line 121
    invoke-static {v0, v1}, Lcom/jo0sef/flow/S;->l(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    new-instance v1, Lcom/jo0sef/flow/SettingsScreen$$ExternalSyntheticLambda32;

    invoke-direct {v1, p0}, Lcom/jo0sef/flow/SettingsScreen$$ExternalSyntheticLambda32;-><init>(Lcom/jo0sef/flow/SettingsScreen;)V

    invoke-virtual {p0, v0, v1}, Lcom/jo0sef/flow/SettingsScreen;->push(Ljava/lang/String;Lcom/jo0sef/flow/SettingsScreen$Fill;)V

    return-void
.end method

.method synthetic lambda$rootFill$20$com-jo0sef-flow-SettingsScreen()V
    .locals 2

    .line 0
    const-string v0, "Player settings"

    const-string v1, "\u0625\u0639\u062f\u0627\u062f\u0627\u062a \u0627\u0644\u0645\u0634\u063a\u0651\u0644"

    .line 122
    invoke-static {v0, v1}, Lcom/jo0sef/flow/S;->l(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    new-instance v1, Lcom/jo0sef/flow/SettingsScreen$$ExternalSyntheticLambda66;

    invoke-direct {v1, p0}, Lcom/jo0sef/flow/SettingsScreen$$ExternalSyntheticLambda66;-><init>(Lcom/jo0sef/flow/SettingsScreen;)V

    invoke-virtual {p0, v0, v1}, Lcom/jo0sef/flow/SettingsScreen;->push(Ljava/lang/String;Lcom/jo0sef/flow/SettingsScreen$Fill;)V

    return-void
.end method

.method synthetic lambda$rootFill$21$com-jo0sef-flow-SettingsScreen()V
    .locals 2

    .line 0
    const-string v0, "Legal"

    const-string v1, "\u0642\u0627\u0646\u0648\u0646\u064a"

    .line 124
    invoke-static {v0, v1}, Lcom/jo0sef/flow/S;->l(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    new-instance v1, Lcom/jo0sef/flow/SettingsScreen$$ExternalSyntheticLambda43;

    invoke-direct {v1, p0}, Lcom/jo0sef/flow/SettingsScreen$$ExternalSyntheticLambda43;-><init>(Lcom/jo0sef/flow/SettingsScreen;)V

    invoke-virtual {p0, v0, v1}, Lcom/jo0sef/flow/SettingsScreen;->push(Ljava/lang/String;Lcom/jo0sef/flow/SettingsScreen$Fill;)V

    return-void
.end method

.method synthetic lambda$rootFill$22$com-jo0sef-flow-SettingsScreen()V
    .locals 2

    .line 0
    const-string v0, "Storage"

    const-string v1, "\u0627\u0644\u062a\u062e\u0632\u064a\u0646"

    .line 125
    invoke-static {v0, v1}, Lcom/jo0sef/flow/S;->l(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    new-instance v1, Lcom/jo0sef/flow/SettingsScreen$$ExternalSyntheticLambda33;

    invoke-direct {v1, p0}, Lcom/jo0sef/flow/SettingsScreen$$ExternalSyntheticLambda33;-><init>(Lcom/jo0sef/flow/SettingsScreen;)V

    invoke-virtual {p0, v0, v1}, Lcom/jo0sef/flow/SettingsScreen;->push(Ljava/lang/String;Lcom/jo0sef/flow/SettingsScreen$Fill;)V

    return-void
.end method

.method synthetic lambda$rootFill$23$com-jo0sef-flow-SettingsScreen()V
    .locals 3

    .line 127
    invoke-static {}, Lcom/jo0sef/flow/S;->tempDir()Ljava/io/File;

    move-result-object v0

    invoke-static {v0}, Lcom/jo0sef/flow/S;->deleteTree(Ljava/io/File;)V

    invoke-static {}, Lcom/jo0sef/flow/Thumbs;->clear()V

    iget-object v0, p0, Lcom/jo0sef/flow/SettingsScreen;->a:Lcom/jo0sef/flow/MainActivity;

    const-string v1, "Cleared"

    const-string v2, "\u0627\u062a\u0645\u0633\u062d"

    invoke-static {v1, v2}, Lcom/jo0sef/flow/S;->l(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/jo0sef/flow/Ui;->toast(Landroid/content/Context;Ljava/lang/String;)V

    invoke-virtual {p0}, Lcom/jo0sef/flow/SettingsScreen;->refresh()V

    return-void
.end method

.method synthetic lambda$rootFill$24$com-jo0sef-flow-SettingsScreen()V
    .locals 4

    .line 128
    new-instance v0, Ljava/util/ArrayList;

    sget-object v1, Lcom/jo0sef/flow/Mgr;->jobs:Ljava/util/List;

    invoke-direct {v0, v1}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    invoke-virtual {v0}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_0
    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_1

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/jo0sef/flow/Job;

    iget v2, v1, Lcom/jo0sef/flow/Job;->state:I

    if-eqz v2, :cond_0

    iget v2, v1, Lcom/jo0sef/flow/Job;->state:I

    const/4 v3, 0x1

    if-eq v2, v3, :cond_0

    iget v2, v1, Lcom/jo0sef/flow/Job;->state:I

    const/4 v3, 0x5

    if-eq v2, v3, :cond_0

    invoke-static {v1}, Lcom/jo0sef/flow/Mgr;->remove(Lcom/jo0sef/flow/Job;)V

    goto :goto_0

    :cond_1
    iget-object v0, p0, Lcom/jo0sef/flow/SettingsScreen;->a:Lcom/jo0sef/flow/MainActivity;

    const-string v1, "Cleared"

    const-string v2, "\u0627\u062a\u0645\u0633\u062d"

    invoke-static {v1, v2}, Lcom/jo0sef/flow/S;->l(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/jo0sef/flow/Ui;->toast(Landroid/content/Context;Ljava/lang/String;)V

    return-void
.end method

.method synthetic lambda$rootFill$9$com-jo0sef-flow-SettingsScreen()V
    .locals 2

    .line 0
    const-string v0, "About"

    .line 109
    invoke-static {v0}, Lcom/jo0sef/flow/S;->t(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    new-instance v1, Lcom/jo0sef/flow/SettingsScreen$$ExternalSyntheticLambda55;

    invoke-direct {v1, p0}, Lcom/jo0sef/flow/SettingsScreen$$ExternalSyntheticLambda55;-><init>(Lcom/jo0sef/flow/SettingsScreen;)V

    invoke-virtual {p0, v0, v1}, Lcom/jo0sef/flow/SettingsScreen;->push(Ljava/lang/String;Lcom/jo0sef/flow/SettingsScreen$Fill;)V

    return-void
.end method

.method synthetic lambda$support$27$com-jo0sef-flow-SettingsScreen()V
    .locals 1

    .line 0
    const-string v0, "https://ipn.eg/S/youssefelbaheriy/instapay/0sXT6v"

    .line 170
    invoke-virtual {p0, v0}, Lcom/jo0sef/flow/SettingsScreen;->open(Ljava/lang/String;)V

    return-void
.end method

.method synthetic lambda$support$28$com-jo0sef-flow-SettingsScreen()V
    .locals 3

    .line 171
    iget-object v0, p0, Lcom/jo0sef/flow/SettingsScreen;->a:Lcom/jo0sef/flow/MainActivity;

    const-string v1, "clipboard"

    invoke-virtual {v0, v1}, Lcom/jo0sef/flow/MainActivity;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/content/ClipboardManager;

    const-string v1, "u"

    const-string v2, "youssefelbaheriy@instapay"

    invoke-static {v1, v2}, Landroid/content/ClipData;->newPlainText(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Landroid/content/ClipData;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/content/ClipboardManager;->setPrimaryClip(Landroid/content/ClipData;)V

    iget-object v0, p0, Lcom/jo0sef/flow/SettingsScreen;->a:Lcom/jo0sef/flow/MainActivity;

    const-string v1, "\u0627\u062a\u0646\u0633\u062e: youssefelbaheriy@instapay"

    invoke-static {v0, v1}, Lcom/jo0sef/flow/Ui;->toast(Landroid/content/Context;Ljava/lang/String;)V

    return-void
.end method

.method synthetic lambda$support$29$com-jo0sef-flow-SettingsScreen()V
    .locals 3

    .line 172
    iget-object v0, p0, Lcom/jo0sef/flow/SettingsScreen;->a:Lcom/jo0sef/flow/MainActivity;

    const-string v1, "clipboard"

    invoke-virtual {v0, v1}, Lcom/jo0sef/flow/MainActivity;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/content/ClipboardManager;

    const-string v1, "u"

    const-string v2, "01551295248"

    invoke-static {v1, v2}, Landroid/content/ClipData;->newPlainText(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Landroid/content/ClipData;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/content/ClipboardManager;->setPrimaryClip(Landroid/content/ClipData;)V

    iget-object v0, p0, Lcom/jo0sef/flow/SettingsScreen;->a:Lcom/jo0sef/flow/MainActivity;

    const-string v1, "\u0627\u062a\u0646\u0633\u062e: 01551295248"

    invoke-static {v0, v1}, Lcom/jo0sef/flow/Ui;->toast(Landroid/content/Context;Ljava/lang/String;)V

    return-void
.end method

.method synthetic lambda$support$30$com-jo0sef-flow-SettingsScreen()V
    .locals 1

    .line 0
    const-string v0, "https://www.facebook.com/share/1BSuPxYGiZ/?mibextid=wwXIfr"

    .line 174
    invoke-virtual {p0, v0}, Lcom/jo0sef/flow/SettingsScreen;->open(Ljava/lang/String;)V

    return-void
.end method

.method synthetic lambda$support$31$com-jo0sef-flow-SettingsScreen()V
    .locals 1

    .line 0
    const-string v0, "https://www.instagram.com/jo0seff?dmpr=enE5d2hzdndibGth&utm_source=qr"

    .line 175
    invoke-virtual {p0, v0}, Lcom/jo0sef/flow/SettingsScreen;->open(Ljava/lang/String;)V

    return-void
.end method

.method synthetic lambda$support$32$com-jo0sef-flow-SettingsScreen()V
    .locals 3

    .line 176
    iget-object v0, p0, Lcom/jo0sef/flow/SettingsScreen;->a:Lcom/jo0sef/flow/MainActivity;

    const-string v1, "clipboard"

    invoke-virtual {v0, v1}, Lcom/jo0sef/flow/MainActivity;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/content/ClipboardManager;

    const-string v1, "u"

    const-string v2, "jo0seff"

    invoke-static {v1, v2}, Landroid/content/ClipData;->newPlainText(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Landroid/content/ClipData;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/content/ClipboardManager;->setPrimaryClip(Landroid/content/ClipData;)V

    iget-object v0, p0, Lcom/jo0sef/flow/SettingsScreen;->a:Lcom/jo0sef/flow/MainActivity;

    const-string v1, "WhatsApp username copied: jo0seff"

    const-string v2, "\u0627\u062a\u0646\u0633\u062e \u064a\u0648\u0632\u0631 \u0627\u0644\u0648\u0627\u062a\u0633\u0627\u0628: jo0seff"

    invoke-static {v1, v2}, Lcom/jo0sef/flow/S;->l(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/jo0sef/flow/Ui;->toast(Landroid/content/Context;Ljava/lang/String;)V

    return-void
.end method

.method synthetic lambda$support$33$com-jo0sef-flow-SettingsScreen()V
    .locals 1

    .line 0
    const-string v0, "https://github.com/Jo0sef"

    .line 177
    invoke-virtual {p0, v0}, Lcom/jo0sef/flow/SettingsScreen;->open(Ljava/lang/String;)V

    return-void
.end method

.method synthetic lambda$updateNow$48$com-jo0sef-flow-SettingsScreen(Landroid/app/AlertDialog;Ljava/lang/String;Z)V
    .locals 1

    .line 239
    invoke-virtual {p1}, Landroid/app/AlertDialog;->dismiss()V

    iget-object p1, p0, Lcom/jo0sef/flow/SettingsScreen;->a:Lcom/jo0sef/flow/MainActivity;

    const-string p3, "Extractors"

    const-string v0, "\u0623\u062f\u0648\u0627\u062a \u0627\u0644\u0627\u0633\u062a\u062e\u0631\u0627\u062c"

    invoke-static {p3, v0}, Lcom/jo0sef/flow/S;->l(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p3

    invoke-static {p1, p3, p2}, Lcom/jo0sef/flow/Ui;->alert(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {p0}, Lcom/jo0sef/flow/SettingsScreen;->refresh()V

    return-void
.end method

.method language(Landroid/widget/LinearLayout;)V
    .locals 8

    const/4 v0, 0x0

    .line 193
    invoke-virtual {p0, p1, v0}, Lcom/jo0sef/flow/SettingsScreen;->card(Landroid/widget/LinearLayout;Ljava/lang/String;)Landroid/widget/LinearLayout;

    move-result-object p1

    const v3, 0x7f020012

    const v4, -0xf57b01

    const-string v5, "English"

    .line 194
    invoke-static {}, Lcom/jo0sef/flow/S;->isAr()Z

    move-result v0

    xor-int/lit8 v6, v0, 0x1

    new-instance v7, Lcom/jo0sef/flow/SettingsScreen$$ExternalSyntheticLambda61;

    invoke-direct {v7, p0}, Lcom/jo0sef/flow/SettingsScreen$$ExternalSyntheticLambda61;-><init>(Lcom/jo0sef/flow/SettingsScreen;)V

    move-object v1, p0

    move-object v2, p1

    invoke-virtual/range {v1 .. v7}, Lcom/jo0sef/flow/SettingsScreen;->check(Landroid/widget/LinearLayout;IILjava/lang/String;ZLjava/lang/Runnable;)V

    const v3, 0x7f020012

    const v4, -0xcf2ea8

    const-string v5, "\u0627\u0644\u0639\u0631\u0628\u064a\u0629"

    .line 195
    invoke-static {}, Lcom/jo0sef/flow/S;->isAr()Z

    move-result v6

    new-instance v7, Lcom/jo0sef/flow/SettingsScreen$$ExternalSyntheticLambda62;

    invoke-direct {v7, p0}, Lcom/jo0sef/flow/SettingsScreen$$ExternalSyntheticLambda62;-><init>(Lcom/jo0sef/flow/SettingsScreen;)V

    invoke-virtual/range {v1 .. v7}, Lcom/jo0sef/flow/SettingsScreen;->check(Landroid/widget/LinearLayout;IILjava/lang/String;ZLjava/lang/Runnable;)V

    return-void
.end method

.method legal(Landroid/widget/LinearLayout;)V
    .locals 2

    const-string v0, "Personal use only. Download only content you own or have permission to download. You are responsible for following the terms of the sites you use and the laws where you live. Flow is not affiliated with YouTube, Facebook, Instagram, TikTok, X or any other site, and does not bypass logins, paywalls or DRM."

    const-string v1, "\u0644\u0644\u0627\u0633\u062a\u062e\u062f\u0627\u0645 \u0627\u0644\u0634\u062e\u0635\u064a \u0641\u0642\u0637. \u062d\u0645\u0651\u0644 \u0628\u0633 \u0627\u0644\u0645\u062d\u062a\u0648\u0649 \u0627\u0644\u0644\u064a \u062a\u0645\u0644\u0643\u0647 \u0623\u0648 \u0645\u0633\u0645\u0648\u062d \u0644\u0643 \u062a\u062d\u0645\u0644\u0647. \u0625\u0646\u062a \u0627\u0644\u0645\u0633\u0624\u0648\u0644 \u0639\u0646 \u0627\u0644\u0627\u0644\u062a\u0632\u0627\u0645 \u0628\u0634\u0631\u0648\u0637 \u0627\u0644\u0645\u0648\u0627\u0642\u0639 \u0627\u0644\u0644\u064a \u0628\u062a\u0633\u062a\u062e\u062f\u0645\u0647\u0627 \u0648\u0642\u0648\u0627\u0646\u064a\u0646 \u0628\u0644\u062f\u0643. \u0641\u0644\u0648 \u0645\u0627\u0644\u0648\u0634 \u0639\u0644\u0627\u0642\u0629 \u0628\u064a\u0648\u062a\u064a\u0648\u0628 \u0623\u0648 \u0641\u064a\u0633\u0628\u0648\u0643 \u0623\u0648 \u0625\u0646\u0633\u062a\u062c\u0631\u0627\u0645 \u0623\u0648 \u062a\u064a\u0643 \u062a\u0648\u0643 \u0623\u0648 X \u0623\u0648 \u0623\u064a \u0645\u0648\u0642\u0639 \u062a\u0627\u0646\u064a\u060c \u0648\u0645\u0628\u064a\u062a\u062e\u0637\u0627\u0634 \u062a\u0633\u062c\u064a\u0644 \u0627\u0644\u062f\u062e\u0648\u0644 \u0623\u0648 \u0627\u0644\u0627\u0634\u062a\u0631\u0627\u0643\u0627\u062a \u0623\u0648 \u0627\u0644\u062d\u0645\u0627\u064a\u0629 DRM."

    .line 253
    invoke-static {v0, v1}, Lcom/jo0sef/flow/S;->l(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, p1, v0}, Lcom/jo0sef/flow/SettingsScreen;->text(Landroid/widget/LinearLayout;Ljava/lang/String;)V

    return-void
.end method

.method make(Ljava/lang/String;Lcom/jo0sef/flow/SettingsScreen$Fill;)Landroid/view/View;
    .locals 18

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    .line 47
    new-instance v2, Landroid/widget/LinearLayout;

    iget-object v3, v0, Lcom/jo0sef/flow/SettingsScreen;->a:Lcom/jo0sef/flow/MainActivity;

    invoke-direct {v2, v3}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/4 v3, 0x1

    invoke-virtual {v2, v3}, Landroid/widget/LinearLayout;->setOrientation(I)V

    const/high16 v4, 0x3f800000    # 1.0f

    const/high16 v5, 0x41800000    # 16.0f

    const/high16 v6, 0x40c00000    # 6.0f

    if-nez v1, :cond_0

    .line 48
    iget-object v1, v0, Lcom/jo0sef/flow/SettingsScreen;->a:Lcom/jo0sef/flow/MainActivity;

    const-string v7, "Settings"

    invoke-static {v7}, Lcom/jo0sef/flow/S;->t(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    const/high16 v8, 0x42080000    # 34.0f

    invoke-static {v1, v7, v8, v3}, Lcom/jo0sef/flow/Ui;->tv(Landroid/content/Context;Ljava/lang/String;FZ)Landroid/widget/TextView;

    move-result-object v1

    const/high16 v7, 0x41a00000    # 20.0f

    invoke-static {v7}, Lcom/jo0sef/flow/Ui;->dp(F)I

    move-result v8

    const/high16 v9, 0x41200000    # 10.0f

    invoke-static {v9}, Lcom/jo0sef/flow/Ui;->dp(F)I

    move-result v9

    invoke-static {v7}, Lcom/jo0sef/flow/Ui;->dp(F)I

    move-result v7

    invoke-static {v6}, Lcom/jo0sef/flow/Ui;->dp(F)I

    move-result v10

    invoke-virtual {v1, v8, v9, v7, v10}, Landroid/widget/TextView;->setPaddingRelative(IIII)V

    invoke-virtual {v2, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    goto :goto_0

    .line 50
    :cond_0
    new-instance v7, Landroid/widget/LinearLayout;

    iget-object v8, v0, Lcom/jo0sef/flow/SettingsScreen;->a:Lcom/jo0sef/flow/MainActivity;

    invoke-direct {v7, v8}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/16 v8, 0x10

    invoke-virtual {v7, v8}, Landroid/widget/LinearLayout;->setGravity(I)V

    const/high16 v8, 0x41000000    # 8.0f

    invoke-static {v8}, Lcom/jo0sef/flow/Ui;->dp(F)I

    move-result v8

    invoke-static {v6}, Lcom/jo0sef/flow/Ui;->dp(F)I

    move-result v9

    invoke-static {v5}, Lcom/jo0sef/flow/Ui;->dp(F)I

    move-result v10

    invoke-static {v6}, Lcom/jo0sef/flow/Ui;->dp(F)I

    move-result v11

    invoke-virtual {v7, v8, v9, v10, v11}, Landroid/widget/LinearLayout;->setPaddingRelative(IIII)V

    .line 51
    iget-object v12, v0, Lcom/jo0sef/flow/SettingsScreen;->a:Lcom/jo0sef/flow/MainActivity;

    const v13, 0x7f020001

    const/high16 v14, 0x42300000    # 44.0f

    const/high16 v15, 0x41c00000    # 24.0f

    invoke-static {}, Lcom/jo0sef/flow/S;->text()I

    move-result v16

    new-instance v8, Lcom/jo0sef/flow/SettingsScreen$$ExternalSyntheticLambda46;

    invoke-direct {v8, v0}, Lcom/jo0sef/flow/SettingsScreen$$ExternalSyntheticLambda46;-><init>(Lcom/jo0sef/flow/SettingsScreen;)V

    move-object/from16 v17, v8

    invoke-static/range {v12 .. v17}, Lcom/jo0sef/flow/Ui;->iconBtn(Landroid/content/Context;IFFILandroid/view/View$OnClickListener;)Landroid/widget/ImageView;

    move-result-object v8

    invoke-static {}, Lcom/jo0sef/flow/S;->isAr()Z

    move-result v9

    if-eqz v9, :cond_1

    const/high16 v9, -0x40800000    # -1.0f

    invoke-virtual {v8, v9}, Landroid/widget/ImageView;->setScaleX(F)V

    :cond_1
    invoke-virtual {v7, v8}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 52
    iget-object v8, v0, Lcom/jo0sef/flow/SettingsScreen;->a:Lcom/jo0sef/flow/MainActivity;

    const/high16 v9, 0x41b00000    # 22.0f

    invoke-static {v8, v1, v9, v3}, Lcom/jo0sef/flow/Ui;->tv(Landroid/content/Context;Ljava/lang/String;FZ)Landroid/widget/TextView;

    move-result-object v1

    invoke-static {v4}, Lcom/jo0sef/flow/Ui;->lpw(F)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v8

    invoke-virtual {v7, v1, v8}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    invoke-virtual {v2, v7}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 54
    :goto_0
    new-instance v1, Landroid/widget/ScrollView;

    iget-object v7, v0, Lcom/jo0sef/flow/SettingsScreen;->a:Lcom/jo0sef/flow/MainActivity;

    invoke-direct {v1, v7}, Landroid/widget/ScrollView;-><init>(Landroid/content/Context;)V

    const/4 v7, 0x2

    invoke-virtual {v1, v7}, Landroid/widget/ScrollView;->setOverScrollMode(I)V

    .line 55
    new-instance v7, Landroid/widget/LinearLayout;

    iget-object v8, v0, Lcom/jo0sef/flow/SettingsScreen;->a:Lcom/jo0sef/flow/MainActivity;

    invoke-direct {v7, v8}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    invoke-virtual {v7, v3}, Landroid/widget/LinearLayout;->setOrientation(I)V

    invoke-static {v5}, Lcom/jo0sef/flow/Ui;->dp(F)I

    move-result v3

    invoke-static {v6}, Lcom/jo0sef/flow/Ui;->dp(F)I

    move-result v6

    invoke-static {v5}, Lcom/jo0sef/flow/Ui;->dp(F)I

    move-result v5

    const/high16 v8, 0x41c00000    # 24.0f

    invoke-static {v8}, Lcom/jo0sef/flow/Ui;->dp(F)I

    move-result v8

    invoke-virtual {v7, v3, v6, v5, v8}, Landroid/widget/LinearLayout;->setPaddingRelative(IIII)V

    invoke-virtual {v1, v7}, Landroid/widget/ScrollView;->addView(Landroid/view/View;)V

    move-object/from16 v3, p2

    .line 56
    invoke-interface {v3, v7}, Lcom/jo0sef/flow/SettingsScreen$Fill;->on(Landroid/widget/LinearLayout;)V

    new-instance v3, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v5, -0x1

    const/4 v6, 0x0

    invoke-direct {v3, v5, v6, v4}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v2, v1, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    return-object v2
.end method

.method nav(Landroid/widget/LinearLayout;IILjava/lang/String;Ljava/lang/String;Ljava/lang/Runnable;)V
    .locals 0

    .line 79
    invoke-virtual/range {p0 .. p5}, Lcom/jo0sef/flow/SettingsScreen;->rowBase(Landroid/widget/LinearLayout;IILjava/lang/String;Ljava/lang/String;)Landroid/widget/LinearLayout;

    move-result-object p1

    .line 80
    iget-object p2, p0, Lcom/jo0sef/flow/SettingsScreen;->a:Lcom/jo0sef/flow/MainActivity;

    invoke-static {}, Lcom/jo0sef/flow/S;->sub()I

    move-result p3

    const p4, 0x7f020005

    const/high16 p5, 0x41800000    # 16.0f

    invoke-static {p2, p4, p5, p3}, Lcom/jo0sef/flow/Ui;->icon(Landroid/content/Context;IFI)Landroid/widget/ImageView;

    move-result-object p2

    invoke-static {}, Lcom/jo0sef/flow/S;->isAr()Z

    move-result p3

    if-eqz p3, :cond_0

    const/high16 p3, -0x40800000    # -1.0f

    invoke-virtual {p2, p3}, Landroid/widget/ImageView;->setScaleX(F)V

    :cond_0
    invoke-static {p5}, Lcom/jo0sef/flow/Ui;->dp(F)I

    move-result p3

    invoke-static {p5}, Lcom/jo0sef/flow/Ui;->dp(F)I

    move-result p4

    invoke-static {p3, p4}, Lcom/jo0sef/flow/Ui;->lp(II)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object p3

    const/high16 p4, 0x40c00000    # 6.0f

    invoke-static {p4}, Lcom/jo0sef/flow/Ui;->dp(F)I

    move-result p4

    invoke-virtual {p3, p4}, Landroid/widget/LinearLayout$LayoutParams;->setMarginStart(I)V

    invoke-virtual {p1, p2, p3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 81
    new-instance p2, Lcom/jo0sef/flow/SettingsScreen$$ExternalSyntheticLambda68;

    invoke-direct {p2, p6}, Lcom/jo0sef/flow/SettingsScreen$$ExternalSyntheticLambda68;-><init>(Ljava/lang/Runnable;)V

    invoke-virtual {p1, p2}, Landroid/widget/LinearLayout;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    return-void
.end method

.method onShow()V
    .locals 0

    return-void
.end method

.method open(Ljava/lang/String;)V
    .locals 2

    .line 103
    :try_start_0
    new-instance v0, Landroid/content/Intent;

    const-string v1, "android.intent.action.VIEW"

    invoke-static {p1}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object p1

    invoke-direct {v0, v1, p1}, Landroid/content/Intent;-><init>(Ljava/lang/String;Landroid/net/Uri;)V

    const/high16 p1, 0x10000000

    invoke-virtual {v0, p1}, Landroid/content/Intent;->addFlags(I)Landroid/content/Intent;

    iget-object p1, p0, Lcom/jo0sef/flow/SettingsScreen;->a:Lcom/jo0sef/flow/MainActivity;

    invoke-virtual {p1, v0}, Lcom/jo0sef/flow/MainActivity;->startActivity(Landroid/content/Intent;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    :catch_0
    return-void
.end method

.method plain(Landroid/widget/LinearLayout;IILjava/lang/String;Ljava/lang/String;)V
    .locals 0

    .line 83
    invoke-virtual/range {p0 .. p5}, Lcom/jo0sef/flow/SettingsScreen;->rowBase(Landroid/widget/LinearLayout;IILjava/lang/String;Ljava/lang/String;)Landroid/widget/LinearLayout;

    return-void
.end method

.method player(Landroid/widget/LinearLayout;)V
    .locals 9

    const/4 v0, 0x0

    .line 249
    invoke-virtual {p0, p1, v0}, Lcom/jo0sef/flow/SettingsScreen;->card(Landroid/widget/LinearLayout;Ljava/lang/String;)Landroid/widget/LinearLayout;

    move-result-object v0

    const v3, 0x7f02001c

    const v4, -0xc8a1

    const-string v1, "Autoplay"

    const-string v2, "\u062a\u0634\u063a\u064a\u0644 \u062a\u0644\u0642\u0627\u0626\u064a"

    invoke-static {v1, v2}, Lcom/jo0sef/flow/S;->l(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    const-string v6, "autoplay"

    const/4 v7, 0x1

    const/4 v8, 0x0

    move-object v1, p0

    move-object v2, v0

    invoke-virtual/range {v1 .. v8}, Lcom/jo0sef/flow/SettingsScreen;->sw(Landroid/widget/LinearLayout;IILjava/lang/String;Ljava/lang/String;ZLjava/lang/Runnable;)V

    const v3, 0x7f02001d

    const v4, -0x40a50e

    const-string v1, "Loop"

    const-string v2, "\u062a\u0643\u0631\u0627\u0631"

    invoke-static {v1, v2}, Lcom/jo0sef/flow/S;->l(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    const-string v6, "loop"

    const/4 v7, 0x0

    move-object v1, p0

    move-object v2, v0

    invoke-virtual/range {v1 .. v8}, Lcom/jo0sef/flow/SettingsScreen;->sw(Landroid/widget/LinearLayout;IILjava/lang/String;Ljava/lang/String;ZLjava/lang/Runnable;)V

    .line 250
    sget-object v0, Lcom/jo0sef/flow/S;->sp:Landroid/content/SharedPreferences;

    const-string v1, "playspeed"

    const/high16 v2, 0x3f800000    # 1.0f

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences;->getFloat(Ljava/lang/String;F)F

    move-result v0

    const/4 v5, 0x5

    const/high16 v1, 0x3fc00000    # 1.5f

    cmpl-float v1, v0, v1

    if-gtz v1, :goto_1

    const/4 v5, 0x4

    const/high16 v1, 0x3fa00000    # 1.25f

    cmpl-float v1, v0, v1

    if-gtz v1, :goto_1

    const/4 v5, 0x3

    const/high16 v1, 0x3f800000    # 1.0f

    cmpl-float v1, v0, v1

    if-gtz v1, :goto_1

    const/4 v5, 0x2

    const/high16 v1, 0x3f400000    # 0.75f

    cmpl-float v1, v0, v1

    if-gtz v1, :goto_1

    const/4 v5, 0x1

    const/high16 v1, 0x3f000000    # 0.5f

    cmpl-float v1, v0, v1

    if-gtz v1, :goto_1

    const/4 v5, 0x0

    :goto_1
    const-string v0, "Default speed"

    const-string v1, "\u0627\u0644\u0633\u0631\u0639\u0629 \u0627\u0644\u0627\u0641\u062a\u0631\u0627\u0636\u064a\u0629"

    .line 251
    invoke-static {v0, v1}, Lcom/jo0sef/flow/S;->l(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    const/4 v0, 0x6

    new-array v4, v0, [Ljava/lang/String;

    const/4 v0, 0x0

    const-string v1, "0.5x"

    aput-object v1, v4, v0

    const/4 v0, 0x1

    const-string v1, "0.75x"

    aput-object v1, v4, v0

    const/4 v0, 0x2

    const-string v1, "1x"

    aput-object v1, v4, v0

    const/4 v0, 0x3

    const-string v1, "1.25x"

    aput-object v1, v4, v0

    const/4 v0, 0x4

    const-string v1, "1.5x"

    aput-object v1, v4, v0

    const/4 v0, 0x5

    const-string v1, "2x"

    aput-object v1, v4, v0


    new-instance v6, Lcom/jo0sef/flow/SettingsScreen$$ExternalSyntheticLambda4;

    invoke-direct {v6, p0}, Lcom/jo0sef/flow/SettingsScreen$$ExternalSyntheticLambda4;-><init>(Lcom/jo0sef/flow/SettingsScreen;)V

    move-object v1, p0

    move-object v2, p1

    invoke-virtual/range {v1 .. v6}, Lcom/jo0sef/flow/SettingsScreen;->seg(Landroid/widget/LinearLayout;Ljava/lang/String;[Ljava/lang/String;ILcom/jo0sef/flow/Ui$Pick;)V

    return-void
.end method

.method pop()V
    .locals 3

    .line 43
    iget-object v0, p0, Lcom/jo0sef/flow/SettingsScreen;->stack:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v1

    add-int/lit8 v1, v1, -0x1

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->remove(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/view/View;

    iget-object v1, p0, Lcom/jo0sef/flow/SettingsScreen;->builders:Ljava/util/ArrayList;

    invoke-virtual {v1}, Ljava/util/ArrayList;->size()I

    move-result v2

    add-int/lit8 v2, v2, -0x1

    invoke-virtual {v1, v2}, Ljava/util/ArrayList;->remove(I)Ljava/lang/Object;

    iget-object v1, p0, Lcom/jo0sef/flow/SettingsScreen;->host:Landroid/widget/FrameLayout;

    invoke-virtual {v1, v0}, Landroid/widget/FrameLayout;->removeView(Landroid/view/View;)V

    iget-object v0, p0, Lcom/jo0sef/flow/SettingsScreen;->stack:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v1

    add-int/lit8 v1, v1, -0x1

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/view/View;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/view/View;->setVisibility(I)V

    return-void
.end method

.method protection(Landroid/widget/LinearLayout;)V
    .locals 9

    const/4 v0, 0x0

    .line 213
    invoke-virtual {p0, p1, v0}, Lcom/jo0sef/flow/SettingsScreen;->card(Landroid/widget/LinearLayout;Ljava/lang/String;)Landroid/widget/LinearLayout;

    move-result-object v0

    const v3, 0x7f020014

    const v4, -0xcf2ea8

    const-string v1, "App lock"

    const-string v2, "\u0642\u0641\u0644 \u0627\u0644\u062a\u0637\u0628\u064a\u0642"

    .line 214
    invoke-static {v1, v2}, Lcom/jo0sef/flow/S;->l(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    const-string v6, "applock"

    const/4 v7, 0x0

    new-instance v8, Lcom/jo0sef/flow/SettingsScreen$$ExternalSyntheticLambda65;

    invoke-direct {v8}, Lcom/jo0sef/flow/SettingsScreen$$ExternalSyntheticLambda65;-><init>()V

    move-object v1, p0

    move-object v2, v0

    invoke-virtual/range {v1 .. v8}, Lcom/jo0sef/flow/SettingsScreen;->sw(Landroid/widget/LinearLayout;IILjava/lang/String;Ljava/lang/String;ZLjava/lang/Runnable;)V

    const v3, 0x7f02001d

    const/16 v4, -0x60f6

    const-string v1, "Lock when leaving the app"

    const-string v2, "\u0627\u0642\u0641\u0644 \u0644\u0645\u0627 \u0623\u062e\u0631\u062c \u0645\u0646 \u0627\u0644\u062a\u0637\u0628\u064a\u0642"

    .line 215
    invoke-static {v1, v2}, Lcom/jo0sef/flow/S;->l(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    const-string v6, "lockleave"

    const/4 v7, 0x1

    const/4 v8, 0x0

    move-object v1, p0

    move-object v2, v0

    invoke-virtual/range {v1 .. v8}, Lcom/jo0sef/flow/SettingsScreen;->sw(Landroid/widget/LinearLayout;IILjava/lang/String;Ljava/lang/String;ZLjava/lang/Runnable;)V

    const-string v0, "Uses your screen lock (PIN, pattern, password or fingerprint). Set one in Android settings first."

    const-string v1, "\u0628\u064a\u0633\u062a\u062e\u062f\u0645 \u0642\u0641\u0644 \u0627\u0644\u0634\u0627\u0634\u0629 \u0628\u062a\u0627\u0639\u0643 (PIN \u0623\u0648 \u0646\u0645\u0637 \u0623\u0648 \u0628\u0627\u0633\u0648\u0631\u062f \u0623\u0648 \u0628\u0635\u0645\u0629). \u0641\u0639\u0651\u0644 \u0648\u0627\u062d\u062f \u0645\u0646 \u0625\u0639\u062f\u0627\u062f\u0627\u062a \u0623\u0646\u062f\u0631\u0648\u064a\u062f \u0627\u0644\u0623\u0648\u0644."

    .line 216
    invoke-static {v0, v1}, Lcom/jo0sef/flow/S;->l(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, p1, v0}, Lcom/jo0sef/flow/SettingsScreen;->footer(Landroid/widget/LinearLayout;Ljava/lang/String;)V

    return-void
.end method

.method push(Ljava/lang/String;Lcom/jo0sef/flow/SettingsScreen$Fill;)V
    .locals 0

    .line 35
    invoke-virtual {p0, p1, p2}, Lcom/jo0sef/flow/SettingsScreen;->push2(Ljava/lang/String;Lcom/jo0sef/flow/SettingsScreen$Fill;)V

    return-void
.end method

.method push2(Ljava/lang/String;Lcom/jo0sef/flow/SettingsScreen$Fill;)V
    .locals 4

    const/4 v0, 0x1

    new-array v1, v0, [Ljava/lang/Runnable;

    .line 38
    new-instance v2, Lcom/jo0sef/flow/SettingsScreen$$ExternalSyntheticLambda34;

    invoke-direct {v2}, Lcom/jo0sef/flow/SettingsScreen$$ExternalSyntheticLambda34;-><init>()V

    const/4 v3, 0x0

    aput-object v2, v1, v3

    .line 39
    invoke-virtual {p0, p1, p2}, Lcom/jo0sef/flow/SettingsScreen;->make(Ljava/lang/String;Lcom/jo0sef/flow/SettingsScreen$Fill;)Landroid/view/View;

    move-result-object v1

    .line 40
    iget-object v2, p0, Lcom/jo0sef/flow/SettingsScreen;->stack:Ljava/util/ArrayList;

    invoke-virtual {v2}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v2

    if-nez v2, :cond_0

    iget-object v2, p0, Lcom/jo0sef/flow/SettingsScreen;->stack:Ljava/util/ArrayList;

    invoke-virtual {v2}, Ljava/util/ArrayList;->size()I

    move-result v3

    sub-int/2addr v3, v0

    invoke-virtual {v2, v3}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/view/View;

    const/16 v2, 0x8

    invoke-virtual {v0, v2}, Landroid/view/View;->setVisibility(I)V

    .line 41
    :cond_0
    iget-object v0, p0, Lcom/jo0sef/flow/SettingsScreen;->stack:Ljava/util/ArrayList;

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    iget-object v0, p0, Lcom/jo0sef/flow/SettingsScreen;->builders:Ljava/util/ArrayList;

    new-instance v2, Lcom/jo0sef/flow/SettingsScreen$$ExternalSyntheticLambda35;

    invoke-direct {v2, p0, p1, p2}, Lcom/jo0sef/flow/SettingsScreen$$ExternalSyntheticLambda35;-><init>(Lcom/jo0sef/flow/SettingsScreen;Ljava/lang/String;Lcom/jo0sef/flow/SettingsScreen$Fill;)V

    invoke-virtual {v0, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    iget-object p1, p0, Lcom/jo0sef/flow/SettingsScreen;->host:Landroid/widget/FrameLayout;

    new-instance p2, Landroid/widget/FrameLayout$LayoutParams;

    const/4 v0, -0x1

    invoke-direct {p2, v0, v0}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    invoke-virtual {p1, v1, p2}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    return-void
.end method

.method rebuildAll()V
    .locals 1

    .line 58
    iget-object v0, p0, Lcom/jo0sef/flow/SettingsScreen;->a:Lcom/jo0sef/flow/MainActivity;

    invoke-virtual {v0}, Lcom/jo0sef/flow/MainActivity;->rebuild()V

    return-void
.end method

.method refresh()V
    .locals 2

    .line 45
    iget-object v0, p0, Lcom/jo0sef/flow/SettingsScreen;->builders:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_0

    iget-object v0, p0, Lcom/jo0sef/flow/SettingsScreen;->builders:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v1

    add-int/lit8 v1, v1, -0x1

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Runnable;

    invoke-interface {v0}, Ljava/lang/Runnable;->run()V

    :cond_0
    return-void
.end method

.method refreshTop(Ljava/lang/String;Lcom/jo0sef/flow/SettingsScreen$Fill;)V
    .locals 3

    .line 44
    iget-object v0, p0, Lcom/jo0sef/flow/SettingsScreen;->stack:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v1

    add-int/lit8 v1, v1, -0x1

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/view/View;

    iget-object v1, p0, Lcom/jo0sef/flow/SettingsScreen;->host:Landroid/widget/FrameLayout;

    invoke-virtual {v1, v0}, Landroid/widget/FrameLayout;->indexOfChild(Landroid/view/View;)I

    move-result v1

    invoke-virtual {p0, p1, p2}, Lcom/jo0sef/flow/SettingsScreen;->make(Ljava/lang/String;Lcom/jo0sef/flow/SettingsScreen$Fill;)Landroid/view/View;

    move-result-object p1

    iget-object p2, p0, Lcom/jo0sef/flow/SettingsScreen;->host:Landroid/widget/FrameLayout;

    invoke-virtual {p2, v0}, Landroid/widget/FrameLayout;->removeView(Landroid/view/View;)V

    iget-object p2, p0, Lcom/jo0sef/flow/SettingsScreen;->host:Landroid/widget/FrameLayout;

    new-instance v0, Landroid/widget/FrameLayout$LayoutParams;

    const/4 v2, -0x1

    invoke-direct {v0, v2, v2}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    invoke-virtual {p2, p1, v1, v0}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;ILandroid/view/ViewGroup$LayoutParams;)V

    iget-object p2, p0, Lcom/jo0sef/flow/SettingsScreen;->stack:Ljava/util/ArrayList;

    invoke-virtual {p2}, Ljava/util/ArrayList;->size()I

    move-result v0

    add-int/lit8 v0, v0, -0x1

    invoke-virtual {p2, v0, p1}, Ljava/util/ArrayList;->set(ILjava/lang/Object;)Ljava/lang/Object;

    return-void
.end method

.method rootFill(Landroid/widget/LinearLayout;)V
    .locals 9

    .line 107
    invoke-virtual {p0, p1}, Lcom/jo0sef/flow/SettingsScreen;->brand(Landroid/widget/LinearLayout;)V

    const/4 v7, 0x0

    .line 108
    invoke-virtual {p0, p1, v7}, Lcom/jo0sef/flow/SettingsScreen;->card(Landroid/widget/LinearLayout;Ljava/lang/String;)Landroid/widget/LinearLayout;

    move-result-object v8

    const v2, 0x7f020012

    const v3, -0xf57b01

    const-string v0, "About"

    .line 109
    invoke-static {v0}, Lcom/jo0sef/flow/S;->t(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    const/4 v5, 0x0

    new-instance v6, Lcom/jo0sef/flow/SettingsScreen$$ExternalSyntheticLambda16;

    invoke-direct {v6, p0}, Lcom/jo0sef/flow/SettingsScreen$$ExternalSyntheticLambda16;-><init>(Lcom/jo0sef/flow/SettingsScreen;)V

    move-object v0, p0

    move-object v1, v8

    invoke-virtual/range {v0 .. v6}, Lcom/jo0sef/flow/SettingsScreen;->nav(Landroid/widget/LinearLayout;IILjava/lang/String;Ljava/lang/String;Ljava/lang/Runnable;)V

    const v2, 0x7f02000e

    const/16 v3, -0x60f6

    const-string v4, "FAQ"

    .line 110
    new-instance v6, Lcom/jo0sef/flow/SettingsScreen$$ExternalSyntheticLambda23;

    invoke-direct {v6, p0}, Lcom/jo0sef/flow/SettingsScreen$$ExternalSyntheticLambda23;-><init>(Lcom/jo0sef/flow/SettingsScreen;)V

    invoke-virtual/range {v0 .. v6}, Lcom/jo0sef/flow/SettingsScreen;->nav(Landroid/widget/LinearLayout;IILjava/lang/String;Ljava/lang/String;Ljava/lang/Runnable;)V

    const v2, 0x7f020026

    const v3, -0x9b2d01

    const-string v0, "Support & developer"

    const-string v1, "\u0627\u0644\u062f\u0639\u0645 \u0648\u0627\u0644\u0645\u0637\u0648\u0631"

    .line 111
    invoke-static {v0, v1}, Lcom/jo0sef/flow/S;->l(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    new-instance v6, Lcom/jo0sef/flow/SettingsScreen$$ExternalSyntheticLambda24;

    invoke-direct {v6, p0}, Lcom/jo0sef/flow/SettingsScreen$$ExternalSyntheticLambda24;-><init>(Lcom/jo0sef/flow/SettingsScreen;)V

    move-object v0, p0

    move-object v1, v8

    invoke-virtual/range {v0 .. v6}, Lcom/jo0sef/flow/SettingsScreen;->nav(Landroid/widget/LinearLayout;IILjava/lang/String;Ljava/lang/String;Ljava/lang/Runnable;)V

    .line 112
    invoke-virtual {p0, p1, v7}, Lcom/jo0sef/flow/SettingsScreen;->card(Landroid/widget/LinearLayout;Ljava/lang/String;)Landroid/widget/LinearLayout;

    move-result-object v8

    const v2, 0x7f020018

    const v3, -0xc8a1

    const-string v0, "Appearance & theme"

    const-string v1, "\u0627\u0644\u0634\u0643\u0644 \u0648\u0627\u0644\u062b\u064a\u0645"

    .line 113
    invoke-static {v0, v1}, Lcom/jo0sef/flow/S;->l(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    new-instance v6, Lcom/jo0sef/flow/SettingsScreen$$ExternalSyntheticLambda25;

    invoke-direct {v6, p0}, Lcom/jo0sef/flow/SettingsScreen$$ExternalSyntheticLambda25;-><init>(Lcom/jo0sef/flow/SettingsScreen;)V

    move-object v0, p0

    move-object v1, v8

    invoke-virtual/range {v0 .. v6}, Lcom/jo0sef/flow/SettingsScreen;->nav(Landroid/widget/LinearLayout;IILjava/lang/String;Ljava/lang/String;Ljava/lang/Runnable;)V

    const v2, 0x7f02000d

    const v3, -0xa1a31a

    const-string v0, "Language"

    .line 114
    invoke-static {v0}, Lcom/jo0sef/flow/S;->t(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-static {}, Lcom/jo0sef/flow/S;->isAr()Z

    move-result v0

    if-eqz v0, :cond_0

    const-string v0, "\u0627\u0644\u0639\u0631\u0628\u064a\u0629"

    goto :goto_0

    :cond_0
    const-string v0, "English"

    :goto_0
    move-object v5, v0

    new-instance v6, Lcom/jo0sef/flow/SettingsScreen$$ExternalSyntheticLambda26;

    invoke-direct {v6, p0}, Lcom/jo0sef/flow/SettingsScreen$$ExternalSyntheticLambda26;-><init>(Lcom/jo0sef/flow/SettingsScreen;)V

    move-object v0, p0

    move-object v1, v8

    invoke-virtual/range {v0 .. v6}, Lcom/jo0sef/flow/SettingsScreen;->nav(Landroid/widget/LinearLayout;IILjava/lang/String;Ljava/lang/String;Ljava/lang/Runnable;)V

    const v2, 0x7f02000f

    const/16 v3, -0x60f6

    const-string v0, "Home page"

    const-string v1, "\u0627\u0644\u0635\u0641\u062d\u0629 \u0627\u0644\u0631\u0626\u064a\u0633\u064a\u0629"

    .line 115
    invoke-static {v0, v1}, Lcom/jo0sef/flow/S;->l(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    const/4 v5, 0x0

    new-instance v6, Lcom/jo0sef/flow/SettingsScreen$$ExternalSyntheticLambda27;

    invoke-direct {v6, p0}, Lcom/jo0sef/flow/SettingsScreen$$ExternalSyntheticLambda27;-><init>(Lcom/jo0sef/flow/SettingsScreen;)V

    move-object v0, p0

    move-object v1, v8

    invoke-virtual/range {v0 .. v6}, Lcom/jo0sef/flow/SettingsScreen;->nav(Landroid/widget/LinearLayout;IILjava/lang/String;Ljava/lang/String;Ljava/lang/Runnable;)V

    const v2, 0x7f02000d

    const v3, -0xf57b01

    const-string v0, "Browser"

    .line 116
    invoke-static {v0}, Lcom/jo0sef/flow/S;->t(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    new-instance v6, Lcom/jo0sef/flow/SettingsScreen$$ExternalSyntheticLambda28;

    invoke-direct {v6, p0}, Lcom/jo0sef/flow/SettingsScreen$$ExternalSyntheticLambda28;-><init>(Lcom/jo0sef/flow/SettingsScreen;)V

    move-object v0, p0

    invoke-virtual/range {v0 .. v6}, Lcom/jo0sef/flow/SettingsScreen;->nav(Landroid/widget/LinearLayout;IILjava/lang/String;Ljava/lang/String;Ljava/lang/Runnable;)V

    .line 117
    invoke-virtual {p0, p1, v7}, Lcom/jo0sef/flow/SettingsScreen;->card(Landroid/widget/LinearLayout;Ljava/lang/String;)Landroid/widget/LinearLayout;

    move-result-object v8

    const v2, 0x7f020009

    const v3, -0xcf2ea8

    const-string v0, "Downloads"

    .line 118
    invoke-static {v0}, Lcom/jo0sef/flow/S;->t(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    new-instance v6, Lcom/jo0sef/flow/SettingsScreen$$ExternalSyntheticLambda29;

    invoke-direct {v6, p0}, Lcom/jo0sef/flow/SettingsScreen$$ExternalSyntheticLambda29;-><init>(Lcom/jo0sef/flow/SettingsScreen;)V

    move-object v0, p0

    move-object v1, v8

    invoke-virtual/range {v0 .. v6}, Lcom/jo0sef/flow/SettingsScreen;->nav(Landroid/widget/LinearLayout;IILjava/lang/String;Ljava/lang/String;Ljava/lang/Runnable;)V

    const v2, 0x7f02000a

    const/16 v3, -0x29f6

    const-string v0, "File settings"

    const-string v1, "\u0625\u0639\u062f\u0627\u062f\u0627\u062a \u0627\u0644\u0645\u0644\u0641\u0627\u062a"

    .line 119
    invoke-static {v0, v1}, Lcom/jo0sef/flow/S;->l(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    new-instance v6, Lcom/jo0sef/flow/SettingsScreen$$ExternalSyntheticLambda30;

    invoke-direct {v6, p0}, Lcom/jo0sef/flow/SettingsScreen$$ExternalSyntheticLambda30;-><init>(Lcom/jo0sef/flow/SettingsScreen;)V

    move-object v0, p0

    move-object v1, v8

    invoke-virtual/range {v0 .. v6}, Lcom/jo0sef/flow/SettingsScreen;->nav(Landroid/widget/LinearLayout;IILjava/lang/String;Ljava/lang/String;Ljava/lang/Runnable;)V

    const v2, 0x7f020023

    const v3, -0x9b2d01

    const-string v0, "Cloud storage"

    const-string v1, "\u0627\u0644\u062a\u062e\u0632\u064a\u0646 \u0627\u0644\u0633\u062d\u0627\u0628\u064a"

    .line 120
    invoke-static {v0, v1}, Lcom/jo0sef/flow/S;->l(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    new-instance v6, Lcom/jo0sef/flow/SettingsScreen$$ExternalSyntheticLambda31;

    invoke-direct {v6, p0}, Lcom/jo0sef/flow/SettingsScreen$$ExternalSyntheticLambda31;-><init>(Lcom/jo0sef/flow/SettingsScreen;)V

    move-object v0, p0

    move-object v1, v8

    invoke-virtual/range {v0 .. v6}, Lcom/jo0sef/flow/SettingsScreen;->nav(Landroid/widget/LinearLayout;IILjava/lang/String;Ljava/lang/String;Ljava/lang/Runnable;)V

    const v2, 0x7f020014

    const v3, -0xcf2ea8

    const-string v0, "Protection"

    const-string v1, "\u0627\u0644\u062d\u0645\u0627\u064a\u0629"

    .line 121
    invoke-static {v0, v1}, Lcom/jo0sef/flow/S;->l(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    sget-object v0, Lcom/jo0sef/flow/S;->sp:Landroid/content/SharedPreferences;

    const-string v1, "applock"

    const/4 v5, 0x0

    invoke-interface {v0, v1, v5}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v0

    if-eqz v0, :cond_1

    const-string v0, "On"

    const-string v1, "\u0634\u063a\u0627\u0644"

    goto :goto_1

    :cond_1
    const-string v0, "Off"

    const-string v1, "\u0645\u0642\u0641\u0648\u0644"

    :goto_1
    invoke-static {v0, v1}, Lcom/jo0sef/flow/S;->l(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    move-object v5, v0

    new-instance v6, Lcom/jo0sef/flow/SettingsScreen$$ExternalSyntheticLambda17;

    invoke-direct {v6, p0}, Lcom/jo0sef/flow/SettingsScreen$$ExternalSyntheticLambda17;-><init>(Lcom/jo0sef/flow/SettingsScreen;)V

    move-object v0, p0

    move-object v1, v8

    invoke-virtual/range {v0 .. v6}, Lcom/jo0sef/flow/SettingsScreen;->nav(Landroid/widget/LinearLayout;IILjava/lang/String;Ljava/lang/String;Ljava/lang/Runnable;)V

    const v2, 0x7f02001c

    const v3, -0x40a50e

    const-string v0, "Player settings"

    const-string v1, "\u0625\u0639\u062f\u0627\u062f\u0627\u062a \u0627\u0644\u0645\u0634\u063a\u0651\u0644"

    .line 122
    invoke-static {v0, v1}, Lcom/jo0sef/flow/S;->l(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    const/4 v5, 0x0

    new-instance v6, Lcom/jo0sef/flow/SettingsScreen$$ExternalSyntheticLambda18;

    invoke-direct {v6, p0}, Lcom/jo0sef/flow/SettingsScreen$$ExternalSyntheticLambda18;-><init>(Lcom/jo0sef/flow/SettingsScreen;)V

    move-object v0, p0

    move-object v1, v8

    invoke-virtual/range {v0 .. v6}, Lcom/jo0sef/flow/SettingsScreen;->nav(Landroid/widget/LinearLayout;IILjava/lang/String;Ljava/lang/String;Ljava/lang/Runnable;)V

    .line 123
    invoke-virtual {p0, p1, v7}, Lcom/jo0sef/flow/SettingsScreen;->card(Landroid/widget/LinearLayout;Ljava/lang/String;)Landroid/widget/LinearLayout;

    move-result-object v8

    const v2, 0x7f020008

    const v3, -0x71716d

    const-string v0, "Legal"

    const-string v1, "\u0642\u0627\u0646\u0648\u0646\u064a"

    .line 124
    invoke-static {v0, v1}, Lcom/jo0sef/flow/S;->l(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    new-instance v6, Lcom/jo0sef/flow/SettingsScreen$$ExternalSyntheticLambda19;

    invoke-direct {v6, p0}, Lcom/jo0sef/flow/SettingsScreen$$ExternalSyntheticLambda19;-><init>(Lcom/jo0sef/flow/SettingsScreen;)V

    move-object v0, p0

    move-object v1, v8

    invoke-virtual/range {v0 .. v6}, Lcom/jo0sef/flow/SettingsScreen;->nav(Landroid/widget/LinearLayout;IILjava/lang/String;Ljava/lang/String;Ljava/lang/Runnable;)V

    const v2, 0x7f020023

    const v3, -0x5d7ba2

    const-string v0, "Storage"

    const-string v1, "\u0627\u0644\u062a\u062e\u0632\u064a\u0646"

    .line 125
    invoke-static {v0, v1}, Lcom/jo0sef/flow/S;->l(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    new-instance v6, Lcom/jo0sef/flow/SettingsScreen$$ExternalSyntheticLambda20;

    invoke-direct {v6, p0}, Lcom/jo0sef/flow/SettingsScreen$$ExternalSyntheticLambda20;-><init>(Lcom/jo0sef/flow/SettingsScreen;)V

    move-object v0, p0

    move-object v1, v8

    invoke-virtual/range {v0 .. v6}, Lcom/jo0sef/flow/SettingsScreen;->nav(Landroid/widget/LinearLayout;IILjava/lang/String;Ljava/lang/String;Ljava/lang/Runnable;)V

    .line 126
    invoke-virtual {p0, p1, v7}, Lcom/jo0sef/flow/SettingsScreen;->card(Landroid/widget/LinearLayout;Ljava/lang/String;)Landroid/widget/LinearLayout;

    move-result-object v0

    .line 127
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Clear temp files"

    const-string v3, "\u0645\u0633\u062d \u0627\u0644\u0645\u0644\u0641\u0627\u062a \u0627\u0644\u0645\u0624\u0642\u062a\u0629"

    invoke-static {v2, v3}, Lcom/jo0sef/flow/S;->l(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, "  ("

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {}, Lcom/jo0sef/flow/S;->tempDir()Ljava/io/File;

    move-result-object v2

    invoke-static {v2}, Lcom/jo0sef/flow/S;->dirSize(Ljava/io/File;)J

    move-result-wide v2

    invoke-static {v2, v3}, Lcom/jo0sef/flow/S;->size(J)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, ")"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    new-instance v2, Lcom/jo0sef/flow/SettingsScreen$$ExternalSyntheticLambda21;

    invoke-direct {v2, p0}, Lcom/jo0sef/flow/SettingsScreen$$ExternalSyntheticLambda21;-><init>(Lcom/jo0sef/flow/SettingsScreen;)V

    invoke-virtual {p0, v0, v1, v2}, Lcom/jo0sef/flow/SettingsScreen;->danger(Landroid/widget/LinearLayout;Ljava/lang/String;Ljava/lang/Runnable;)V

    const-string v1, "Clear download history"

    const-string v2, "\u0645\u0633\u062d \u0633\u062c\u0644 \u0627\u0644\u062a\u0646\u0632\u064a\u0644\u0627\u062a"

    .line 128
    invoke-static {v1, v2}, Lcom/jo0sef/flow/S;->l(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    new-instance v2, Lcom/jo0sef/flow/SettingsScreen$$ExternalSyntheticLambda22;

    invoke-direct {v2, p0}, Lcom/jo0sef/flow/SettingsScreen$$ExternalSyntheticLambda22;-><init>(Lcom/jo0sef/flow/SettingsScreen;)V

    invoke-virtual {p0, v0, v1, v2}, Lcom/jo0sef/flow/SettingsScreen;->danger(Landroid/widget/LinearLayout;Ljava/lang/String;Ljava/lang/Runnable;)V

    return-void
.end method

.method rowBase(Landroid/widget/LinearLayout;IILjava/lang/String;Ljava/lang/String;)Landroid/widget/LinearLayout;
    .locals 15

    move-object v0, p0

    move/from16 v1, p2

    move/from16 v2, p3

    move-object/from16 v3, p5

    .line 68
    invoke-virtual/range {p1 .. p1}, Landroid/widget/LinearLayout;->getChildCount()I

    move-result v4

    if-lez v4, :cond_0

    invoke-virtual/range {p0 .. p1}, Lcom/jo0sef/flow/SettingsScreen;->divider(Landroid/widget/LinearLayout;)V

    .line 69
    :cond_0
    new-instance v4, Landroid/widget/LinearLayout;

    iget-object v5, v0, Lcom/jo0sef/flow/SettingsScreen;->a:Lcom/jo0sef/flow/MainActivity;

    invoke-direct {v4, v5}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/16 v5, 0x10

    invoke-virtual {v4, v5}, Landroid/widget/LinearLayout;->setGravity(I)V

    const/high16 v5, 0x41600000    # 14.0f

    invoke-static {v5}, Lcom/jo0sef/flow/Ui;->dp(F)I

    move-result v6

    const/high16 v7, 0x41200000    # 10.0f

    invoke-static {v7}, Lcom/jo0sef/flow/Ui;->dp(F)I

    move-result v8

    invoke-static {v5}, Lcom/jo0sef/flow/Ui;->dp(F)I

    move-result v9

    invoke-static {v7}, Lcom/jo0sef/flow/Ui;->dp(F)I

    move-result v7

    invoke-virtual {v4, v6, v8, v9, v7}, Landroid/widget/LinearLayout;->setPaddingRelative(IIII)V

    const/high16 v6, 0x42500000    # 52.0f

    invoke-static {v6}, Lcom/jo0sef/flow/Ui;->dp(F)I

    move-result v6

    invoke-virtual {v4, v6}, Landroid/widget/LinearLayout;->setMinimumHeight(I)V

    const/4 v6, -0x1

    const/high16 v7, 0x41000000    # 8.0f

    const/4 v8, 0x1

    if-eqz v1, :cond_1

    .line 71
    new-instance v9, Landroid/widget/FrameLayout;

    iget-object v10, v0, Lcom/jo0sef/flow/SettingsScreen;->a:Lcom/jo0sef/flow/MainActivity;

    invoke-direct {v9, v10}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;)V

    new-instance v10, Landroid/graphics/drawable/GradientDrawable;

    sget-object v11, Landroid/graphics/drawable/GradientDrawable$Orientation;->TL_BR:Landroid/graphics/drawable/GradientDrawable$Orientation;

    const v12, 0x3e6147ae    # 0.22f

    invoke-static {v2, v12}, Lcom/jo0sef/flow/Ui;->lighten(IF)I

    move-result v12

    filled-new-array {v12, v2}, [I

    move-result-object v12

    invoke-direct {v10, v11, v12}, Landroid/graphics/drawable/GradientDrawable;-><init>(Landroid/graphics/drawable/GradientDrawable$Orientation;[I)V

    invoke-static {v7}, Lcom/jo0sef/flow/Ui;->dp(F)I

    move-result v11

    int-to-float v11, v11

    invoke-virtual {v10, v11}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V

    const v11, 0x3f19999a    # 0.6f

    invoke-static {v11}, Lcom/jo0sef/flow/Ui;->dp(F)I

    move-result v11

    invoke-static {v8, v11}, Ljava/lang/Math;->max(II)I

    move-result v11

    const v12, 0x33ffffff

    invoke-virtual {v10, v11, v12}, Landroid/graphics/drawable/GradientDrawable;->setStroke(II)V

    invoke-virtual {v9, v10}, Landroid/widget/FrameLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    iget-object v10, v0, Lcom/jo0sef/flow/SettingsScreen;->a:Lcom/jo0sef/flow/MainActivity;

    const/high16 v11, 0x41980000    # 19.0f

    invoke-static {v10, v1, v11, v6}, Lcom/jo0sef/flow/Ui;->icon(Landroid/content/Context;IFI)Landroid/widget/ImageView;

    move-result-object v10

    new-instance v12, Landroid/widget/FrameLayout$LayoutParams;

    invoke-static {v11}, Lcom/jo0sef/flow/Ui;->dp(F)I

    move-result v13

    invoke-static {v11}, Lcom/jo0sef/flow/Ui;->dp(F)I

    move-result v11

    const/16 v14, 0x11

    invoke-direct {v12, v13, v11, v14}, Landroid/widget/FrameLayout$LayoutParams;-><init>(III)V

    invoke-virtual {v9, v10, v12}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    const/high16 v10, 0x41f00000    # 30.0f

    .line 72
    invoke-static {v10}, Lcom/jo0sef/flow/Ui;->dp(F)I

    move-result v11

    invoke-static {v10}, Lcom/jo0sef/flow/Ui;->dp(F)I

    move-result v10

    invoke-static {v11, v10}, Lcom/jo0sef/flow/Ui;->lp(II)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v10

    invoke-static {v5}, Lcom/jo0sef/flow/Ui;->dp(F)I

    move-result v11

    invoke-virtual {v10, v11}, Landroid/widget/LinearLayout$LayoutParams;->setMarginEnd(I)V

    invoke-virtual {v4, v9, v10}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 74
    :cond_1
    iget-object v9, v0, Lcom/jo0sef/flow/SettingsScreen;->a:Lcom/jo0sef/flow/MainActivity;

    if-nez v2, :cond_2

    if-nez v1, :cond_2

    const v1, -0xbac6

    goto :goto_0

    :cond_2
    invoke-static {}, Lcom/jo0sef/flow/S;->text()I

    move-result v1

    :goto_0
    const/high16 v2, 0x41800000    # 16.0f

    move-object/from16 v10, p4

    invoke-static {v9, v10, v2, v8, v1}, Lcom/jo0sef/flow/Ui;->tv(Landroid/content/Context;Ljava/lang/String;FZI)Landroid/widget/TextView;

    move-result-object v1

    const/high16 v2, 0x3f800000    # 1.0f

    invoke-static {v2}, Lcom/jo0sef/flow/Ui;->lpw(F)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v2

    invoke-virtual {v4, v1, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    const/4 v1, -0x2

    if-eqz v3, :cond_3

    .line 75
    iget-object v2, v0, Lcom/jo0sef/flow/SettingsScreen;->a:Lcom/jo0sef/flow/MainActivity;

    const/4 v9, 0x0

    invoke-static {}, Lcom/jo0sef/flow/S;->sub()I

    move-result v10

    invoke-static {v2, v3, v5, v9, v10}, Lcom/jo0sef/flow/Ui;->tv(Landroid/content/Context;Ljava/lang/String;FZI)Landroid/widget/TextView;

    move-result-object v2

    invoke-virtual {v2, v8}, Landroid/widget/TextView;->setMaxLines(I)V

    sget-object v3, Landroid/text/TextUtils$TruncateAt;->END:Landroid/text/TextUtils$TruncateAt;

    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setEllipsize(Landroid/text/TextUtils$TruncateAt;)V

    const/high16 v3, 0x432a0000    # 170.0f

    invoke-static {v3}, Lcom/jo0sef/flow/Ui;->dp(F)I

    move-result v3

    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setMaxWidth(I)V

    invoke-static {v1, v1}, Lcom/jo0sef/flow/Ui;->lp(II)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v3

    invoke-static {v7}, Lcom/jo0sef/flow/Ui;->dp(F)I

    move-result v5

    invoke-virtual {v3, v5}, Landroid/widget/LinearLayout$LayoutParams;->setMarginStart(I)V

    invoke-virtual {v4, v2, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 76
    :cond_3
    invoke-static {v6, v1}, Lcom/jo0sef/flow/Ui;->lp(II)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v1

    move-object/from16 v2, p1

    invoke-virtual {v2, v4, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    return-object v4
.end method

.method seg(Landroid/widget/LinearLayout;Ljava/lang/String;[Ljava/lang/String;ILcom/jo0sef/flow/Ui$Pick;)V
    .locals 9

    const/4 v0, 0x0

    .line 93
    invoke-virtual {p0, p1, v0}, Lcom/jo0sef/flow/SettingsScreen;->card(Landroid/widget/LinearLayout;Ljava/lang/String;)Landroid/widget/LinearLayout;

    move-result-object p1

    const/high16 v0, 0x41800000    # 16.0f

    invoke-static {v0}, Lcom/jo0sef/flow/Ui;->dp(F)I

    move-result v1

    const/high16 v2, 0x41600000    # 14.0f

    invoke-static {v2}, Lcom/jo0sef/flow/Ui;->dp(F)I

    move-result v3

    invoke-static {v0}, Lcom/jo0sef/flow/Ui;->dp(F)I

    move-result v4

    invoke-static {v0}, Lcom/jo0sef/flow/Ui;->dp(F)I

    move-result v5

    invoke-virtual {p1, v1, v3, v4, v5}, Landroid/widget/LinearLayout;->setPaddingRelative(IIII)V

    .line 94
    iget-object v1, p0, Lcom/jo0sef/flow/SettingsScreen;->a:Lcom/jo0sef/flow/MainActivity;

    const/4 v3, 0x1

    invoke-static {v1, p2, v0, v3}, Lcom/jo0sef/flow/Ui;->tv(Landroid/content/Context;Ljava/lang/String;FZ)Landroid/widget/TextView;

    move-result-object p2

    const/4 v0, -0x2

    invoke-static {v0, v0}, Lcom/jo0sef/flow/Ui;->lp(II)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v1

    invoke-virtual {p1, p2, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 95
    new-instance p2, Landroid/widget/LinearLayout;

    iget-object v1, p0, Lcom/jo0sef/flow/SettingsScreen;->a:Lcom/jo0sef/flow/MainActivity;

    invoke-direct {p2, v1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/high16 v1, 0x40400000    # 3.0f

    invoke-static {v1}, Lcom/jo0sef/flow/Ui;->dp(F)I

    move-result v4

    invoke-static {v1}, Lcom/jo0sef/flow/Ui;->dp(F)I

    move-result v5

    invoke-static {v1}, Lcom/jo0sef/flow/Ui;->dp(F)I

    move-result v6

    invoke-static {v1}, Lcom/jo0sef/flow/Ui;->dp(F)I

    move-result v1

    invoke-virtual {p2, v4, v5, v6, v1}, Landroid/widget/LinearLayout;->setPaddingRelative(IIII)V

    invoke-static {}, Lcom/jo0sef/flow/S;->light()Z

    move-result v1

    if-eqz v1, :cond_0

    const/high16 v1, 0x14000000

    goto :goto_0

    :cond_0
    const/high16 v1, 0x26000000

    :goto_0
    const/high16 v4, 0x41400000    # 12.0f

    invoke-static {v1, v4}, Lcom/jo0sef/flow/Ui;->rect(IF)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v1

    invoke-virtual {p2, v1}, Landroid/widget/LinearLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    const/4 v1, 0x0

    move v5, v1

    .line 96
    :goto_1
    array-length v6, p3

    const/4 v7, -0x1

    if-ge v5, v6, :cond_3

    .line 97
    iget-object v6, p0, Lcom/jo0sef/flow/SettingsScreen;->a:Lcom/jo0sef/flow/MainActivity;

    aget-object v8, p3, v5

    if-ne v5, p4, :cond_1

    goto :goto_2

    :cond_1
    invoke-static {}, Lcom/jo0sef/flow/S;->text()I

    move-result v7

    :goto_2
    invoke-static {v6, v8, v2, v3, v7}, Lcom/jo0sef/flow/Ui;->tv(Landroid/content/Context;Ljava/lang/String;FZI)Landroid/widget/TextView;

    move-result-object v6

    const/16 v7, 0x11

    invoke-virtual {v6, v7}, Landroid/widget/TextView;->setGravity(I)V

    const/high16 v7, 0x41000000    # 8.0f

    invoke-static {v7}, Lcom/jo0sef/flow/Ui;->dp(F)I

    move-result v8

    invoke-static {v7}, Lcom/jo0sef/flow/Ui;->dp(F)I

    move-result v7

    invoke-virtual {v6, v1, v8, v1, v7}, Landroid/widget/TextView;->setPaddingRelative(IIII)V

    if-ne v5, p4, :cond_2

    .line 98
    invoke-static {}, Lcom/jo0sef/flow/S;->accent()I

    move-result v7

    const/high16 v8, 0x41100000    # 9.0f

    invoke-static {v7, v8}, Lcom/jo0sef/flow/Ui;->rect(IF)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v7

    invoke-virtual {v6, v7}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    :cond_2
    new-instance v7, Lcom/jo0sef/flow/SettingsScreen$$ExternalSyntheticLambda63;

    invoke-direct {v7, p5, v5}, Lcom/jo0sef/flow/SettingsScreen$$ExternalSyntheticLambda63;-><init>(Lcom/jo0sef/flow/Ui$Pick;I)V

    invoke-virtual {v6, v7}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    new-instance v7, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v8, 0x3f800000    # 1.0f

    invoke-direct {v7, v1, v0, v8}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {p2, v6, v7}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    add-int/lit8 v5, v5, 0x1

    goto :goto_1

    .line 100
    :cond_3
    invoke-static {v7, v0}, Lcom/jo0sef/flow/Ui;->lp(II)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object p3

    const/4 p4, 0x0

    invoke-static {p3, p4, v4, p4, p4}, Lcom/jo0sef/flow/Ui;->margins(Landroid/widget/LinearLayout$LayoutParams;FFFF)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object p3

    invoke-virtual {p1, p2, p3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    return-void
.end method

.method storage(Landroid/widget/LinearLayout;)V
    .locals 10

    const/4 v0, 0x0

    .line 255
    invoke-virtual {p0, p1, v0}, Lcom/jo0sef/flow/SettingsScreen;->card(Landroid/widget/LinearLayout;Ljava/lang/String;)Landroid/widget/LinearLayout;

    move-result-object p1

    .line 256
    invoke-static {}, Lcom/jo0sef/flow/S;->docs()Ljava/io/File;

    move-result-object v0

    invoke-static {}, Lcom/jo0sef/flow/S;->trashDir()Ljava/io/File;

    move-result-object v1

    .line 257
    invoke-static {v0}, Lcom/jo0sef/flow/S;->dirSize(Ljava/io/File;)J

    move-result-wide v2

    invoke-static {v1}, Lcom/jo0sef/flow/S;->dirSize(Ljava/io/File;)J

    move-result-wide v7

    cmp-long v1, v2, v7

    if-ltz v1, :cond_0

    sub-long/2addr v2, v7

    :cond_0
    const v4, 0x7f020023

    const v5, -0xf57b01

    const-string v1, "All Flow files"

    const-string v6, "\u0643\u0644 \u0645\u0644\u0641\u0627\u062a \u0641\u0644\u0648"

    .line 258
    invoke-static {v1, v6}, Lcom/jo0sef/flow/S;->l(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    invoke-static {v2, v3}, Lcom/jo0sef/flow/S;->size(J)Ljava/lang/String;

    move-result-object v9

    move-object v1, p0

    move-object v2, p1

    move v3, v4

    move v4, v5

    move-object v5, v6

    move-object v6, v9

    invoke-virtual/range {v1 .. v6}, Lcom/jo0sef/flow/SettingsScreen;->plain(Landroid/widget/LinearLayout;IILjava/lang/String;Ljava/lang/String;)V

    const v3, 0x7f020025

    const v4, -0xbac6

    const-string v1, "Trash"

    .line 259
    invoke-static {v1}, Lcom/jo0sef/flow/S;->t(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    invoke-static {v7, v8}, Lcom/jo0sef/flow/S;->size(J)Ljava/lang/String;

    move-result-object v6

    move-object v1, p0

    invoke-virtual/range {v1 .. v6}, Lcom/jo0sef/flow/SettingsScreen;->plain(Landroid/widget/LinearLayout;IILjava/lang/String;Ljava/lang/String;)V

    const v3, 0x7f020012

    const v4, -0x71716d

    const-string v1, "Free on device"

    const-string v2, "\u0627\u0644\u0645\u062a\u0627\u062d \u0639\u0644\u0649 \u0627\u0644\u062c\u0647\u0627\u0632"

    .line 260
    invoke-static {v1, v2}, Lcom/jo0sef/flow/S;->l(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v0}, Ljava/io/File;->getUsableSpace()J

    move-result-wide v0

    invoke-static {v0, v1}, Lcom/jo0sef/flow/S;->size(J)Ljava/lang/String;

    move-result-object v6

    move-object v1, p0

    move-object v2, p1

    invoke-virtual/range {v1 .. v6}, Lcom/jo0sef/flow/SettingsScreen;->plain(Landroid/widget/LinearLayout;IILjava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method support(Landroid/widget/LinearLayout;)V
    .locals 10

    const/4 v8, 0x0

    .line 164
    invoke-virtual {p0, p1, v8}, Lcom/jo0sef/flow/SettingsScreen;->card(Landroid/widget/LinearLayout;Ljava/lang/String;)Landroid/widget/LinearLayout;

    move-result-object v0

    const/high16 v1, 0x41800000    # 16.0f

    invoke-static {v1}, Lcom/jo0sef/flow/Ui;->dp(F)I

    move-result v2

    invoke-static {v1}, Lcom/jo0sef/flow/Ui;->dp(F)I

    move-result v3

    invoke-static {v1}, Lcom/jo0sef/flow/Ui;->dp(F)I

    move-result v4

    invoke-static {v1}, Lcom/jo0sef/flow/Ui;->dp(F)I

    move-result v1

    invoke-virtual {v0, v2, v3, v4, v1}, Landroid/widget/LinearLayout;->setPaddingRelative(IIII)V

    iget-object v1, p0, Lcom/jo0sef/flow/SettingsScreen;->a:Lcom/jo0sef/flow/MainActivity;

    const-string v2, "Developer"

    invoke-static {v2}, Lcom/jo0sef/flow/S;->t(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    const/4 v3, 0x0

    invoke-static {}, Lcom/jo0sef/flow/S;->sub()I

    move-result v4

    const/high16 v5, 0x41400000    # 12.0f

    invoke-static {v1, v2, v5, v3, v4}, Lcom/jo0sef/flow/Ui;->tv(Landroid/content/Context;Ljava/lang/String;FZI)Landroid/widget/TextView;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    iget-object v1, p0, Lcom/jo0sef/flow/SettingsScreen;->a:Lcom/jo0sef/flow/MainActivity;

    const-string v2, "Youssef elbaheriy"

    const/high16 v3, 0x41b00000    # 22.0f

    const/4 v4, 0x1

    invoke-static {v1, v2, v3, v4}, Lcom/jo0sef/flow/Ui;->tv(Landroid/content/Context;Ljava/lang/String;FZ)Landroid/widget/TextView;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    const-string v0, "\u0627\u062f\u0639\u0645\u0646\u064a"

    .line 165
    invoke-virtual {p0, p1, v0}, Lcom/jo0sef/flow/SettingsScreen;->card(Landroid/widget/LinearLayout;Ljava/lang/String;)Landroid/widget/LinearLayout;

    move-result-object v9

    .line 166
    :try_start_0
    invoke-virtual {p1}, Landroid/widget/LinearLayout;->getChildCount()I

    move-result v0

    add-int/lit8 v0, v0, -0x2

    invoke-virtual {p1, v0}, Landroid/widget/LinearLayout;->getChildAt(I)Landroid/view/View;

    move-result-object v0

    invoke-virtual {v0, v4}, Landroid/view/View;->setLayoutDirection(I)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 167
    :catchall_0
    invoke-virtual {v9, v4}, Landroid/widget/LinearLayout;->setLayoutDirection(I)V

    .line 168
    new-instance v0, Landroid/widget/ImageView;

    iget-object v1, p0, Lcom/jo0sef/flow/SettingsScreen;->a:Lcom/jo0sef/flow/MainActivity;

    invoke-direct {v0, v1}, Landroid/widget/ImageView;-><init>(Landroid/content/Context;)V

    const v1, 0x7f020028

    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setImageResource(I)V

    sget-object v1, Landroid/widget/ImageView$ScaleType;->FIT_CENTER:Landroid/widget/ImageView$ScaleType;

    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setScaleType(Landroid/widget/ImageView$ScaleType;)V

    invoke-virtual {v0, v4}, Landroid/widget/ImageView;->setAdjustViewBounds(Z)V

    const/4 v1, -0x1

    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setBackgroundColor(I)V

    const/high16 v1, 0x41000000    # 8.0f

    invoke-static {v1}, Lcom/jo0sef/flow/Ui;->dp(F)I

    move-result v2

    invoke-static {v1}, Lcom/jo0sef/flow/Ui;->dp(F)I

    move-result v3

    invoke-static {v1}, Lcom/jo0sef/flow/Ui;->dp(F)I

    move-result v5

    invoke-static {v1}, Lcom/jo0sef/flow/Ui;->dp(F)I

    move-result v6

    invoke-virtual {v0, v2, v3, v5, v6}, Landroid/widget/ImageView;->setPadding(IIII)V

    .line 169
    new-instance v2, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v3, 0x435c0000    # 220.0f

    invoke-static {v3}, Lcom/jo0sef/flow/Ui;->dp(F)I

    move-result v3

    const/high16 v5, 0x436c0000    # 236.0f

    invoke-static {v5}, Lcom/jo0sef/flow/Ui;->dp(F)I

    move-result v5

    invoke-direct {v2, v3, v5}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    iput v4, v2, Landroid/widget/LinearLayout$LayoutParams;->gravity:I

    const/high16 v3, 0x41600000    # 14.0f

    invoke-static {v3}, Lcom/jo0sef/flow/Ui;->dp(F)I

    move-result v3

    iput v3, v2, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    invoke-static {v1}, Lcom/jo0sef/flow/Ui;->dp(F)I

    move-result v1

    iput v1, v2, Landroid/widget/LinearLayout$LayoutParams;->bottomMargin:I

    invoke-virtual {v9, v0, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    const v2, 0x7f020011

    const v3, -0x84c01c

    const-string v4, "InstaPay"

    const-string v5, "\u0627\u0641\u062a\u062d \u0627\u0644\u0644\u064a\u0646\u0643"

    .line 170
    new-instance v6, Lcom/jo0sef/flow/SettingsScreen$$ExternalSyntheticLambda8;

    invoke-direct {v6, p0}, Lcom/jo0sef/flow/SettingsScreen$$ExternalSyntheticLambda8;-><init>(Lcom/jo0sef/flow/SettingsScreen;)V

    move-object v0, p0

    move-object v1, v9

    invoke-virtual/range {v0 .. v6}, Lcom/jo0sef/flow/SettingsScreen;->nav(Landroid/widget/LinearLayout;IILjava/lang/String;Ljava/lang/String;Ljava/lang/Runnable;)V

    const v2, 0x7f020019

    const-string v4, "\u0639\u0646\u0648\u0627\u0646 \u0625\u0646\u0633\u062a\u0627 \u0628\u0627\u064a"

    const-string v5, "\u0646\u0633\u062e"

    .line 171
    new-instance v6, Lcom/jo0sef/flow/SettingsScreen$$ExternalSyntheticLambda9;

    invoke-direct {v6, p0}, Lcom/jo0sef/flow/SettingsScreen$$ExternalSyntheticLambda9;-><init>(Lcom/jo0sef/flow/SettingsScreen;)V

    invoke-virtual/range {v0 .. v6}, Lcom/jo0sef/flow/SettingsScreen;->nav(Landroid/widget/LinearLayout;IILjava/lang/String;Ljava/lang/String;Ljava/lang/Runnable;)V

    const v3, -0x1ddce6

    const-string v4, "\u0627\u062a\u0635\u0627\u0644\u0627\u062a \u0643\u0627\u0634"

    const-string v5, "\u0646\u0633\u062e \u0627\u0644\u0631\u0642\u0645"

    .line 172
    new-instance v6, Lcom/jo0sef/flow/SettingsScreen$$ExternalSyntheticLambda10;

    invoke-direct {v6, p0}, Lcom/jo0sef/flow/SettingsScreen$$ExternalSyntheticLambda10;-><init>(Lcom/jo0sef/flow/SettingsScreen;)V

    invoke-virtual/range {v0 .. v6}, Lcom/jo0sef/flow/SettingsScreen;->nav(Landroid/widget/LinearLayout;IILjava/lang/String;Ljava/lang/String;Ljava/lang/Runnable;)V

    .line 173
    invoke-virtual {p0, p1, v8}, Lcom/jo0sef/flow/SettingsScreen;->card(Landroid/widget/LinearLayout;Ljava/lang/String;)Landroid/widget/LinearLayout;

    move-result-object v7

    const v2, 0x7f020026

    const v3, -0xe7880e

    const-string v4, "Facebook"

    const/4 v5, 0x0

    .line 174
    new-instance v6, Lcom/jo0sef/flow/SettingsScreen$$ExternalSyntheticLambda11;

    invoke-direct {v6, p0}, Lcom/jo0sef/flow/SettingsScreen$$ExternalSyntheticLambda11;-><init>(Lcom/jo0sef/flow/SettingsScreen;)V

    move-object v1, v7

    invoke-virtual/range {v0 .. v6}, Lcom/jo0sef/flow/SettingsScreen;->nav(Landroid/widget/LinearLayout;IILjava/lang/String;Ljava/lang/String;Ljava/lang/Runnable;)V

    const v2, 0x7f020010

    const v3, -0x1ecf94

    const-string v4, "Instagram"

    .line 175
    new-instance v6, Lcom/jo0sef/flow/SettingsScreen$$ExternalSyntheticLambda12;

    invoke-direct {v6, p0}, Lcom/jo0sef/flow/SettingsScreen$$ExternalSyntheticLambda12;-><init>(Lcom/jo0sef/flow/SettingsScreen;)V

    invoke-virtual/range {v0 .. v6}, Lcom/jo0sef/flow/SettingsScreen;->nav(Landroid/widget/LinearLayout;IILjava/lang/String;Ljava/lang/String;Ljava/lang/Runnable;)V

    const v2, 0x7f020019

    const v3, -0xda2c9a

    const-string v4, "WhatsApp"

    const-string v0, "Copy username"

    const-string v1, "\u0646\u0633\u062e \u0627\u0644\u064a\u0648\u0632\u0631"

    .line 176
    invoke-static {v0, v1}, Lcom/jo0sef/flow/S;->l(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    new-instance v6, Lcom/jo0sef/flow/SettingsScreen$$ExternalSyntheticLambda13;

    invoke-direct {v6, p0}, Lcom/jo0sef/flow/SettingsScreen$$ExternalSyntheticLambda13;-><init>(Lcom/jo0sef/flow/SettingsScreen;)V

    move-object v0, p0

    move-object v1, v7

    invoke-virtual/range {v0 .. v6}, Lcom/jo0sef/flow/SettingsScreen;->nav(Landroid/widget/LinearLayout;IILjava/lang/String;Ljava/lang/String;Ljava/lang/Runnable;)V

    const v2, 0x7f020024

    const v3, -0x71716d

    const-string v4, "GitHub"

    const/4 v5, 0x0

    .line 177
    new-instance v6, Lcom/jo0sef/flow/SettingsScreen$$ExternalSyntheticLambda14;

    invoke-direct {v6, p0}, Lcom/jo0sef/flow/SettingsScreen$$ExternalSyntheticLambda14;-><init>(Lcom/jo0sef/flow/SettingsScreen;)V

    invoke-virtual/range {v0 .. v6}, Lcom/jo0sef/flow/SettingsScreen;->nav(Landroid/widget/LinearLayout;IILjava/lang/String;Ljava/lang/String;Ljava/lang/Runnable;)V

    return-void
.end method

.method sw(Landroid/widget/LinearLayout;IILjava/lang/String;Ljava/lang/String;ZLjava/lang/Runnable;)V
    .locals 6

    const/4 v5, 0x0

    move-object v0, p0

    move-object v1, p1

    move v2, p2

    move v3, p3

    move-object v4, p4

    .line 87
    invoke-virtual/range {v0 .. v5}, Lcom/jo0sef/flow/SettingsScreen;->rowBase(Landroid/widget/LinearLayout;IILjava/lang/String;Ljava/lang/String;)Landroid/widget/LinearLayout;

    move-result-object p1

    new-instance p2, Lcom/jo0sef/flow/Ui$Sw;

    iget-object p3, p0, Lcom/jo0sef/flow/SettingsScreen;->a:Lcom/jo0sef/flow/MainActivity;

    sget-object p4, Lcom/jo0sef/flow/S;->sp:Landroid/content/SharedPreferences;

    invoke-interface {p4, p5, p6}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result p4

    new-instance p6, Lcom/jo0sef/flow/SettingsScreen$$ExternalSyntheticLambda64;

    invoke-direct {p6, p5, p7}, Lcom/jo0sef/flow/SettingsScreen$$ExternalSyntheticLambda64;-><init>(Ljava/lang/String;Ljava/lang/Runnable;)V

    invoke-direct {p2, p3, p4, p6}, Lcom/jo0sef/flow/Ui$Sw;-><init>(Landroid/content/Context;ZLcom/jo0sef/flow/Ui$Sw$Ch;)V

    invoke-virtual {p1, p2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    return-void
.end method

.method text(Landroid/widget/LinearLayout;Ljava/lang/String;)V
    .locals 5

    const/4 v0, 0x0

    .line 102
    invoke-virtual {p0, p1, v0}, Lcom/jo0sef/flow/SettingsScreen;->card(Landroid/widget/LinearLayout;Ljava/lang/String;)Landroid/widget/LinearLayout;

    move-result-object p1

    const/high16 v0, 0x41800000    # 16.0f

    invoke-static {v0}, Lcom/jo0sef/flow/Ui;->dp(F)I

    move-result v1

    const/high16 v2, 0x41600000    # 14.0f

    invoke-static {v2}, Lcom/jo0sef/flow/Ui;->dp(F)I

    move-result v3

    invoke-static {v0}, Lcom/jo0sef/flow/Ui;->dp(F)I

    move-result v0

    invoke-static {v2}, Lcom/jo0sef/flow/Ui;->dp(F)I

    move-result v4

    invoke-virtual {p1, v1, v3, v0, v4}, Landroid/widget/LinearLayout;->setPaddingRelative(IIII)V

    iget-object v0, p0, Lcom/jo0sef/flow/SettingsScreen;->a:Lcom/jo0sef/flow/MainActivity;

    const/4 v1, 0x0

    invoke-static {}, Lcom/jo0sef/flow/S;->sub()I

    move-result v3

    invoke-static {v0, p2, v2, v1, v3}, Lcom/jo0sef/flow/Ui;->tv(Landroid/content/Context;Ljava/lang/String;FZI)Landroid/widget/TextView;

    move-result-object p2

    const/4 v0, 0x0

    const v1, 0x3f933333    # 1.15f

    invoke-virtual {p2, v0, v1}, Landroid/widget/TextView;->setLineSpacing(FF)V

    invoke-virtual {p1, p2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    return-void
.end method

.method updateNow()V
    .locals 3

    .line 239
    iget-object v0, p0, Lcom/jo0sef/flow/SettingsScreen;->a:Lcom/jo0sef/flow/MainActivity;

    const-string v1, "Checking for updates..."

    const-string v2, "\u0628\u0634\u0648\u0641 \u0627\u0644\u062a\u062d\u062f\u064a\u062b\u0627\u062a..."

    invoke-static {v1, v2}, Lcom/jo0sef/flow/S;->l(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/jo0sef/flow/Ui;->busy(Landroid/content/Context;Ljava/lang/String;)Landroid/app/AlertDialog;

    move-result-object v0

    new-instance v1, Lcom/jo0sef/flow/SettingsScreen$$ExternalSyntheticLambda7;

    invoke-direct {v1, p0, v0}, Lcom/jo0sef/flow/SettingsScreen$$ExternalSyntheticLambda7;-><init>(Lcom/jo0sef/flow/SettingsScreen;Landroid/app/AlertDialog;)V

    invoke-static {v1}, Lcom/jo0sef/flow/Engine;->update(Lcom/jo0sef/flow/Engine$Done;)V

    return-void
.end method
