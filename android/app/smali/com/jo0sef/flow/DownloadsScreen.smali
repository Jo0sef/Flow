.class Lcom/jo0sef/flow/DownloadsScreen;
.super Lcom/jo0sef/flow/Screen;
.source "Screens.java"


# instance fields
.field ad:Lcom/jo0sef/flow/Adp;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/jo0sef/flow/Adp<",
            "Lcom/jo0sef/flow/Job;",
            ">;"
        }
    .end annotation
.end field

.field empty:Landroid/widget/LinearLayout;

.field listener:Ljava/lang/Runnable;

.field lv:Landroid/widget/ListView;

.field shown:Z

.field ticker:Ljava/lang/Runnable;


# direct methods
.method constructor <init>(Lcom/jo0sef/flow/MainActivity;)V
    .locals 0

    .line 150
    invoke-direct {p0, p1}, Lcom/jo0sef/flow/Screen;-><init>(Lcom/jo0sef/flow/MainActivity;)V

    return-void
.end method

.method static synthetic lambda$row$2(Landroid/view/View;Landroid/widget/FrameLayout;F)V
    .locals 2

    .line 201
    invoke-virtual {p0}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v0

    const/high16 v1, 0x40a00000    # 5.0f

    invoke-static {v1}, Lcom/jo0sef/flow/Ui;->dp(F)I

    move-result v1

    invoke-virtual {p1}, Landroid/widget/FrameLayout;->getWidth()I

    move-result p1

    int-to-float p1, p1

    mul-float/2addr p1, p2

    float-to-int p1, p1

    invoke-static {v1, p1}, Ljava/lang/Math;->max(II)I

    move-result p1

    iput p1, v0, Landroid/view/ViewGroup$LayoutParams;->width:I

    invoke-virtual {p0, v0}, Landroid/view/View;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    return-void
.end method

.method static synthetic lambda$row$3(Lcom/jo0sef/flow/Job;Landroid/view/View;)V
    .locals 0

    .line 205
    invoke-static {p0}, Lcom/jo0sef/flow/Mgr;->cancel(Lcom/jo0sef/flow/Job;)V

    return-void
.end method

.method static synthetic lambda$row$4(Lcom/jo0sef/flow/Job;Landroid/view/View;)V
    .locals 0

    .line 206
    invoke-static {p0}, Lcom/jo0sef/flow/Mgr;->retry(Lcom/jo0sef/flow/Job;)V

    return-void
.end method


