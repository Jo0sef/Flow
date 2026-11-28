.class Lcom/jo0sef/flow/TrashView;
.super Landroid/widget/FrameLayout;
.source "More.java"


# instance fields
.field final a:Lcom/jo0sef/flow/MainActivity;

.field ad:Lcom/jo0sef/flow/Adp;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/jo0sef/flow/Adp<",
            "Lcom/jo0sef/flow/Trash$Item;",
            ">;"
        }
    .end annotation
.end field

.field empty:Landroid/widget/LinearLayout;

.field lv:Landroid/widget/ListView;


# direct methods
.method constructor <init>(Lcom/jo0sef/flow/MainActivity;)V
    .locals 12

    .line 31
    invoke-direct {p0, p1}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;)V

    iput-object p1, p0, Lcom/jo0sef/flow/TrashView;->a:Lcom/jo0sef/flow/MainActivity;

    invoke-static {}, Lcom/jo0sef/flow/S;->bg()I

    move-result v0

    invoke-virtual {p0, v0}, Lcom/jo0sef/flow/TrashView;->setBackgroundColor(I)V

    const/4 v6, 0x1

    invoke-virtual {p0, v6}, Lcom/jo0sef/flow/TrashView;->setClickable(Z)V

    .line 32
    new-instance v7, Landroid/widget/LinearLayout;

    invoke-direct {v7, p1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    invoke-virtual {v7, v6}, Landroid/widget/LinearLayout;->setOrientation(I)V

    iget v0, p1, Lcom/jo0sef/flow/MainActivity;->topInset:I

    const/4 v8, 0x0

    invoke-virtual {v7, v8, v0, v8, v8}, Landroid/widget/LinearLayout;->setPaddingRelative(IIII)V

    .line 33
    new-instance v9, Landroid/widget/LinearLayout;

    invoke-direct {v9, p1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/16 v0, 0x10

    invoke-virtual {v9, v0}, Landroid/widget/LinearLayout;->setGravity(I)V

    const/high16 v10, 0x41400000    # 12.0f

    invoke-static {v10}, Lcom/jo0sef/flow/Ui;->dp(F)I

    move-result v0

    const/high16 v11, 0x41200000    # 10.0f

    invoke-static {v11}, Lcom/jo0sef/flow/Ui;->dp(F)I

    move-result v1

    invoke-static {v10}, Lcom/jo0sef/flow/Ui;->dp(F)I

    move-result v2

    const/high16 v3, 0x40c00000    # 6.0f

    invoke-static {v3}, Lcom/jo0sef/flow/Ui;->dp(F)I

    move-result v3

    invoke-virtual {v9, v0, v1, v2, v3}, Landroid/widget/LinearLayout;->setPaddingRelative(IIII)V

    const v1, 0x7f020001

    const/high16 v2, 0x42300000    # 44.0f

    const/high16 v3, 0x41c00000    # 24.0f

    .line 34
    invoke-static {}, Lcom/jo0sef/flow/S;->accent()I

    move-result v4

    new-instance v5, Lcom/jo0sef/flow/TrashView$$ExternalSyntheticLambda3;

    invoke-direct {v5, p0, p1}, Lcom/jo0sef/flow/TrashView$$ExternalSyntheticLambda3;-><init>(Lcom/jo0sef/flow/TrashView;Lcom/jo0sef/flow/MainActivity;)V

    move-object v0, p1

    invoke-static/range {v0 .. v5}, Lcom/jo0sef/flow/Ui;->iconBtn(Landroid/content/Context;IFFILandroid/view/View$OnClickListener;)Landroid/widget/ImageView;

    move-result-object v0

    invoke-virtual {v9, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    const-string v0, "Trash"

    .line 35
    invoke-static {v0}, Lcom/jo0sef/flow/S;->t(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const/high16 v1, 0x41d00000    # 26.0f

    invoke-static {p1, v0, v1, v6}, Lcom/jo0sef/flow/Ui;->tv(Landroid/content/Context;Ljava/lang/String;FZ)Landroid/widget/TextView;

    move-result-object v0

    const/high16 v1, 0x3f800000    # 1.0f

    invoke-static {v1}, Lcom/jo0sef/flow/Ui;->lpw(F)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v1

    invoke-virtual {v9, v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    const-string v0, "Empty"

    const-string v1, "\u0641\u0636\u0651\u064a"

    .line 36
    invoke-static {v0, v1}, Lcom/jo0sef/flow/S;->l(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-static {}, Lcom/jo0sef/flow/S;->accent()I

    move-result v1

    const/high16 v2, 0x41800000    # 16.0f

    invoke-static {p1, v0, v2, v6, v1}, Lcom/jo0sef/flow/Ui;->tv(Landroid/content/Context;Ljava/lang/String;FZI)Landroid/widget/TextView;

    move-result-object v0

    invoke-static {v11}, Lcom/jo0sef/flow/Ui;->dp(F)I

    move-result v1

    const/high16 v3, 0x41000000    # 8.0f

    invoke-static {v3}, Lcom/jo0sef/flow/Ui;->dp(F)I

    move-result v4

    invoke-static {v11}, Lcom/jo0sef/flow/Ui;->dp(F)I

    move-result v5

    invoke-static {v3}, Lcom/jo0sef/flow/Ui;->dp(F)I

    move-result v3

    invoke-virtual {v0, v1, v4, v5, v3}, Landroid/widget/TextView;->setPaddingRelative(IIII)V

    .line 37
    new-instance v1, Lcom/jo0sef/flow/TrashView$$ExternalSyntheticLambda4;

    invoke-direct {v1, p0, p1}, Lcom/jo0sef/flow/TrashView$$ExternalSyntheticLambda4;-><init>(Lcom/jo0sef/flow/TrashView;Lcom/jo0sef/flow/MainActivity;)V

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    invoke-virtual {v9, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 38
    invoke-virtual {v7, v9}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 39
    new-instance v0, Landroid/widget/ListView;

    invoke-direct {v0, p1}, Landroid/widget/ListView;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Lcom/jo0sef/flow/TrashView;->lv:Landroid/widget/ListView;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/widget/ListView;->setDivider(Landroid/graphics/drawable/Drawable;)V

    iget-object v0, p0, Lcom/jo0sef/flow/TrashView;->lv:Landroid/widget/ListView;

    const v1, 0x106000d

    invoke-virtual {v0, v1}, Landroid/widget/ListView;->setSelector(I)V

    iget-object v0, p0, Lcom/jo0sef/flow/TrashView;->lv:Landroid/widget/ListView;

    invoke-virtual {v0, v8}, Landroid/widget/ListView;->setClipToPadding(Z)V

    iget-object v0, p0, Lcom/jo0sef/flow/TrashView;->lv:Landroid/widget/ListView;

    invoke-static {v2}, Lcom/jo0sef/flow/Ui;->dp(F)I

    move-result v1

    const/high16 v3, 0x40800000    # 4.0f

    invoke-static {v3}, Lcom/jo0sef/flow/Ui;->dp(F)I

    move-result v3

    invoke-static {v2}, Lcom/jo0sef/flow/Ui;->dp(F)I

    move-result v4

    iget v5, p1, Lcom/jo0sef/flow/MainActivity;->bottomInset:I

    invoke-static {v2}, Lcom/jo0sef/flow/Ui;->dp(F)I

    move-result v2

    add-int/2addr v5, v2

    invoke-virtual {v0, v1, v3, v4, v5}, Landroid/widget/ListView;->setPaddingRelative(IIII)V

    .line 40
    new-instance v0, Lcom/jo0sef/flow/Adp;

    new-instance v1, Lcom/jo0sef/flow/TrashView$$ExternalSyntheticLambda5;

    invoke-direct {v1, p0}, Lcom/jo0sef/flow/TrashView$$ExternalSyntheticLambda5;-><init>(Lcom/jo0sef/flow/TrashView;)V

    invoke-direct {v0, v1}, Lcom/jo0sef/flow/Adp;-><init>(Lcom/jo0sef/flow/Adp$Fn;)V

    iput-object v0, p0, Lcom/jo0sef/flow/TrashView;->ad:Lcom/jo0sef/flow/Adp;

    iget-object v1, p0, Lcom/jo0sef/flow/TrashView;->lv:Landroid/widget/ListView;

    invoke-virtual {v1, v0}, Landroid/widget/ListView;->setAdapter(Landroid/widget/ListAdapter;)V

    iget-object v0, p0, Lcom/jo0sef/flow/TrashView;->lv:Landroid/widget/ListView;

    new-instance v1, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v2, -0x1

    invoke-direct {v1, v2, v2}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v7, v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    new-instance v0, Landroid/widget/FrameLayout$LayoutParams;

    invoke-direct {v0, v2, v2}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    invoke-virtual {p0, v7, v0}, Lcom/jo0sef/flow/TrashView;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 41
    new-instance v0, Landroid/widget/LinearLayout;

    invoke-direct {v0, p1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Lcom/jo0sef/flow/TrashView;->empty:Landroid/widget/LinearLayout;

    invoke-virtual {v0, v6}, Landroid/widget/LinearLayout;->setOrientation(I)V

    iget-object v0, p0, Lcom/jo0sef/flow/TrashView;->empty:Landroid/widget/LinearLayout;

    const/16 v1, 0x11

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setGravity(I)V

    iget-object v0, p0, Lcom/jo0sef/flow/TrashView;->empty:Landroid/widget/LinearLayout;

    invoke-static {}, Lcom/jo0sef/flow/S;->text()I

    move-result v1

    const v3, 0x3eb33333    # 0.35f

    invoke-static {v1, v3}, Lcom/jo0sef/flow/S;->alpha(IF)I

    move-result v1

    const v3, 0x7f020025

    const/high16 v4, 0x42800000    # 64.0f

    invoke-static {p1, v3, v4, v1}, Lcom/jo0sef/flow/Ui;->icon(Landroid/content/Context;IFI)Landroid/widget/ImageView;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    const-string v0, "Trash is empty"

    const-string v1, "\u0627\u0644\u0633\u0644\u0629 \u0641\u0627\u0636\u064a\u0629"

    .line 42
    invoke-static {v0, v1}, Lcom/jo0sef/flow/S;->l(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const/high16 v1, 0x41900000    # 18.0f

    invoke-static {p1, v0, v1, v6}, Lcom/jo0sef/flow/Ui;->tv(Landroid/content/Context;Ljava/lang/String;FZ)Landroid/widget/TextView;

    move-result-object v0

    invoke-static {v10}, Lcom/jo0sef/flow/Ui;->dp(F)I

    move-result v1

    invoke-virtual {v0, v8, v1, v8, v8}, Landroid/widget/TextView;->setPaddingRelative(IIII)V

    iget-object v1, p0, Lcom/jo0sef/flow/TrashView;->empty:Landroid/widget/LinearLayout;

    invoke-static {v0}, Lcom/jo0sef/flow/Ui;->ctr(Landroid/widget/TextView;)Landroid/widget/TextView;

    move-result-object v0

    const/4 v3, -0x2

    invoke-static {v2, v3}, Lcom/jo0sef/flow/Ui;->lp(II)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v3

    invoke-virtual {v1, v0, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    iget-object v0, p0, Lcom/jo0sef/flow/TrashView;->empty:Landroid/widget/LinearLayout;

    new-instance v1, Landroid/widget/FrameLayout$LayoutParams;

    invoke-direct {v1, v2, v2}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    invoke-virtual {p0, v0, v1}, Lcom/jo0sef/flow/TrashView;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    invoke-virtual {p0}, Lcom/jo0sef/flow/TrashView;->refresh()V

    return-void
.end method


# virtual methods
.method synthetic lambda$menu$5$com-jo0sef-flow-TrashView(Lcom/jo0sef/flow/Trash$Item;)V
    .locals 0

    .line 56
    invoke-static {p1}, Lcom/jo0sef/flow/Trash;->forever(Lcom/jo0sef/flow/Trash$Item;)V

    invoke-virtual {p0}, Lcom/jo0sef/flow/TrashView;->refresh()V

    return-void
.end method

.method synthetic lambda$menu$6$com-jo0sef-flow-TrashView(Lcom/jo0sef/flow/Trash$Item;I)V
    .locals 4

    .line 0
    if-nez p2, :cond_0

    .line 56
    invoke-static {p1}, Lcom/jo0sef/flow/Trash;->restore(Lcom/jo0sef/flow/Trash$Item;)Ljava/io/File;

    invoke-virtual {p0}, Lcom/jo0sef/flow/TrashView;->refresh()V

    goto :goto_0

    :cond_0
    iget-object p2, p0, Lcom/jo0sef/flow/TrashView;->a:Lcom/jo0sef/flow/MainActivity;

    const-string v0, "Delete forever?"

    const-string v1, "\u062a\u062d\u0630\u0641 \u0646\u0647\u0627\u0626\u064a\u061f"

    invoke-static {v0, v1}, Lcom/jo0sef/flow/S;->l(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const-string v1, "This cannot be undone."

    const-string v2, "\u0645\u0634 \u0647\u062a\u0642\u062f\u0631 \u062a\u0631\u062c\u0651\u0639\u0647."

    invoke-static {v1, v2}, Lcom/jo0sef/flow/S;->l(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    const-string v2, "Delete forever"

    const-string v3, "\u0627\u062d\u0630\u0641 \u0646\u0647\u0627\u0626\u064a"

    invoke-static {v2, v3}, Lcom/jo0sef/flow/S;->l(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    new-instance v3, Lcom/jo0sef/flow/TrashView$$ExternalSyntheticLambda0;

    invoke-direct {v3, p0, p1}, Lcom/jo0sef/flow/TrashView$$ExternalSyntheticLambda0;-><init>(Lcom/jo0sef/flow/TrashView;Lcom/jo0sef/flow/Trash$Item;)V

    invoke-static {p2, v0, v1, v2, v3}, Lcom/jo0sef/flow/Ui;->confirm(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/Runnable;)V

    :goto_0
    return-void
.end method

.method synthetic lambda$new$0$com-jo0sef-flow-TrashView(Lcom/jo0sef/flow/MainActivity;Landroid/view/View;)V
    .locals 0

    .line 34
    invoke-virtual {p1, p0}, Lcom/jo0sef/flow/MainActivity;->closeOverlay(Landroid/view/View;)V

    return-void
.end method

.method synthetic lambda$new$1$com-jo0sef-flow-TrashView()V
    .locals 0

    .line 37
    invoke-static {}, Lcom/jo0sef/flow/Trash;->empty()V

    invoke-virtual {p0}, Lcom/jo0sef/flow/TrashView;->refresh()V

    return-void
.end method

.method synthetic lambda$new$2$com-jo0sef-flow-TrashView(Lcom/jo0sef/flow/MainActivity;Landroid/view/View;)V
    .locals 3

    .line 37
    invoke-static {}, Lcom/jo0sef/flow/Trash;->items()Ljava/util/List;

    move-result-object p2

    invoke-interface {p2}, Ljava/util/List;->isEmpty()Z

    move-result p2

    if-nez p2, :cond_0

    const-string p2, "Empty Trash?"

    const-string v0, "\u062a\u0641\u0636\u0651\u064a \u0627\u0644\u0633\u0644\u0629\u061f"

    invoke-static {p2, v0}, Lcom/jo0sef/flow/S;->l(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2

    const-string v0, "This cannot be undone."

    const-string v1, "\u0645\u0634 \u0647\u062a\u0642\u062f\u0631 \u062a\u0631\u062c\u0651\u0639\u0647\u0645."

    invoke-static {v0, v1}, Lcom/jo0sef/flow/S;->l(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const-string v1, "Empty"

    const-string v2, "\u0641\u0636\u0651\u064a"

    invoke-static {v1, v2}, Lcom/jo0sef/flow/S;->l(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    new-instance v2, Lcom/jo0sef/flow/TrashView$$ExternalSyntheticLambda1;

    invoke-direct {v2, p0}, Lcom/jo0sef/flow/TrashView$$ExternalSyntheticLambda1;-><init>(Lcom/jo0sef/flow/TrashView;)V

    invoke-static {p1, p2, v0, v1, v2}, Lcom/jo0sef/flow/Ui;->confirm(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/Runnable;)V

    :cond_0
    return-void
.end method

.method synthetic lambda$row$3$com-jo0sef-flow-TrashView(Lcom/jo0sef/flow/Trash$Item;Landroid/view/View;)V
    .locals 0

    .line 52
    invoke-virtual {p0, p1}, Lcom/jo0sef/flow/TrashView;->menu(Lcom/jo0sef/flow/Trash$Item;)V

    return-void
.end method

.method synthetic lambda$row$4$com-jo0sef-flow-TrashView(Lcom/jo0sef/flow/Trash$Item;Landroid/view/View;)V
    .locals 0

    .line 52
    invoke-virtual {p0, p1}, Lcom/jo0sef/flow/TrashView;->menu(Lcom/jo0sef/flow/Trash$Item;)V

    return-void
.end method

.method menu(Lcom/jo0sef/flow/Trash$Item;)V
    .locals 5

    .line 55
    iget-object v0, p0, Lcom/jo0sef/flow/TrashView;->a:Lcom/jo0sef/flow/MainActivity;

    iget-object v1, p1, Lcom/jo0sef/flow/Trash$Item;->name:Ljava/lang/String;

    invoke-static {v1}, Lcom/jo0sef/flow/S;->cleanTitle(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    const-string v2, "Restore"

    const-string v3, "\u0631\u062c\u0651\u0639"

    invoke-static {v2, v3}, Lcom/jo0sef/flow/S;->l(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    const-string v3, "Delete forever"

    const-string v4, "\u0627\u062d\u0630\u0641 \u0646\u0647\u0627\u0626\u064a"

    invoke-static {v3, v4}, Lcom/jo0sef/flow/S;->l(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    filled-new-array {v2, v3}, [Ljava/lang/String;

    move-result-object v2

    new-instance v3, Lcom/jo0sef/flow/TrashView$$ExternalSyntheticLambda2;

    invoke-direct {v3, p0, p1}, Lcom/jo0sef/flow/TrashView$$ExternalSyntheticLambda2;-><init>(Lcom/jo0sef/flow/TrashView;Lcom/jo0sef/flow/Trash$Item;)V

    invoke-static {v0, v1, v2, v3}, Lcom/jo0sef/flow/Ui;->choose(Landroid/content/Context;Ljava/lang/String;[Ljava/lang/String;Lcom/jo0sef/flow/Ui$Pick;)V

    return-void
.end method

.method refresh()V
    .locals 2

    .line 44
    invoke-static {}, Lcom/jo0sef/flow/Trash;->items()Ljava/util/List;

    move-result-object v0

    iget-object v1, p0, Lcom/jo0sef/flow/TrashView;->ad:Lcom/jo0sef/flow/Adp;

    invoke-virtual {v1, v0}, Lcom/jo0sef/flow/Adp;->set(Ljava/util/List;)V

    iget-object v1, p0, Lcom/jo0sef/flow/TrashView;->empty:Landroid/widget/LinearLayout;

    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 v0, 0x0

    goto :goto_0

    :cond_0
    const/16 v0, 0x8

    :goto_0
    invoke-virtual {v1, v0}, Landroid/widget/LinearLayout;->setVisibility(I)V

    iget-object v0, p0, Lcom/jo0sef/flow/TrashView;->a:Lcom/jo0sef/flow/MainActivity;

    invoke-virtual {v0}, Lcom/jo0sef/flow/MainActivity;->refreshFiles()V

    return-void
.end method

.method row(Lcom/jo0sef/flow/Trash$Item;ILandroid/view/View;Landroid/view/ViewGroup;)Landroid/view/View;
    .locals 9

    .line 46
    new-instance p2, Landroid/widget/FrameLayout;

    iget-object p3, p0, Lcom/jo0sef/flow/TrashView;->a:Lcom/jo0sef/flow/MainActivity;

    invoke-direct {p2, p3}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;)V

    const/high16 p3, 0x41200000    # 10.0f

    invoke-static {p3}, Lcom/jo0sef/flow/Ui;->dp(F)I

    move-result p3

    const/4 p4, 0x0

    invoke-virtual {p2, p4, p4, p4, p3}, Landroid/widget/FrameLayout;->setPaddingRelative(IIII)V

    new-instance p3, Landroid/widget/AbsListView$LayoutParams;

    const/4 v0, -0x1

    const/4 v1, -0x2

    invoke-direct {p3, v0, v1}, Landroid/widget/AbsListView$LayoutParams;-><init>(II)V

    invoke-virtual {p2, p3}, Landroid/widget/FrameLayout;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 47
    new-instance p3, Landroid/widget/LinearLayout;

    iget-object v0, p0, Lcom/jo0sef/flow/TrashView;->a:Lcom/jo0sef/flow/MainActivity;

    invoke-direct {p3, v0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/16 v0, 0x10

    invoke-virtual {p3, v0}, Landroid/widget/LinearLayout;->setGravity(I)V

    const/high16 v0, 0x41600000    # 14.0f

    invoke-static {v0}, Lcom/jo0sef/flow/Ui;->dp(F)I

    move-result v0

    const/high16 v2, 0x41400000    # 12.0f

    invoke-static {v2}, Lcom/jo0sef/flow/Ui;->dp(F)I

    move-result v3

    const/high16 v4, 0x41000000    # 8.0f

    invoke-static {v4}, Lcom/jo0sef/flow/Ui;->dp(F)I

    move-result v4

    invoke-static {v2}, Lcom/jo0sef/flow/Ui;->dp(F)I

    move-result v5

    invoke-virtual {p3, v0, v3, v4, v5}, Landroid/widget/LinearLayout;->setPaddingRelative(IIII)V

    const/high16 v0, 0x41b00000    # 22.0f

    invoke-static {p3, v0}, Lcom/jo0sef/flow/Ui;->glass(Landroid/view/View;F)V

    .line 48
    invoke-virtual {p1}, Lcom/jo0sef/flow/Trash$Item;->file()Ljava/io/File;

    move-result-object v0

    invoke-static {v0}, Lcom/jo0sef/flow/S;->kind(Ljava/io/File;)I

    move-result v0

    iget-object v3, p0, Lcom/jo0sef/flow/TrashView;->a:Lcom/jo0sef/flow/MainActivity;

    invoke-static {v0}, Lcom/jo0sef/flow/Screen;->kindColor(I)I

    move-result v4

    invoke-static {v3, v0, v4}, Lcom/jo0sef/flow/Screen;->kindIcon(Landroid/content/Context;II)Landroid/widget/ImageView;

    move-result-object v0

    invoke-virtual {p3, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 49
    new-instance v0, Landroid/widget/LinearLayout;

    iget-object v3, p0, Lcom/jo0sef/flow/TrashView;->a:Lcom/jo0sef/flow/MainActivity;

    invoke-direct {v0, v3}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/4 v3, 0x1

    invoke-virtual {v0, v3}, Landroid/widget/LinearLayout;->setOrientation(I)V

    invoke-static {v2}, Lcom/jo0sef/flow/Ui;->dp(F)I

    move-result v4

    invoke-virtual {v0, v4, p4, p4, p4}, Landroid/widget/LinearLayout;->setPaddingRelative(IIII)V

    .line 50
    iget-object v4, p0, Lcom/jo0sef/flow/TrashView;->a:Lcom/jo0sef/flow/MainActivity;

    iget-object v5, p1, Lcom/jo0sef/flow/Trash$Item;->name:Ljava/lang/String;

    invoke-static {v5}, Lcom/jo0sef/flow/S;->cleanTitle(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    const/high16 v6, 0x41700000    # 15.0f

    invoke-static {v4, v5, v6, v3}, Lcom/jo0sef/flow/Ui;->tv(Landroid/content/Context;Ljava/lang/String;FZ)Landroid/widget/TextView;

    move-result-object v4

    invoke-virtual {v4, v3}, Landroid/widget/TextView;->setMaxLines(I)V

    sget-object v3, Landroid/text/TextUtils$TruncateAt;->MIDDLE:Landroid/text/TextUtils$TruncateAt;

    invoke-virtual {v4, v3}, Landroid/widget/TextView;->setEllipsize(Landroid/text/TextUtils$TruncateAt;)V

    invoke-virtual {v0, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 51
    iget-object v3, p0, Lcom/jo0sef/flow/TrashView;->a:Lcom/jo0sef/flow/MainActivity;

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    iget-wide v5, p1, Lcom/jo0sef/flow/Trash$Item;->size:J

    invoke-static {v5, v6}, Lcom/jo0sef/flow/S;->size(J)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v5, "  \u00b7  "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    new-instance v5, Ljava/text/SimpleDateFormat;

    const-string v6, "MMM d"

    sget-object v7, Ljava/util/Locale;->US:Ljava/util/Locale;

    invoke-direct {v5, v6, v7}, Ljava/text/SimpleDateFormat;-><init>(Ljava/lang/String;Ljava/util/Locale;)V

    new-instance v6, Ljava/util/Date;

    iget-wide v7, p1, Lcom/jo0sef/flow/Trash$Item;->date:J

    invoke-direct {v6, v7, v8}, Ljava/util/Date;-><init>(J)V

    invoke-virtual {v5, v6}, Ljava/text/SimpleDateFormat;->format(Ljava/util/Date;)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {}, Lcom/jo0sef/flow/S;->sub()I

    move-result v5

    invoke-static {v3, v4, v2, p4, v5}, Lcom/jo0sef/flow/Ui;->tv(Landroid/content/Context;Ljava/lang/String;FZI)Landroid/widget/TextView;

    move-result-object p4

    invoke-static {v1, v1}, Lcom/jo0sef/flow/Ui;->lp(II)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v1

    const/4 v2, 0x0

    const/high16 v3, 0x40400000    # 3.0f

    invoke-static {v1, v2, v3, v2, v2}, Lcom/jo0sef/flow/Ui;->margins(Landroid/widget/LinearLayout$LayoutParams;FFFF)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v1

    invoke-virtual {v0, p4, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    const/high16 p4, 0x3f800000    # 1.0f

    .line 52
    invoke-static {p4}, Lcom/jo0sef/flow/Ui;->lpw(F)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object p4

    invoke-virtual {p3, v0, p4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    iget-object v1, p0, Lcom/jo0sef/flow/TrashView;->a:Lcom/jo0sef/flow/MainActivity;

    const v2, 0x7f020015

    const/high16 v3, 0x42300000    # 44.0f

    const/high16 v4, 0x41b00000    # 22.0f

    invoke-static {}, Lcom/jo0sef/flow/S;->sub()I

    move-result v5

    new-instance v6, Lcom/jo0sef/flow/TrashView$$ExternalSyntheticLambda6;

    invoke-direct {v6, p0, p1}, Lcom/jo0sef/flow/TrashView$$ExternalSyntheticLambda6;-><init>(Lcom/jo0sef/flow/TrashView;Lcom/jo0sef/flow/Trash$Item;)V

    invoke-static/range {v1 .. v6}, Lcom/jo0sef/flow/Ui;->iconBtn(Landroid/content/Context;IFFILandroid/view/View$OnClickListener;)Landroid/widget/ImageView;

    move-result-object p4

    invoke-virtual {p3, p4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    new-instance p4, Lcom/jo0sef/flow/TrashView$$ExternalSyntheticLambda7;

    invoke-direct {p4, p0, p1}, Lcom/jo0sef/flow/TrashView$$ExternalSyntheticLambda7;-><init>(Lcom/jo0sef/flow/TrashView;Lcom/jo0sef/flow/Trash$Item;)V

    invoke-virtual {p3, p4}, Landroid/widget/LinearLayout;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    invoke-virtual {p2, p3}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;)V

    return-object p2
.end method