# virtual methods
.method build()Landroid/view/View;
    .locals 17

    move-object/from16 v0, p0

    .line 152
    new-instance v1, Landroid/widget/FrameLayout;

    iget-object v2, v0, Lcom/jo0sef/flow/DownloadsScreen;->a:Lcom/jo0sef/flow/MainActivity;

    invoke-direct {v1, v2}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;)V

    .line 153
    new-instance v2, Landroid/widget/LinearLayout;

    iget-object v3, v0, Lcom/jo0sef/flow/DownloadsScreen;->a:Lcom/jo0sef/flow/MainActivity;

    invoke-direct {v2, v3}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/4 v3, 0x1

    invoke-virtual {v2, v3}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 154
    new-instance v4, Landroid/widget/LinearLayout;

    iget-object v5, v0, Lcom/jo0sef/flow/DownloadsScreen;->a:Lcom/jo0sef/flow/MainActivity;

    invoke-direct {v4, v5}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/16 v5, 0x10

    invoke-virtual {v4, v5}, Landroid/widget/LinearLayout;->setGravity(I)V

    const/high16 v5, 0x41a00000    # 20.0f

    invoke-static {v5}, Lcom/jo0sef/flow/Ui;->dp(F)I

    move-result v5

    const/high16 v6, 0x41600000    # 14.0f

    invoke-static {v6}, Lcom/jo0sef/flow/Ui;->dp(F)I

    move-result v7

    const/high16 v8, 0x41400000    # 12.0f

    invoke-static {v8}, Lcom/jo0sef/flow/Ui;->dp(F)I

    move-result v9

    const/high16 v10, 0x41000000    # 8.0f

    invoke-static {v10}, Lcom/jo0sef/flow/Ui;->dp(F)I

    move-result v11

    invoke-virtual {v4, v5, v7, v9, v11}, Landroid/widget/LinearLayout;->setPaddingRelative(IIII)V

    const-string v5, "Downloads"

    .line 155
    invoke-static {v5}, Lcom/jo0sef/flow/S;->t(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v0, v5}, Lcom/jo0sef/flow/DownloadsScreen;->header(Ljava/lang/String;)Landroid/widget/TextView;

    move-result-object v5

    const/high16 v7, 0x3f800000    # 1.0f

    invoke-static {v7}, Lcom/jo0sef/flow/Ui;->lpw(F)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v7

    invoke-virtual {v4, v5, v7}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 156
    iget-object v11, v0, Lcom/jo0sef/flow/DownloadsScreen;->a:Lcom/jo0sef/flow/MainActivity;

    const v12, 0x7f020002

    const/high16 v13, 0x42300000    # 44.0f

    const/high16 v14, 0x41c00000    # 24.0f

    invoke-static {}, Lcom/jo0sef/flow/S;->accent()I

    move-result v15

    new-instance v5, Lcom/jo0sef/flow/DownloadsScreen$$ExternalSyntheticLambda8;

    invoke-direct {v5, v0}, Lcom/jo0sef/flow/DownloadsScreen$$ExternalSyntheticLambda8;-><init>(Lcom/jo0sef/flow/DownloadsScreen;)V

    move-object/from16 v16, v5

    invoke-static/range {v11 .. v16}, Lcom/jo0sef/flow/Ui;->iconBtn(Landroid/content/Context;IFFILandroid/view/View$OnClickListener;)Landroid/widget/ImageView;

    move-result-object v5

    invoke-virtual {v4, v5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 157
    invoke-virtual {v2, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 158
    new-instance v4, Landroid/widget/ListView;

    iget-object v5, v0, Lcom/jo0sef/flow/DownloadsScreen;->a:Lcom/jo0sef/flow/MainActivity;

    invoke-direct {v4, v5}, Landroid/widget/ListView;-><init>(Landroid/content/Context;)V

    iput-object v4, v0, Lcom/jo0sef/flow/DownloadsScreen;->lv:Landroid/widget/ListView;

    const/4 v5, 0x0

    invoke-virtual {v4, v5}, Landroid/widget/ListView;->setDivider(Landroid/graphics/drawable/Drawable;)V

    iget-object v4, v0, Lcom/jo0sef/flow/DownloadsScreen;->lv:Landroid/widget/ListView;

    const v5, 0x106000d

    invoke-virtual {v4, v5}, Landroid/widget/ListView;->setSelector(I)V

    iget-object v4, v0, Lcom/jo0sef/flow/DownloadsScreen;->lv:Landroid/widget/ListView;

    const/4 v5, 0x0

    invoke-virtual {v4, v5}, Landroid/widget/ListView;->setClipToPadding(Z)V

    iget-object v4, v0, Lcom/jo0sef/flow/DownloadsScreen;->lv:Landroid/widget/ListView;

    const/high16 v7, 0x41800000    # 16.0f

    invoke-static {v7}, Lcom/jo0sef/flow/Ui;->dp(F)I

    move-result v9

    invoke-static {v7}, Lcom/jo0sef/flow/Ui;->dp(F)I

    move-result v7

    invoke-static {v10}, Lcom/jo0sef/flow/Ui;->dp(F)I

    move-result v10

    invoke-virtual {v4, v9, v5, v7, v10}, Landroid/widget/ListView;->setPaddingRelative(IIII)V

    iget-object v4, v0, Lcom/jo0sef/flow/DownloadsScreen;->lv:Landroid/widget/ListView;

    const/4 v7, 0x2

    invoke-virtual {v4, v7}, Landroid/widget/ListView;->setOverScrollMode(I)V

    .line 159
    new-instance v4, Lcom/jo0sef/flow/Adp;

    new-instance v7, Lcom/jo0sef/flow/DownloadsScreen$$ExternalSyntheticLambda9;

    invoke-direct {v7, v0}, Lcom/jo0sef/flow/DownloadsScreen$$ExternalSyntheticLambda9;-><init>(Lcom/jo0sef/flow/DownloadsScreen;)V

    invoke-direct {v4, v7}, Lcom/jo0sef/flow/Adp;-><init>(Lcom/jo0sef/flow/Adp$Fn;)V

    iput-object v4, v0, Lcom/jo0sef/flow/DownloadsScreen;->ad:Lcom/jo0sef/flow/Adp;

    iget-object v7, v0, Lcom/jo0sef/flow/DownloadsScreen;->lv:Landroid/widget/ListView;

    invoke-virtual {v7, v4}, Landroid/widget/ListView;->setAdapter(Landroid/widget/ListAdapter;)V

    new-instance v4, Lcom/jo0sef/flow/Pull;

    iget-object v7, v0, Lcom/jo0sef/flow/DownloadsScreen;->lv:Landroid/widget/ListView;

    new-instance v9, Lcom/jo0sef/flow/DownloadsScreen$$ExternalSyntheticLambda10;

    invoke-direct {v9, v0}, Lcom/jo0sef/flow/DownloadsScreen$$ExternalSyntheticLambda10;-><init>(Lcom/jo0sef/flow/DownloadsScreen;)V

    invoke-direct {v4, v7, v9}, Lcom/jo0sef/flow/Pull;-><init>(Landroid/widget/ListView;Ljava/lang/Runnable;)V

    new-instance v7, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v9, -0x1

    invoke-direct {v7, v9, v9}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v2, v4, v7}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 160
    new-instance v7, Landroid/widget/FrameLayout$LayoutParams;

    invoke-direct {v7, v9, v9}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v1, v2, v7}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 161
    new-instance v2, Landroid/widget/LinearLayout;

    iget-object v7, v0, Lcom/jo0sef/flow/DownloadsScreen;->a:Lcom/jo0sef/flow/MainActivity;

    invoke-direct {v2, v7}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    iput-object v2, v0, Lcom/jo0sef/flow/DownloadsScreen;->empty:Landroid/widget/LinearLayout;

    invoke-virtual {v2, v3}, Landroid/widget/LinearLayout;->setOrientation(I)V

    iget-object v2, v0, Lcom/jo0sef/flow/DownloadsScreen;->empty:Landroid/widget/LinearLayout;

    const/16 v7, 0x11

    invoke-virtual {v2, v7}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 162
    iget-object v2, v0, Lcom/jo0sef/flow/DownloadsScreen;->empty:Landroid/widget/LinearLayout;

    iget-object v7, v0, Lcom/jo0sef/flow/DownloadsScreen;->a:Lcom/jo0sef/flow/MainActivity;

    invoke-static {}, Lcom/jo0sef/flow/S;->text()I

    move-result v10

    const v11, 0x3eb33333    # 0.35f

    invoke-static {v10, v11}, Lcom/jo0sef/flow/S;->alpha(IF)I

    move-result v10

    const v11, 0x7f020009

    const/high16 v12, 0x42800000    # 64.0f

    invoke-static {v7, v11, v12, v10}, Lcom/jo0sef/flow/Ui;->icon(Landroid/content/Context;IFI)Landroid/widget/ImageView;

    move-result-object v7

    invoke-virtual {v2, v7}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    iget-object v2, v0, Lcom/jo0sef/flow/DownloadsScreen;->a:Lcom/jo0sef/flow/MainActivity;

    const-string v7, "No downloads yet"

    invoke-static {v7}, Lcom/jo0sef/flow/S;->t(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    const/high16 v10, 0x41900000    # 18.0f

    invoke-static {v2, v7, v10, v3}, Lcom/jo0sef/flow/Ui;->tv(Landroid/content/Context;Ljava/lang/String;FZ)Landroid/widget/TextView;

    move-result-object v2

    invoke-static {v8}, Lcom/jo0sef/flow/Ui;->dp(F)I

    move-result v3

    invoke-virtual {v2, v5, v3, v5, v5}, Landroid/widget/TextView;->setPaddingRelative(IIII)V

    iget-object v3, v0, Lcom/jo0sef/flow/DownloadsScreen;->empty:Landroid/widget/LinearLayout;

    invoke-static {v2}, Lcom/jo0sef/flow/Ui;->ctr(Landroid/widget/TextView;)Landroid/widget/TextView;

    move-result-object v2

    const/4 v7, -0x2

    invoke-static {v9, v7}, Lcom/jo0sef/flow/Ui;->lp(II)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v8

    invoke-virtual {v3, v2, v8}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 163
    iget-object v2, v0, Lcom/jo0sef/flow/DownloadsScreen;->a:Lcom/jo0sef/flow/MainActivity;

    const-string v3, "Add a link in the Add tab."

    const-string v8, "\u0636\u064a\u0641 \u0631\u0627\u0628\u0637 \u0645\u0646 \u062a\u0628\u0648\u064a\u0628 \u0625\u0636\u0627\u0641\u0629."

    invoke-static {v3, v8}, Lcom/jo0sef/flow/S;->l(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-static {}, Lcom/jo0sef/flow/S;->sub()I

    move-result v8

    invoke-static {v2, v3, v6, v5, v8}, Lcom/jo0sef/flow/Ui;->tv(Landroid/content/Context;Ljava/lang/String;FZI)Landroid/widget/TextView;

    move-result-object v2

    const/high16 v3, 0x41f00000    # 30.0f

    invoke-static {v3}, Lcom/jo0sef/flow/Ui;->dp(F)I

    move-result v6

    const/high16 v8, 0x40800000    # 4.0f

    invoke-static {v8}, Lcom/jo0sef/flow/Ui;->dp(F)I

    move-result v8

    invoke-static {v3}, Lcom/jo0sef/flow/Ui;->dp(F)I

    move-result v3

    invoke-virtual {v2, v6, v8, v3, v5}, Landroid/widget/TextView;->setPaddingRelative(IIII)V

    iget-object v3, v0, Lcom/jo0sef/flow/DownloadsScreen;->empty:Landroid/widget/LinearLayout;

    invoke-static {v2}, Lcom/jo0sef/flow/Ui;->ctr(Landroid/widget/TextView;)Landroid/widget/TextView;

    move-result-object v2

    invoke-static {v9, v7}, Lcom/jo0sef/flow/Ui;->lp(II)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v5

    invoke-virtual {v3, v2, v5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 164
    iget-object v2, v0, Lcom/jo0sef/flow/DownloadsScreen;->empty:Landroid/widget/LinearLayout;

    new-instance v3, Landroid/widget/FrameLayout$LayoutParams;

    invoke-direct {v3, v9, v9}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v1, v2, v3}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    iget-object v2, v0, Lcom/jo0sef/flow/DownloadsScreen;->empty:Landroid/widget/LinearLayout;

    invoke-virtual {v4, v2}, Lcom/jo0sef/flow/Pull;->follow(Landroid/view/View;)Lcom/jo0sef/flow/Pull;

    .line 165
    new-instance v2, Lcom/jo0sef/flow/DownloadsScreen$$ExternalSyntheticLambda10;

    invoke-direct {v2, v0}, Lcom/jo0sef/flow/DownloadsScreen$$ExternalSyntheticLambda10;-><init>(Lcom/jo0sef/flow/DownloadsScreen;)V

    iput-object v2, v0, Lcom/jo0sef/flow/DownloadsScreen;->listener:Ljava/lang/Runnable;

    sget-object v2, Lcom/jo0sef/flow/Mgr;->listeners:Ljava/util/List;

    iget-object v3, v0, Lcom/jo0sef/flow/DownloadsScreen;->listener:Ljava/lang/Runnable;

    invoke-interface {v2, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 166
    invoke-virtual/range {p0 .. p0}, Lcom/jo0sef/flow/DownloadsScreen;->refresh()V

    return-object v1
.end method

.method synthetic lambda$build$0$com-jo0sef-flow-DownloadsScreen()V
    .locals 5

    .line 156
    sget-object v0, Lcom/jo0sef/flow/Mgr;->jobs:Ljava/util/List;

    monitor-enter v0

    :try_start_0
    sget-object v1, Lcom/jo0sef/flow/Mgr;->jobs:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v1

    add-int/lit8 v1, v1, -0x1

    :goto_0
    if-ltz v1, :cond_2

    sget-object v2, Lcom/jo0sef/flow/Mgr;->jobs:Ljava/util/List;

    invoke-interface {v2, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/jo0sef/flow/Job;

    iget v3, v2, Lcom/jo0sef/flow/Job;->state:I

    const/4 v4, 0x2

    if-eq v3, v4, :cond_0

    iget v3, v2, Lcom/jo0sef/flow/Job;->state:I

    const/4 v4, 0x4

    if-eq v3, v4, :cond_0

    iget v2, v2, Lcom/jo0sef/flow/Job;->state:I

    const/4 v3, 0x3

    if-ne v2, v3, :cond_1

    :cond_0
    sget-object v2, Lcom/jo0sef/flow/Mgr;->jobs:Ljava/util/List;

    invoke-interface {v2, v1}, Ljava/util/List;->remove(I)Ljava/lang/Object;

    :cond_1
    add-int/lit8 v1, v1, -0x1

    goto :goto_0

    :cond_2
    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    invoke-static {}, Lcom/jo0sef/flow/Mgr;->persist()V

    invoke-virtual {p0}, Lcom/jo0sef/flow/DownloadsScreen;->refresh()V

    return-void

    :catchall_0
    move-exception v1

    :try_start_1
    monitor-exit v0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw v1
.end method

.method synthetic lambda$build$1$com-jo0sef-flow-DownloadsScreen(Landroid/view/View;)V
    .locals 4

    .line 156
    iget-object p1, p0, Lcom/jo0sef/flow/DownloadsScreen;->a:Lcom/jo0sef/flow/MainActivity;

    const-string v0, "Clear finished downloads?"

    const-string v1, "\u062a\u0645\u0633\u062d \u0627\u0644\u062a\u0646\u0632\u064a\u0644\u0627\u062a \u0627\u0644\u0645\u0646\u062a\u0647\u064a\u0629\u061f"

    invoke-static {v0, v1}, Lcom/jo0sef/flow/S;->l(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const-string v1, "This removes finished, failed and cancelled items from this list. Your files stay in My Files."

    const-string v2, "\u062f\u0647 \u0628\u064a\u0634\u064a\u0644 \u0627\u0644\u0645\u0646\u062a\u0647\u064a \u0648\u0627\u0644\u0641\u0627\u0634\u0644 \u0648\u0627\u0644\u0645\u0644\u063a\u064a \u0645\u0646 \u0627\u0644\u0642\u0627\u064a\u0645\u0629. \u0645\u0644\u0641\u0627\u062a\u0643 \u0641\u0627\u0636\u0644\u0629 \u0641\u064a \u0645\u0644\u0641\u0627\u062a\u064a."

    invoke-static {v1, v2}, Lcom/jo0sef/flow/S;->l(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    const-string v2, "Clear"

    const-string v3, "\u0627\u0645\u0633\u062d"

    invoke-static {v2, v3}, Lcom/jo0sef/flow/S;->l(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    new-instance v3, Lcom/jo0sef/flow/DownloadsScreen$$ExternalSyntheticLambda1;

    invoke-direct {v3, p0}, Lcom/jo0sef/flow/DownloadsScreen$$ExternalSyntheticLambda1;-><init>(Lcom/jo0sef/flow/DownloadsScreen;)V

    invoke-static {p1, v0, v1, v2, v3}, Lcom/jo0sef/flow/Ui;->confirm(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/Runnable;)V

    return-void
.end method

.method synthetic lambda$menu$7$com-jo0sef-flow-DownloadsScreen(Ljava/io/File;Lcom/jo0sef/flow/Job;I)V
    .locals 1

    .line 0
    if-nez p3, :cond_0

    .line 215
    iget-object p2, p0, Lcom/jo0sef/flow/DownloadsScreen;->a:Lcom/jo0sef/flow/MainActivity;

    invoke-static {p2, p1}, Lcom/jo0sef/flow/Actions;->open(Landroid/content/Context;Ljava/io/File;)V

    goto :goto_0

    :cond_0
    const/4 v0, 0x1

    if-ne p3, v0, :cond_1

    iget-object p2, p0, Lcom/jo0sef/flow/DownloadsScreen;->a:Lcom/jo0sef/flow/MainActivity;

    invoke-static {p2, p1}, Lcom/jo0sef/flow/Actions;->share(Landroid/content/Context;Ljava/io/File;)V

    goto :goto_0

    :cond_1
    const/4 v0, 0x2

    if-ne p3, v0, :cond_2

    iget-object p2, p0, Lcom/jo0sef/flow/DownloadsScreen;->a:Lcom/jo0sef/flow/MainActivity;

    invoke-static {p2, p1}, Lcom/jo0sef/flow/ToolsFix;->saveDevice(Landroid/content/Context;Ljava/io/File;)V

    goto :goto_0

    :cond_2
    const/4 v0, 0x3

    if-ne p3, v0, :cond_3

    .line 216
    iget-object p2, p0, Lcom/jo0sef/flow/DownloadsScreen;->a:Lcom/jo0sef/flow/MainActivity;

    invoke-virtual {p1}, Ljava/io/File;->getParentFile()Ljava/io/File;

    move-result-object p1

    invoke-virtual {p2, p1}, Lcom/jo0sef/flow/MainActivity;->showInFiles(Ljava/io/File;)V

    goto :goto_0

    .line 217
    :cond_3
    sget-object p1, Lcom/jo0sef/flow/Mgr;->jobs:Ljava/util/List;

    monitor-enter p1

    :try_start_0
    sget-object p3, Lcom/jo0sef/flow/Mgr;->jobs:Ljava/util/List;

    invoke-interface {p3, p2}, Ljava/util/List;->remove(Ljava/lang/Object;)Z

    monitor-exit p1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    invoke-static {}, Lcom/jo0sef/flow/Mgr;->persist()V

    invoke-virtual {p0}, Lcom/jo0sef/flow/DownloadsScreen;->refresh()V

    :goto_0
    return-void

    :catchall_0
    move-exception p2

    :try_start_1
    monitor-exit p1
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw p2
.end method

.method synthetic lambda$row$5$com-jo0sef-flow-DownloadsScreen(Lcom/jo0sef/flow/Job;Landroid/view/View;)V
    .locals 0

    .line 207
    invoke-virtual {p0, p1}, Lcom/jo0sef/flow/DownloadsScreen;->menu(Lcom/jo0sef/flow/Job;)V

    return-void
.end method

.method synthetic lambda$row$6$com-jo0sef-flow-DownloadsScreen(Lcom/jo0sef/flow/Job;Landroid/view/View;)V
    .locals 1

    invoke-static {p0, p1}, Lcom/jo0sef/flow/SelectTools;->dlClick(Lcom/jo0sef/flow/DownloadsScreen;Lcom/jo0sef/flow/Job;)Z

    move-result v0

    if-eqz v0, :cond_0

    return-void

    .line 208
    :cond_0
    iget p2, p1, Lcom/jo0sef/flow/Job;->state:I

    const/4 v0, 0x2

    if-ne p2, v0, :cond_1

    iget-object p2, p1, Lcom/jo0sef/flow/Job;->path:Ljava/lang/String;

    if-eqz p2, :cond_1

    new-instance p2, Ljava/io/File;

    iget-object v0, p1, Lcom/jo0sef/flow/Job;->path:Ljava/lang/String;

    invoke-direct {p2, v0}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    invoke-virtual {p2}, Ljava/io/File;->exists()Z

    move-result p2

    if-eqz p2, :cond_1

    iget-object p2, p0, Lcom/jo0sef/flow/DownloadsScreen;->a:Lcom/jo0sef/flow/MainActivity;

    new-instance v0, Ljava/io/File;

    iget-object p1, p1, Lcom/jo0sef/flow/Job;->path:Ljava/lang/String;

    invoke-direct {v0, p1}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    invoke-static {p2, v0}, Lcom/jo0sef/flow/Actions;->open(Landroid/content/Context;Ljava/io/File;)V

    :cond_1
    return-void
.end method

.method menu(Lcom/jo0sef/flow/Job;)V
    .locals 8

    .line 213
    new-instance v0, Ljava/io/File;

    iget-object v1, p1, Lcom/jo0sef/flow/Job;->path:Ljava/lang/String;

    if-nez v1, :cond_0

    const-string v1, ""

    goto :goto_0

    :cond_0
    iget-object v1, p1, Lcom/jo0sef/flow/Job;->path:Ljava/lang/String;

    :goto_0
    invoke-direct {v0, v1}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 214
    iget-object v1, p0, Lcom/jo0sef/flow/DownloadsScreen;->a:Lcom/jo0sef/flow/MainActivity;

    iget-object v2, p1, Lcom/jo0sef/flow/Job;->name:Ljava/lang/String;

    invoke-static {v2}, Lcom/jo0sef/flow/S;->cleanTitle(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    const-string v3, "Open"

    invoke-static {v3}, Lcom/jo0sef/flow/S;->t(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    const-string v4, "Share"

    invoke-static {v4}, Lcom/jo0sef/flow/S;->t(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    const-string v5, "Save to device"

    invoke-static {v5}, Lcom/jo0sef/flow/S;->t(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    const-string v6, "Show in Files"

    invoke-static {v6}, Lcom/jo0sef/flow/S;->t(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    const-string v7, "Remove from list"

    invoke-static {v7}, Lcom/jo0sef/flow/S;->t(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    filled-new-array {v3, v4, v5, v6, v7}, [Ljava/lang/String;

    move-result-object v3

    new-instance v4, Lcom/jo0sef/flow/DownloadsScreen$$ExternalSyntheticLambda0;

    invoke-direct {v4, p0, v0, p1}, Lcom/jo0sef/flow/DownloadsScreen$$ExternalSyntheticLambda0;-><init>(Lcom/jo0sef/flow/DownloadsScreen;Ljava/io/File;Lcom/jo0sef/flow/Job;)V

    invoke-static {v1, v2, v3, v4}, Lcom/jo0sef/flow/Ui;->choose(Landroid/content/Context;Ljava/lang/String;[Ljava/lang/String;Lcom/jo0sef/flow/Ui$Pick;)V

    return-void
.end method

.method onHide()V
    .locals 1

    const/4 v0, 0x0

    .line 169
    iput-boolean v0, p0, Lcom/jo0sef/flow/DownloadsScreen;->shown:Z

    return-void
.end method

.method onShow()V
    .locals 1

    const/4 v0, 0x1

    .line 168
    iput-boolean v0, p0, Lcom/jo0sef/flow/DownloadsScreen;->shown:Z

    invoke-virtual {p0}, Lcom/jo0sef/flow/DownloadsScreen;->refresh()V

    invoke-virtual {p0}, Lcom/jo0sef/flow/DownloadsScreen;->tick()V

    return-void
.end method

.method refresh()V
    .locals 5

    .line 172
    sget-object v0, Lcom/jo0sef/flow/Mgr;->jobs:Ljava/util/List;

    monitor-enter v0

    :try_start_0
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    sget-object v2, Lcom/jo0sef/flow/Mgr;->jobs:Ljava/util/List;

    invoke-interface {v2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :cond_0
    :goto_0
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_1

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/jo0sef/flow/Job;

    iget-boolean v4, v3, Lcom/jo0sef/flow/Job;->hidden:Z

    if-nez v4, :cond_0

    invoke-interface {v1, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_0

    :cond_1
    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 173
    iget-object v0, p0, Lcom/jo0sef/flow/DownloadsScreen;->ad:Lcom/jo0sef/flow/Adp;

    invoke-virtual {v0, v1}, Lcom/jo0sef/flow/Adp;->set(Ljava/util/List;)V

    iget-object v0, p0, Lcom/jo0sef/flow/DownloadsScreen;->empty:Landroid/widget/LinearLayout;

    invoke-interface {v1}, Ljava/util/List;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_2

    const/4 v1, 0x0

    goto :goto_1

    :cond_2
    const/16 v1, 0x8

    :goto_1
    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setVisibility(I)V

    invoke-static {p0}, Lcom/jo0sef/flow/SelectTools;->dlBar(Lcom/jo0sef/flow/DownloadsScreen;)V

    return-void

    :catchall_0
    move-exception v1

    .line 172
    :try_start_1
    monitor-exit v0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw v1
.end method

.method row(Lcom/jo0sef/flow/Job;ILandroid/view/View;Landroid/view/ViewGroup;)Landroid/view/View;
    .locals 22

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    .line 176
    new-instance v2, Landroid/widget/LinearLayout;

    iget-object v3, v0, Lcom/jo0sef/flow/DownloadsScreen;->a:Lcom/jo0sef/flow/MainActivity;

    invoke-direct {v2, v3}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/16 v3, 0x10

    invoke-virtual {v2, v3}, Landroid/widget/LinearLayout;->setGravity(I)V

    const/high16 v3, 0x41600000    # 14.0f

    invoke-static {v3}, Lcom/jo0sef/flow/Ui;->dp(F)I

    move-result v4

    const/high16 v5, 0x41400000    # 12.0f

    invoke-static {v5}, Lcom/jo0sef/flow/Ui;->dp(F)I

    move-result v6

    const/high16 v7, 0x41000000    # 8.0f

    invoke-static {v7}, Lcom/jo0sef/flow/Ui;->dp(F)I

    move-result v8

    invoke-static {v5}, Lcom/jo0sef/flow/Ui;->dp(F)I

    move-result v9

    invoke-virtual {v2, v4, v6, v8, v9}, Landroid/widget/LinearLayout;->setPaddingRelative(IIII)V

    const/high16 v4, 0x41b00000    # 22.0f

    invoke-static {v2, v4}, Lcom/jo0sef/flow/Ui;->glass(Landroid/view/View;F)V

    const/4 v4, -0x1

    const/4 v6, -0x2

    .line 177
    invoke-static {v4, v6}, Lcom/jo0sef/flow/Ui;->lp(II)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v8

    const/high16 v9, 0x41200000    # 10.0f

    invoke-static {v9}, Lcom/jo0sef/flow/Ui;->dp(F)I

    move-result v10

    iput v10, v8, Landroid/widget/LinearLayout$LayoutParams;->bottomMargin:I

    new-instance v8, Landroid/widget/AbsListView$LayoutParams;

    invoke-direct {v8, v4, v6}, Landroid/widget/AbsListView$LayoutParams;-><init>(II)V

    invoke-virtual {v2, v8}, Landroid/widget/LinearLayout;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 178
    new-instance v8, Landroid/widget/FrameLayout;

    iget-object v10, v0, Lcom/jo0sef/flow/DownloadsScreen;->a:Lcom/jo0sef/flow/MainActivity;

    invoke-direct {v8, v10}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;)V

    invoke-static {v4, v6}, Lcom/jo0sef/flow/Ui;->lp(II)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v10

    invoke-static {v9}, Lcom/jo0sef/flow/Ui;->dp(F)I

    move-result v11

    iput v11, v10, Landroid/widget/LinearLayout$LayoutParams;->bottomMargin:I

    .line 179
    iget-object v10, v1, Lcom/jo0sef/flow/Job;->path:Ljava/lang/String;

    if-eqz v10, :cond_0

    new-instance v10, Ljava/io/File;

    iget-object v11, v1, Lcom/jo0sef/flow/Job;->path:Ljava/lang/String;

    invoke-direct {v10, v11}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    goto :goto_0

    :cond_0
    new-instance v10, Ljava/io/File;

    iget-object v11, v1, Lcom/jo0sef/flow/Job;->name:Ljava/lang/String;

    invoke-direct {v10, v11}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    :goto_0
    new-instance v11, Ljava/io/File;

    iget-object v12, v1, Lcom/jo0sef/flow/Job;->name:Ljava/lang/String;

    invoke-direct {v11, v12}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    invoke-static {v11}, Lcom/jo0sef/flow/S;->kind(Ljava/io/File;)I

    move-result v11

    if-nez v11, :cond_1

    const/4 v11, 0x6

    .line 180
    :cond_1
    new-instance v12, Landroid/widget/FrameLayout;

    iget-object v13, v0, Lcom/jo0sef/flow/DownloadsScreen;->a:Lcom/jo0sef/flow/MainActivity;

    invoke-direct {v12, v13}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;)V

    invoke-static {v11}, Lcom/jo0sef/flow/Screen;->kindColor(I)I

    move-result v13

    const v14, 0x3e6147ae    # 0.22f

    invoke-static {v13, v14}, Lcom/jo0sef/flow/S;->alpha(IF)I

    move-result v13

    invoke-static {v12, v13, v3}, Lcom/jo0sef/flow/Ui;->pill(Landroid/view/View;IF)V

    .line 181
    iget-object v3, v0, Lcom/jo0sef/flow/DownloadsScreen;->a:Lcom/jo0sef/flow/MainActivity;

    const/4 v13, 0x7

    new-array v13, v13, [I

    fill-array-data v13, :array_0

    aget v13, v13, v11

    invoke-static {v11}, Lcom/jo0sef/flow/Screen;->kindColor(I)I

    move-result v14

    const/high16 v15, 0x41d00000    # 26.0f

    invoke-static {v3, v13, v15, v14}, Lcom/jo0sef/flow/Ui;->icon(Landroid/content/Context;IFI)Landroid/widget/ImageView;

    move-result-object v3

    .line 182
    new-instance v13, Landroid/widget/FrameLayout$LayoutParams;

    invoke-static {v15}, Lcom/jo0sef/flow/Ui;->dp(F)I

    move-result v14

    invoke-static {v15}, Lcom/jo0sef/flow/Ui;->dp(F)I

    move-result v15

    const/16 v9, 0x11

    invoke-direct {v13, v14, v15, v9}, Landroid/widget/FrameLayout$LayoutParams;-><init>(III)V

    invoke-virtual {v12, v3, v13}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 183
    iget v3, v1, Lcom/jo0sef/flow/Job;->state:I

    const/4 v9, 0x3

    const/4 v13, 0x2

    const/4 v14, 0x1

    if-ne v3, v13, :cond_3

    iget-object v3, v1, Lcom/jo0sef/flow/Job;->path:Ljava/lang/String;

    if-eqz v3, :cond_3

    if-eq v11, v14, :cond_2

    if-eq v11, v13, :cond_2

    if-ne v11, v9, :cond_3

    :cond_2
    new-instance v3, Landroid/widget/ImageView;

    iget-object v15, v0, Lcom/jo0sef/flow/DownloadsScreen;->a:Lcom/jo0sef/flow/MainActivity;

    invoke-direct {v3, v15}, Landroid/widget/ImageView;-><init>(Landroid/content/Context;)V

    sget-object v15, Landroid/widget/ImageView$ScaleType;->CENTER_CROP:Landroid/widget/ImageView$ScaleType;

    invoke-virtual {v3, v15}, Landroid/widget/ImageView;->setScaleType(Landroid/widget/ImageView$ScaleType;)V

    new-instance v15, Landroid/widget/FrameLayout$LayoutParams;

    invoke-direct {v15, v4, v4}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v12, v3, v15}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    invoke-virtual {v3, v14}, Landroid/widget/ImageView;->setClipToOutline(Z)V

    .line 184
    new-instance v15, Lcom/jo0sef/flow/DownloadsScreen$1;

    invoke-direct {v15, v0}, Lcom/jo0sef/flow/DownloadsScreen$1;-><init>(Lcom/jo0sef/flow/DownloadsScreen;)V

    invoke-virtual {v3, v15}, Landroid/widget/ImageView;->setOutlineProvider(Landroid/view/ViewOutlineProvider;)V

    invoke-static {v3, v10, v11}, Lcom/jo0sef/flow/Thumbs;->into(Landroid/widget/ImageView;Ljava/io/File;I)V

    :cond_3
    const/high16 v3, 0x42500000    # 52.0f

    .line 185
    invoke-static {v3}, Lcom/jo0sef/flow/Ui;->dp(F)I

    move-result v10

    invoke-static {v3}, Lcom/jo0sef/flow/Ui;->dp(F)I

    move-result v3

    invoke-static {v10, v3}, Lcom/jo0sef/flow/Ui;->lp(II)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v3

    invoke-virtual {v2, v12, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 186
    new-instance v3, Landroid/widget/LinearLayout;

    iget-object v10, v0, Lcom/jo0sef/flow/DownloadsScreen;->a:Lcom/jo0sef/flow/MainActivity;

    invoke-direct {v3, v10}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    invoke-virtual {v3, v14}, Landroid/widget/LinearLayout;->setOrientation(I)V

    invoke-static {v5}, Lcom/jo0sef/flow/Ui;->dp(F)I

    move-result v10

    const/high16 v11, 0x40c00000    # 6.0f

    invoke-static {v11}, Lcom/jo0sef/flow/Ui;->dp(F)I

    move-result v11

    const/4 v12, 0x0

    invoke-virtual {v3, v10, v12, v11, v12}, Landroid/widget/LinearLayout;->setPaddingRelative(IIII)V

    .line 187
    iget-object v10, v0, Lcom/jo0sef/flow/DownloadsScreen;->a:Lcom/jo0sef/flow/MainActivity;

    iget-object v11, v1, Lcom/jo0sef/flow/Job;->name:Ljava/lang/String;

    invoke-static {v11}, Lcom/jo0sef/flow/S;->cleanTitle(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v11

    const/high16 v15, 0x41700000    # 15.0f

    invoke-static {v10, v11, v15, v14}, Lcom/jo0sef/flow/Ui;->tv(Landroid/content/Context;Ljava/lang/String;FZ)Landroid/widget/TextView;

    move-result-object v10

    invoke-virtual {v10, v14}, Landroid/widget/TextView;->setMaxLines(I)V

    sget-object v11, Landroid/text/TextUtils$TruncateAt;->MIDDLE:Landroid/text/TextUtils$TruncateAt;

    invoke-virtual {v10, v11}, Landroid/widget/TextView;->setEllipsize(Landroid/text/TextUtils$TruncateAt;)V

    invoke-virtual {v3, v10}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 188
    invoke-virtual/range {p1 .. p1}, Lcom/jo0sef/flow/Job;->progress()J

    move-result-wide v10

    move-object/from16 p4, v8

    invoke-virtual/range {p1 .. p1}, Lcom/jo0sef/flow/Job;->size()J

    move-result-wide v7

    .line 189
    iget v15, v1, Lcom/jo0sef/flow/Job;->state:I

    const-string v4, "  \u00b7  "

    const-wide/16 v16, 0x0

    const/4 v14, 0x5

    const/4 v6, 0x4

    const-string v18, ""

    if-eq v15, v13, :cond_a

    if-eq v15, v9, :cond_8

    if-eq v15, v6, :cond_7

    if-eq v15, v14, :cond_6

    .line 194
    new-instance v15, Ljava/lang/StringBuilder;

    invoke-direct {v15}, Ljava/lang/StringBuilder;-><init>()V

    cmp-long v19, v7, v16

    if-lez v19, :cond_4

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    invoke-static {v10, v11}, Lcom/jo0sef/flow/S;->size(J)Ljava/lang/String;

    move-result-object v14

    invoke-virtual {v6, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v14, " / "

    invoke-virtual {v6, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {v7, v8}, Lcom/jo0sef/flow/S;->size(J)Ljava/lang/String;

    move-result-object v14

    invoke-virtual {v6, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    goto :goto_1

    :cond_4
    invoke-static {v10, v11}, Lcom/jo0sef/flow/S;->size(J)Ljava/lang/String;

    move-result-object v6

    :goto_1
    invoke-virtual {v15, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-wide v13, v1, Lcom/jo0sef/flow/Job;->speed:D

    const-wide/16 v20, 0x0

    cmpl-double v13, v13, v20

    if-lez v13, :cond_5

    new-instance v13, Ljava/lang/StringBuilder;

    invoke-direct {v13, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    move-wide/from16 v20, v7

    iget-wide v6, v1, Lcom/jo0sef/flow/Job;->speed:D

    double-to-long v6, v6

    invoke-static {v6, v7}, Lcom/jo0sef/flow/S;->size(J)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v13, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v4, "/s"

    invoke-virtual {v13, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v13}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v18

    goto :goto_2

    :cond_5
    move-wide/from16 v20, v7

    :goto_2
    move-object/from16 v4, v18

    invoke-virtual {v15, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v15}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    goto/16 :goto_4

    :cond_6
    move-wide/from16 v20, v7

    const-string v4, "Processing..."

    const-string v6, "\u0628\u064a\u062a\u0639\u0627\u0644\u062c..."

    .line 193
    invoke-static {v4, v6}, Lcom/jo0sef/flow/S;->l(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    goto :goto_4

    :cond_7
    move-wide/from16 v20, v7

    const-string v4, "Canceled"

    const-string v6, "\u0627\u062a\u0644\u063a\u0649"

    .line 192
    invoke-static {v4, v6}, Lcom/jo0sef/flow/S;->l(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    goto :goto_4

    :cond_8
    move-wide/from16 v20, v7

    .line 191
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "Failed: "

    const-string v7, "\u0641\u0634\u0644: "

    invoke-static {v6, v7}, Lcom/jo0sef/flow/S;->l(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v4, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v6, v1, Lcom/jo0sef/flow/Job;->err:Ljava/lang/String;

    if-nez v6, :cond_9

    move-object/from16 v6, v18

    goto :goto_3

    :cond_9
    iget-object v6, v1, Lcom/jo0sef/flow/Job;->err:Ljava/lang/String;

    :goto_3
    invoke-virtual {v4, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    goto :goto_4

    :cond_a
    move-wide/from16 v20, v7

    .line 190
    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    iget-wide v13, v1, Lcom/jo0sef/flow/Job;->total:J

    invoke-static {v13, v14}, Lcom/jo0sef/flow/S;->size(J)Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v7, v1, Lcom/jo0sef/flow/Job;->note:Ljava/lang/String;

    if-eqz v7, :cond_b

    iget-object v7, v1, Lcom/jo0sef/flow/Job;->note:Ljava/lang/String;

    invoke-virtual {v7}, Ljava/lang/String;->isEmpty()Z

    move-result v7

    if-nez v7, :cond_b

    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v4, v1, Lcom/jo0sef/flow/Job;->note:Ljava/lang/String;

    invoke-virtual {v7, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v18

    :cond_b
    move-object/from16 v4, v18

    invoke-virtual {v6, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    .line 196
    :goto_4
    iget-object v6, v0, Lcom/jo0sef/flow/DownloadsScreen;->a:Lcom/jo0sef/flow/MainActivity;

    iget v7, v1, Lcom/jo0sef/flow/Job;->state:I

    if-ne v7, v9, :cond_c

    const v7, -0x9495

    goto :goto_5

    :cond_c
    invoke-static {}, Lcom/jo0sef/flow/S;->sub()I

    move-result v7

    :goto_5
    invoke-static {v6, v4, v5, v12, v7}, Lcom/jo0sef/flow/Ui;->tv(Landroid/content/Context;Ljava/lang/String;FZI)Landroid/widget/TextView;

    move-result-object v4

    const/4 v5, 0x2

    invoke-virtual {v4, v5}, Landroid/widget/TextView;->setMaxLines(I)V

    const/4 v5, -0x2

    invoke-static {v5, v5}, Lcom/jo0sef/flow/Ui;->lp(II)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v6

    const/4 v5, 0x0

    const/high16 v7, 0x40400000    # 3.0f

    invoke-static {v6, v5, v7, v5, v5}, Lcom/jo0sef/flow/Ui;->margins(Landroid/widget/LinearLayout$LayoutParams;FFFF)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v6

    invoke-virtual {v3, v4, v6}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 197
    iget v4, v1, Lcom/jo0sef/flow/Job;->state:I

    const/high16 v6, 0x3f800000    # 1.0f

    const/4 v8, 0x1

    if-eq v4, v8, :cond_d

    iget v4, v1, Lcom/jo0sef/flow/Job;->state:I

    if-nez v4, :cond_f

    .line 198
    :cond_d
    new-instance v4, Landroid/view/View;

    iget-object v8, v0, Lcom/jo0sef/flow/DownloadsScreen;->a:Lcom/jo0sef/flow/MainActivity;

    invoke-direct {v4, v8}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    invoke-static {}, Lcom/jo0sef/flow/S;->text()I

    move-result v8

    const v13, 0x3e19999a    # 0.15f

    invoke-static {v8, v13}, Lcom/jo0sef/flow/S;->alpha(IF)I

    move-result v8

    invoke-static {v4, v8, v7}, Lcom/jo0sef/flow/Ui;->pill(Landroid/view/View;IF)V

    new-instance v8, Landroid/widget/FrameLayout;

    iget-object v13, v0, Lcom/jo0sef/flow/DownloadsScreen;->a:Lcom/jo0sef/flow/MainActivity;

    invoke-direct {v8, v13}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;)V

    new-instance v13, Landroid/widget/FrameLayout$LayoutParams;

    const/high16 v14, 0x40a00000    # 5.0f

    invoke-static {v14}, Lcom/jo0sef/flow/Ui;->dp(F)I

    move-result v15

    const/4 v12, -0x1

    invoke-direct {v13, v12, v15}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v8, v4, v13}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 199
    new-instance v4, Landroid/view/View;

    iget-object v12, v0, Lcom/jo0sef/flow/DownloadsScreen;->a:Lcom/jo0sef/flow/MainActivity;

    invoke-direct {v4, v12}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    new-instance v12, Landroid/graphics/drawable/GradientDrawable;

    sget-object v13, Landroid/graphics/drawable/GradientDrawable$Orientation;->LEFT_RIGHT:Landroid/graphics/drawable/GradientDrawable$Orientation;

    invoke-static {}, Lcom/jo0sef/flow/S;->accent()I

    move-result v15

    invoke-static {}, Lcom/jo0sef/flow/S;->accent2()I

    move-result v9

    filled-new-array {v15, v9}, [I

    move-result-object v9

    invoke-direct {v12, v13, v9}, Landroid/graphics/drawable/GradientDrawable;-><init>(Landroid/graphics/drawable/GradientDrawable$Orientation;[I)V

    invoke-static {v7}, Lcom/jo0sef/flow/Ui;->dp(F)I

    move-result v7

    int-to-float v7, v7

    invoke-virtual {v12, v7}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V

    invoke-virtual {v4, v12}, Landroid/view/View;->setBackground(Landroid/graphics/drawable/Drawable;)V

    cmp-long v7, v20, v16

    if-lez v7, :cond_e

    long-to-float v7, v10

    move-wide/from16 v9, v20

    long-to-float v9, v9

    div-float/2addr v7, v9

    .line 200
    invoke-static {v6, v7}, Ljava/lang/Math;->min(FF)F

    move-result v7

    goto :goto_6

    :cond_e
    const v7, 0x3d4ccccd    # 0.05f

    :goto_6
    new-instance v9, Landroid/widget/FrameLayout$LayoutParams;

    invoke-static {v14}, Lcom/jo0sef/flow/Ui;->dp(F)I

    move-result v10

    const/4 v11, 0x1

    invoke-direct {v9, v11, v10}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v8, v4, v9}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 201
    new-instance v9, Lcom/jo0sef/flow/DownloadsScreen$$ExternalSyntheticLambda2;

    invoke-direct {v9, v4, v8, v7}, Lcom/jo0sef/flow/DownloadsScreen$$ExternalSyntheticLambda2;-><init>(Landroid/view/View;Landroid/widget/FrameLayout;F)V

    invoke-virtual {v8, v9}, Landroid/widget/FrameLayout;->post(Ljava/lang/Runnable;)Z

    const/4 v4, -0x1

    const/4 v7, -0x2

    .line 202
    invoke-static {v4, v7}, Lcom/jo0sef/flow/Ui;->lp(II)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v9

    const/high16 v4, 0x41000000    # 8.0f

    invoke-static {v9, v5, v4, v5, v5}, Lcom/jo0sef/flow/Ui;->margins(Landroid/widget/LinearLayout$LayoutParams;FFFF)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v4

    invoke-virtual {v3, v8, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 204
    :cond_f
    invoke-static {v6}, Lcom/jo0sef/flow/Ui;->lpw(F)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v4

    invoke-virtual {v2, v3, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 205
    iget v3, v1, Lcom/jo0sef/flow/Job;->state:I

    const/4 v4, 0x1

    if-eq v3, v4, :cond_13

    iget v3, v1, Lcom/jo0sef/flow/Job;->state:I

    if-eqz v3, :cond_13

    iget v3, v1, Lcom/jo0sef/flow/Job;->state:I

    const/4 v4, 0x5

    if-ne v3, v4, :cond_10

    goto :goto_8

    .line 206
    :cond_10
    iget v3, v1, Lcom/jo0sef/flow/Job;->state:I

    const/4 v4, 0x3

    if-eq v3, v4, :cond_12

    iget v3, v1, Lcom/jo0sef/flow/Job;->state:I

    const/4 v4, 0x4

    if-ne v3, v4, :cond_11

    goto :goto_7

    .line 207
    :cond_11
    iget-object v5, v0, Lcom/jo0sef/flow/DownloadsScreen;->a:Lcom/jo0sef/flow/MainActivity;

    const v6, 0x7f020015

    const/high16 v7, 0x42300000    # 44.0f

    const/high16 v8, 0x41b00000    # 22.0f

    invoke-static {}, Lcom/jo0sef/flow/S;->sub()I

    move-result v9

    new-instance v10, Lcom/jo0sef/flow/DownloadsScreen$$ExternalSyntheticLambda5;

    invoke-direct {v10, v0, v1}, Lcom/jo0sef/flow/DownloadsScreen$$ExternalSyntheticLambda5;-><init>(Lcom/jo0sef/flow/DownloadsScreen;Lcom/jo0sef/flow/Job;)V

    invoke-static/range {v5 .. v10}, Lcom/jo0sef/flow/Ui;->iconBtn(Landroid/content/Context;IFFILandroid/view/View$OnClickListener;)Landroid/widget/ImageView;

    move-result-object v3

    invoke-virtual {v2, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    goto :goto_9

    .line 206
    :cond_12
    :goto_7
    iget-object v4, v0, Lcom/jo0sef/flow/DownloadsScreen;->a:Lcom/jo0sef/flow/MainActivity;

    const v5, 0x7f02001e

    const/high16 v6, 0x42300000    # 44.0f

    const/high16 v7, 0x41b00000    # 22.0f

    invoke-static {}, Lcom/jo0sef/flow/S;->accent()I

    move-result v8

    new-instance v9, Lcom/jo0sef/flow/DownloadsScreen$$ExternalSyntheticLambda4;

    invoke-direct {v9, v1}, Lcom/jo0sef/flow/DownloadsScreen$$ExternalSyntheticLambda4;-><init>(Lcom/jo0sef/flow/Job;)V

    invoke-static/range {v4 .. v9}, Lcom/jo0sef/flow/Ui;->iconBtn(Landroid/content/Context;IFFILandroid/view/View$OnClickListener;)Landroid/widget/ImageView;

    move-result-object v3

    invoke-virtual {v2, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    goto :goto_9

    .line 205
    :cond_13
    :goto_8
    iget-object v4, v0, Lcom/jo0sef/flow/DownloadsScreen;->a:Lcom/jo0sef/flow/MainActivity;

    const v5, 0x7f020007

    const/high16 v6, 0x42300000    # 44.0f

    const/high16 v7, 0x41a00000    # 20.0f

    invoke-static {}, Lcom/jo0sef/flow/S;->sub()I

    move-result v8

    new-instance v9, Lcom/jo0sef/flow/DownloadsScreen$$ExternalSyntheticLambda3;

    invoke-direct {v9, v1}, Lcom/jo0sef/flow/DownloadsScreen$$ExternalSyntheticLambda3;-><init>(Lcom/jo0sef/flow/Job;)V

    invoke-static/range {v4 .. v9}, Lcom/jo0sef/flow/Ui;->iconBtn(Landroid/content/Context;IFFILandroid/view/View$OnClickListener;)Landroid/widget/ImageView;

    move-result-object v3

    invoke-virtual {v2, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 208
    :goto_9
    new-instance v3, Lcom/jo0sef/flow/DownloadsScreen$$ExternalSyntheticLambda6;

    invoke-direct {v3, v0, v1}, Lcom/jo0sef/flow/DownloadsScreen$$ExternalSyntheticLambda6;-><init>(Lcom/jo0sef/flow/DownloadsScreen;Lcom/jo0sef/flow/Job;)V

    invoke-virtual {v2, v3}, Landroid/widget/LinearLayout;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    move-object/from16 v1, p4

    .line 209
    invoke-virtual {v1, v2}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;)V

    new-instance v2, Landroid/widget/AbsListView$LayoutParams;

    const/4 v3, -0x1

    const/4 v4, -0x2

    invoke-direct {v2, v3, v4}, Landroid/widget/AbsListView$LayoutParams;-><init>(II)V

    invoke-virtual {v1, v2}, Landroid/widget/FrameLayout;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    const/high16 v2, 0x41200000    # 10.0f

    invoke-static {v2}, Lcom/jo0sef/flow/Ui;->dp(F)I

    move-result v2

    const/4 v3, 0x0

    invoke-virtual {v1, v3, v3, v3, v2}, Landroid/widget/FrameLayout;->setPaddingRelative(IIII)V

    move-object/from16 v2, p1

    invoke-static {v1, v2}, Lcom/jo0sef/flow/SelectTools;->dlDecorate(Landroid/view/View;Lcom/jo0sef/flow/Job;)V

    return-object v1

    nop

    :array_0
    .array-data 4
        0x0
        0x7f020010
        0x7f020016
        0x7f020017
        0x7f020008
        0x7f020008
        0x7f020008
    .end array-data
.end method

.method tick()V
    .locals 4

    .line 170
    iget-boolean v0, p0, Lcom/jo0sef/flow/DownloadsScreen;->shown:Z

    if-nez v0, :cond_0

    return-void

    :cond_0
    invoke-static {}, Lcom/jo0sef/flow/Mgr;->tickSpeed()V

    iget-object v0, p0, Lcom/jo0sef/flow/DownloadsScreen;->ad:Lcom/jo0sef/flow/Adp;

    if-eqz v0, :cond_1

    invoke-virtual {v0}, Lcom/jo0sef/flow/Adp;->notifyDataSetChanged()V

    :cond_1
    iget-object v0, p0, Lcom/jo0sef/flow/DownloadsScreen;->lv:Landroid/widget/ListView;

    new-instance v1, Lcom/jo0sef/flow/DownloadsScreen$$ExternalSyntheticLambda7;

    invoke-direct {v1, p0}, Lcom/jo0sef/flow/DownloadsScreen$$ExternalSyntheticLambda7;-><init>(Lcom/jo0sef/flow/DownloadsScreen;)V

    const-wide/16 v2, 0x1f4

    invoke-virtual {v0, v1, v2, v3}, Landroid/widget/ListView;->postDelayed(Ljava/lang/Runnable;J)Z

    return-void
.end method
