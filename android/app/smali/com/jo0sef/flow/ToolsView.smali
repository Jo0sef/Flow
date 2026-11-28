.class Lcom/jo0sef/flow/ToolsView;
.super Landroid/widget/FrameLayout;
.source "More.java"


# instance fields
.field final a:Lcom/jo0sef/flow/MainActivity;


# direct methods
.method constructor <init>(Lcom/jo0sef/flow/MainActivity;)V
    .locals 10

    .line 65
    invoke-direct {p0, p1}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;)V

    iput-object p1, p0, Lcom/jo0sef/flow/ToolsView;->a:Lcom/jo0sef/flow/MainActivity;

    invoke-static {}, Lcom/jo0sef/flow/S;->bg()I

    move-result v0

    invoke-virtual {p0, v0}, Lcom/jo0sef/flow/ToolsView;->setBackgroundColor(I)V

    const/4 v0, 0x1

    invoke-virtual {p0, v0}, Lcom/jo0sef/flow/ToolsView;->setClickable(Z)V

    .line 66
    new-instance v1, Landroid/widget/LinearLayout;

    invoke-direct {v1, p1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    invoke-virtual {v1, v0}, Landroid/widget/LinearLayout;->setOrientation(I)V

    const/high16 v2, 0x41a00000    # 20.0f

    invoke-static {v2}, Lcom/jo0sef/flow/Ui;->dp(F)I

    move-result v3

    iget v4, p1, Lcom/jo0sef/flow/MainActivity;->topInset:I

    const/high16 v5, 0x41200000    # 10.0f

    invoke-static {v5}, Lcom/jo0sef/flow/Ui;->dp(F)I

    move-result v5

    add-int/2addr v4, v5

    invoke-static {v2}, Lcom/jo0sef/flow/Ui;->dp(F)I

    move-result v5

    iget v6, p1, Lcom/jo0sef/flow/MainActivity;->bottomInset:I

    invoke-static {v2}, Lcom/jo0sef/flow/Ui;->dp(F)I

    move-result v2

    add-int/2addr v6, v2

    invoke-virtual {v1, v3, v4, v5, v6}, Landroid/widget/LinearLayout;->setPaddingRelative(IIII)V

    .line 67
    new-instance v2, Landroid/widget/LinearLayout;

    invoke-direct {v2, p1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/16 v3, 0x10

    invoke-virtual {v2, v3}, Landroid/widget/LinearLayout;->setGravity(I)V

    const v5, 0x7f020001

    const/high16 v6, 0x42300000    # 44.0f

    const/high16 v7, 0x41c00000    # 24.0f

    invoke-static {}, Lcom/jo0sef/flow/S;->accent()I

    move-result v8

    new-instance v9, Lcom/jo0sef/flow/ToolsView$$ExternalSyntheticLambda2;

    invoke-direct {v9, p0, p1}, Lcom/jo0sef/flow/ToolsView$$ExternalSyntheticLambda2;-><init>(Lcom/jo0sef/flow/ToolsView;Lcom/jo0sef/flow/MainActivity;)V

    move-object v4, p1

    invoke-static/range {v4 .. v9}, Lcom/jo0sef/flow/Ui;->iconBtn(Landroid/content/Context;IFFILandroid/view/View$OnClickListener;)Landroid/widget/ImageView;

    move-result-object v3

    invoke-virtual {v2, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    const-string v3, "Tools"

    invoke-static {v3}, Lcom/jo0sef/flow/S;->t(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    const/high16 v4, 0x41d00000    # 26.0f

    invoke-static {p1, v3, v4, v0}, Lcom/jo0sef/flow/Ui;->tv(Landroid/content/Context;Ljava/lang/String;FZ)Landroid/widget/TextView;

    move-result-object p1

    const/high16 v0, 0x3f800000    # 1.0f

    invoke-static {v0}, Lcom/jo0sef/flow/Ui;->lpw(F)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v0

    invoke-virtual {v2, p1, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    const/4 p1, -0x2

    const/4 v0, -0x1

    invoke-static {v0, p1}, Lcom/jo0sef/flow/Ui;->lp(II)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object p1

    const/4 v3, 0x0

    const/high16 v4, 0x41600000    # 14.0f

    const/high16 v5, -0x3f000000    # -8.0f

    invoke-static {p1, v5, v3, v3, v4}, Lcom/jo0sef/flow/Ui;->margins(Landroid/widget/LinearLayout$LayoutParams;FFFF)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object p1

    invoke-virtual {v1, v2, p1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    const v4, 0x7f020009

    const-string p1, "Convert"

    const-string v2, "\u062a\u062d\u0648\u064a\u0644"

    .line 68
    invoke-static {p1, v2}, Lcom/jo0sef/flow/S;->l(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    const-string p1, "Video to MP4 or audio (M4A)"

    const-string v2, "\u0641\u064a\u062f\u064a\u0648 \u0644\u0640 MP4 \u0623\u0648 \u0635\u0648\u062a (M4A)"

    invoke-static {p1, v2}, Lcom/jo0sef/flow/S;->l(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    const v7, -0xf57b01

    new-instance v8, Lcom/jo0sef/flow/ToolsView$$ExternalSyntheticLambda3;

    invoke-direct {v8, p0}, Lcom/jo0sef/flow/ToolsView$$ExternalSyntheticLambda3;-><init>(Lcom/jo0sef/flow/ToolsView;)V

    move-object v3, p0

    invoke-virtual/range {v3 .. v8}, Lcom/jo0sef/flow/ToolsView;->tool(ILjava/lang/String;Ljava/lang/String;ILjava/lang/Runnable;)Landroid/view/View;

    move-result-object p1

    invoke-virtual {v1, p1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    const v3, 0x7f020017

    const-string p1, "Ringtone"

    const-string v2, "\u0646\u063a\u0645\u0629 \u0631\u0646\u064a\u0646"

    .line 69
    invoke-static {p1, v2}, Lcom/jo0sef/flow/S;->l(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    const-string p1, "Cut 30 seconds and make a ringtone file"

    const-string v2, "\u0642\u0635 30 \u062b\u0627\u0646\u064a\u0629 \u0648\u0627\u0639\u0645\u0644 \u0645\u0644\u0641 \u0646\u063a\u0645\u0629"

    invoke-static {p1, v2}, Lcom/jo0sef/flow/S;->l(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    const v6, -0xc8a1

    new-instance v7, Lcom/jo0sef/flow/ToolsView$$ExternalSyntheticLambda4;

    invoke-direct {v7, p0}, Lcom/jo0sef/flow/ToolsView$$ExternalSyntheticLambda4;-><init>(Lcom/jo0sef/flow/ToolsView;)V

    move-object v2, p0

    invoke-virtual/range {v2 .. v7}, Lcom/jo0sef/flow/ToolsView;->tool(ILjava/lang/String;Ljava/lang/String;ILjava/lang/Runnable;)Landroid/view/View;

    move-result-object p1

    invoke-virtual {v1, p1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    const v3, 0x7f020010

    const-string p1, "Remove background (people)"

    const-string v2, "\u0625\u0632\u0627\u0644\u0629 \u0627\u0644\u062e\u0644\u0641\u064a\u0629 (\u0623\u0634\u062e\u0627\u0635)"

    .line 70
    invoke-static {p1, v2}, Lcom/jo0sef/flow/S;->l(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    const-string p1, "Keeps people only. Objects and animals are not supported."

    const-string v2, "\u0628\u064a\u0633\u064a\u0628 \u0627\u0644\u0623\u0634\u062e\u0627\u0635 \u0628\u0633. \u0627\u0644\u0623\u0634\u064a\u0627\u0621 \u0648\u0627\u0644\u062d\u064a\u0648\u0627\u0646\u0627\u062a \u0645\u0634 \u0645\u062f\u0639\u0648\u0645\u0629."

    invoke-static {p1, v2}, Lcom/jo0sef/flow/S;->l(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    const v6, -0x40a50e

    new-instance v7, Lcom/jo0sef/flow/ToolsView$$ExternalSyntheticLambda5;

    invoke-direct {v7, p0}, Lcom/jo0sef/flow/ToolsView$$ExternalSyntheticLambda5;-><init>(Lcom/jo0sef/flow/ToolsView;)V

    move-object v2, p0

    invoke-virtual/range {v2 .. v7}, Lcom/jo0sef/flow/ToolsView;->tool(ILjava/lang/String;Ljava/lang/String;ILjava/lang/Runnable;)Landroid/view/View;

    move-result-object p1

    invoke-virtual {v1, p1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 71
    new-instance p1, Landroid/widget/FrameLayout$LayoutParams;

    invoke-direct {p1, v0, v0}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    invoke-virtual {p0, v1, p1}, Lcom/jo0sef/flow/ToolsView;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    return-void
.end method

.method static synthetic lambda$media$5(Ljava/io/File;Ljava/io/File;)I
    .locals 2

    .line 80
    invoke-virtual {p1}, Ljava/io/File;->lastModified()J

    move-result-wide v0

    invoke-virtual {p0}, Ljava/io/File;->lastModified()J

    move-result-wide p0

    invoke-static {v0, v1, p0, p1}, Ljava/lang/Long;->compare(JJ)I

    move-result p0

    return p0
.end method

.method static synthetic lambda$pickBg$11(Ljava/io/File;Ljava/io/File;)I
    .locals 2

    .line 108
    invoke-virtual {p1}, Ljava/io/File;->lastModified()J

    move-result-wide v0

    invoke-virtual {p0}, Ljava/io/File;->lastModified()J

    move-result-wide p0

    invoke-static {v0, v1, p0, p1}, Ljava/lang/Long;->compare(JJ)I

    move-result p0

    return p0
.end method

.method static synthetic lambda$ringtone$17(Landroid/widget/TextView;Landroid/widget/SeekBar;)V
    .locals 3

    .line 137
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "Starts at "

    const-string v2, "\u0628\u064a\u0628\u062f\u0623 \u0645\u0646 "

    invoke-static {v1, v2}, Lcom/jo0sef/flow/S;->l(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Landroid/widget/SeekBar;->getProgress()I

    move-result p1

    int-to-double v1, p1

    invoke-static {v1, v2}, Lcom/jo0sef/flow/S;->dur(D)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, "  (30 s)"

    const-string v1, "  (30 \u062b)"

    invoke-static {p1, v1}, Lcom/jo0sef/flow/S;->l(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    return-void
.end method

.method static synthetic lambda$tool$4(Ljava/lang/Runnable;Landroid/view/View;)V
    .locals 0

    .line 77
    invoke-interface {p0}, Ljava/lang/Runnable;->run()V

    return-void
.end method


# virtual methods
.method extract(Ljava/io/File;)V
    .locals 3

    .line 124
    iget-object v0, p0, Lcom/jo0sef/flow/ToolsView;->a:Lcom/jo0sef/flow/MainActivity;

    const-string v1, "Extracting audio..."

    const-string v2, "\u0628\u0637\u0644\u0651\u0639 \u0627\u0644\u0635\u0648\u062a..."

    invoke-static {v1, v2}, Lcom/jo0sef/flow/S;->l(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/jo0sef/flow/Ui;->busy(Landroid/content/Context;Ljava/lang/String;)Landroid/app/AlertDialog;

    move-result-object v0

    .line 125
    new-instance v1, Ljava/lang/Thread;

    new-instance v2, Lcom/jo0sef/flow/ToolsView$$ExternalSyntheticLambda11;

    invoke-direct {v2, p0, p1, v0}, Lcom/jo0sef/flow/ToolsView$$ExternalSyntheticLambda11;-><init>(Lcom/jo0sef/flow/ToolsView;Ljava/io/File;Landroid/app/AlertDialog;)V

    invoke-direct {v1, v2}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;)V

    .line 128
    invoke-virtual {v1}, Ljava/lang/Thread;->start()V

    return-void
.end method

.method synthetic lambda$extract$15$com-jo0sef-flow-ToolsView(Landroid/app/AlertDialog;ZLjava/io/File;)V
    .locals 3

    .line 127
    invoke-virtual {p1}, Landroid/app/AlertDialog;->dismiss()V

    const-string p1, "Tools"

    if-eqz p2, :cond_0

    iget-object p2, p0, Lcom/jo0sef/flow/ToolsView;->a:Lcom/jo0sef/flow/MainActivity;

    invoke-static {p1}, Lcom/jo0sef/flow/S;->t(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "Saved in the Tools folder in My Files:\n"

    const-string v2, "\u0627\u062a\u062d\u0641\u0638 \u0641\u064a \u0641\u0648\u0644\u062f\u0631 Tools \u0641\u064a \u0645\u0644\u0641\u0627\u062a\u064a:\n"

    invoke-static {v1, v2}, Lcom/jo0sef/flow/S;->l(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p3}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object p3

    invoke-virtual {v0, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p3

    invoke-static {p2, p1, p3}, Lcom/jo0sef/flow/Ui;->alert(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)V

    iget-object p1, p0, Lcom/jo0sef/flow/ToolsView;->a:Lcom/jo0sef/flow/MainActivity;

    invoke-virtual {p1}, Lcom/jo0sef/flow/MainActivity;->refreshFiles()V

    goto :goto_0

    :cond_0
    iget-object p2, p0, Lcom/jo0sef/flow/ToolsView;->a:Lcom/jo0sef/flow/MainActivity;

    invoke-static {p1}, Lcom/jo0sef/flow/S;->t(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    const-string p3, "This file\'s audio is not AAC, so it can\'t be extracted without re-encoding."

    const-string v0, "\u0635\u0648\u062a \u0627\u0644\u0645\u0644\u0641 \u062f\u0647 \u0645\u0634 AAC\u060c \u0641\u0645\u064a\u0646\u0641\u0639\u0634 \u064a\u062a\u0637\u0644\u0651\u0639 \u0645\u0646 \u063a\u064a\u0631 \u0625\u0639\u0627\u062f\u0629 \u062a\u0631\u0645\u064a\u0632."

    invoke-static {p3, v0}, Lcom/jo0sef/flow/S;->l(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p3

    invoke-static {p2, p1, p3}, Lcom/jo0sef/flow/Ui;->alert(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)V

    :goto_0
    return-void
.end method

.method synthetic lambda$extract$16$com-jo0sef-flow-ToolsView(Ljava/io/File;Landroid/app/AlertDialog;)V
    .locals 3

    .line 126
    invoke-virtual {p0}, Lcom/jo0sef/flow/ToolsView;->outDir()Ljava/io/File;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p1}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Lcom/jo0sef/flow/S;->baseName(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, ".m4a"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/jo0sef/flow/S;->unique(Ljava/io/File;Ljava/lang/String;)Ljava/io/File;

    move-result-object v0

    invoke-virtual {p1}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v1

    invoke-static {p1, v1}, Lcom/jo0sef/flow/Media;->extractAudio(Ljava/lang/String;Ljava/lang/String;)Z

    move-result p1

    .line 127
    iget-object v1, p0, Lcom/jo0sef/flow/ToolsView;->a:Lcom/jo0sef/flow/MainActivity;

    new-instance v2, Lcom/jo0sef/flow/ToolsView$$ExternalSyntheticLambda12;

    invoke-direct {v2, p0, p2, p1, v0}, Lcom/jo0sef/flow/ToolsView$$ExternalSyntheticLambda12;-><init>(Lcom/jo0sef/flow/ToolsView;Landroid/app/AlertDialog;ZLjava/io/File;)V

    invoke-virtual {v1, v2}, Lcom/jo0sef/flow/MainActivity;->runOnUiThread(Ljava/lang/Runnable;)V

    return-void
.end method

.method synthetic lambda$new$0$com-jo0sef-flow-ToolsView(Lcom/jo0sef/flow/MainActivity;Landroid/view/View;)V
    .locals 0

    .line 67
    invoke-virtual {p1, p0}, Lcom/jo0sef/flow/MainActivity;->closeOverlay(Landroid/view/View;)V

    return-void
.end method

.method synthetic lambda$new$1$com-jo0sef-flow-ToolsView()V
    .locals 0

    .line 68
    invoke-virtual {p0}, Lcom/jo0sef/flow/ToolsView;->pickConvert()V

    return-void
.end method

.method synthetic lambda$new$2$com-jo0sef-flow-ToolsView()V
    .locals 2

    .line 0
    const/4 v0, 0x3

    const/4 v1, 0x1

    .line 69
    invoke-virtual {p0, v0, v1}, Lcom/jo0sef/flow/ToolsView;->pick(II)V

    return-void
.end method

.method synthetic lambda$new$3$com-jo0sef-flow-ToolsView()V
    .locals 0

    .line 70
    invoke-virtual {p0}, Lcom/jo0sef/flow/ToolsView;->pickBg()V

    return-void
.end method

.method synthetic lambda$pick$6$com-jo0sef-flow-ToolsView(ILjava/util/List;I)V
    .locals 0

    .line 0
    if-nez p1, :cond_0

    .line 89
    invoke-interface {p2, p3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/io/File;

    invoke-virtual {p0, p1}, Lcom/jo0sef/flow/ToolsView;->extract(Ljava/io/File;)V

    goto :goto_0

    :cond_0
    invoke-interface {p2, p3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/io/File;

    invoke-virtual {p0, p1}, Lcom/jo0sef/flow/ToolsView;->ringtone(Ljava/io/File;)V

    :goto_0
    return-void
.end method

.method synthetic lambda$pickBg$12$com-jo0sef-flow-ToolsView(Ljava/util/List;I)V
    .locals 0

    .line 111
    invoke-interface {p1, p2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/io/File;

    invoke-virtual {p0, p1}, Lcom/jo0sef/flow/ToolsView;->removeBg(Ljava/io/File;)V

    return-void
.end method

.method synthetic lambda$pickConvert$7$com-jo0sef-flow-ToolsView(Ljava/io/File;I)V
    .locals 0

    .line 0
    if-nez p2, :cond_0

    .line 97
    invoke-virtual {p0, p1}, Lcom/jo0sef/flow/ToolsView;->toMp4(Ljava/io/File;)V

    goto :goto_0

    :cond_0
    invoke-virtual {p0, p1}, Lcom/jo0sef/flow/ToolsView;->extract(Ljava/io/File;)V

    :goto_0
    return-void
.end method

.method synthetic lambda$pickConvert$8$com-jo0sef-flow-ToolsView(Ljava/util/List;I)V
    .locals 6

    .line 96
    invoke-interface {p1, p2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/io/File;

    .line 97
    iget-object p2, p0, Lcom/jo0sef/flow/ToolsView;->a:Lcom/jo0sef/flow/MainActivity;

    const-string v0, "Convert to"

    const-string v1, "\u062d\u0648\u0651\u0644 \u0625\u0644\u0649"

    invoke-static {v0, v1}, Lcom/jo0sef/flow/S;->l(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "MP4 ("

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    const-string v2, "video"

    const-string v3, "\u0641\u064a\u062f\u064a\u0648"

    invoke-static {v2, v3}, Lcom/jo0sef/flow/S;->l(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, ")"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    new-instance v3, Ljava/lang/StringBuilder;

    const-string v4, "M4A ("

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    const-string v4, "audio"

    const-string v5, "\u0635\u0648\u062a"

    invoke-static {v4, v5}, Lcom/jo0sef/flow/S;->l(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    filled-new-array {v1, v2}, [Ljava/lang/String;

    move-result-object v1

    new-instance v2, Lcom/jo0sef/flow/ToolsView$$ExternalSyntheticLambda14;

    invoke-direct {v2, p0, p1}, Lcom/jo0sef/flow/ToolsView$$ExternalSyntheticLambda14;-><init>(Lcom/jo0sef/flow/ToolsView;Ljava/io/File;)V

    invoke-static {p2, v0, v1, v2}, Lcom/jo0sef/flow/Ui;->choose(Landroid/content/Context;Ljava/lang/String;[Ljava/lang/String;Lcom/jo0sef/flow/Ui$Pick;)V

    return-void
.end method

.method synthetic lambda$removeBg$13$com-jo0sef-flow-ToolsView(Landroid/app/AlertDialog;ILjava/io/File;)V
    .locals 3

    .line 117
    invoke-virtual {p1}, Landroid/app/AlertDialog;->dismiss()V

    const/4 p1, 0x1

    const-string v0, "Tools"

    if-ne p2, p1, :cond_0

    .line 118
    iget-object p1, p0, Lcom/jo0sef/flow/ToolsView;->a:Lcom/jo0sef/flow/MainActivity;

    invoke-static {v0}, Lcom/jo0sef/flow/S;->t(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "Saved in the Tools folder in My Files:\n"

    const-string v2, "\u0627\u062a\u062d\u0641\u0638 \u0641\u064a \u0641\u0648\u0644\u062f\u0631 Tools \u0641\u064a \u0645\u0644\u0641\u0627\u062a\u064a:\n"

    invoke-static {v1, v2}, Lcom/jo0sef/flow/S;->l(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p3}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object p3

    invoke-virtual {v0, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p3

    invoke-static {p1, p2, p3}, Lcom/jo0sef/flow/Ui;->alert(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)V

    iget-object p1, p0, Lcom/jo0sef/flow/ToolsView;->a:Lcom/jo0sef/flow/MainActivity;

    invoke-virtual {p1}, Lcom/jo0sef/flow/MainActivity;->refreshFiles()V

    goto :goto_1

    .line 119
    :cond_0
    invoke-virtual {p3}, Ljava/io/File;->delete()Z

    iget-object p1, p0, Lcom/jo0sef/flow/ToolsView;->a:Lcom/jo0sef/flow/MainActivity;

    invoke-static {v0}, Lcom/jo0sef/flow/S;->t(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p3

    if-nez p2, :cond_1

    const-string p2, "No person found in this image. Only people are supported."

    const-string v0, "\u0645\u0641\u064a\u0634 \u0634\u062e\u0635 \u0641\u064a \u0627\u0644\u0635\u0648\u0631\u0629 \u062f\u064a. \u0627\u0644\u0623\u0634\u062e\u0627\u0635 \u0628\u0633 \u0647\u0645\u0627 \u0627\u0644\u0645\u062f\u0639\u0648\u0645\u064a\u0646."

    goto :goto_0

    :cond_1
    const-string p2, "Could not process this image."

    const-string v0, "\u0645\u0639\u0631\u0641\u062a\u0634 \u0623\u0639\u0627\u0644\u062c \u0627\u0644\u0635\u0648\u0631\u0629 \u062f\u064a."

    :goto_0
    invoke-static {p2, v0}, Lcom/jo0sef/flow/S;->l(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2

    invoke-static {p1, p3, p2}, Lcom/jo0sef/flow/Ui;->alert(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)V

    :goto_1
    return-void
.end method

.method synthetic lambda$removeBg$14$com-jo0sef-flow-ToolsView(Ljava/io/File;Landroid/app/AlertDialog;)V
    .locals 3

    .line 116
    invoke-virtual {p0}, Lcom/jo0sef/flow/ToolsView;->outDir()Ljava/io/File;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p1}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Lcom/jo0sef/flow/S;->baseName(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, " cutout.png"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/jo0sef/flow/S;->unique(Ljava/io/File;Ljava/lang/String;)Ljava/io/File;

    move-result-object v0

    iget-object v1, p0, Lcom/jo0sef/flow/ToolsView;->a:Lcom/jo0sef/flow/MainActivity;

    invoke-static {v1, p1, v0}, Lcom/jo0sef/flow/Segmenter;->cutPerson(Landroid/content/Context;Ljava/io/File;Ljava/io/File;)I

    move-result p1

    .line 117
    iget-object v1, p0, Lcom/jo0sef/flow/ToolsView;->a:Lcom/jo0sef/flow/MainActivity;

    new-instance v2, Lcom/jo0sef/flow/ToolsView$$ExternalSyntheticLambda8;

    invoke-direct {v2, p0, p2, p1, v0}, Lcom/jo0sef/flow/ToolsView$$ExternalSyntheticLambda8;-><init>(Lcom/jo0sef/flow/ToolsView;Landroid/app/AlertDialog;ILjava/io/File;)V

    invoke-virtual {v1, v2}, Lcom/jo0sef/flow/MainActivity;->runOnUiThread(Ljava/lang/Runnable;)V

    return-void
.end method

.method synthetic lambda$ringtone$18$com-jo0sef-flow-ToolsView(Ljava/io/File;I)V
    .locals 0

    .line 0
    if-nez p2, :cond_0

    .line 143
    iget-object p2, p0, Lcom/jo0sef/flow/ToolsView;->a:Lcom/jo0sef/flow/MainActivity;

    invoke-static {p2, p1}, Lcom/jo0sef/flow/Actions;->share(Landroid/content/Context;Ljava/io/File;)V

    goto :goto_0

    :cond_0
    iget-object p2, p0, Lcom/jo0sef/flow/ToolsView;->a:Lcom/jo0sef/flow/MainActivity;

    invoke-static {p2, p1}, Lcom/jo0sef/flow/Actions;->saveToDevice(Landroid/content/Context;Ljava/io/File;)V

    :goto_0
    return-void
.end method

.method synthetic lambda$ringtone$19$com-jo0sef-flow-ToolsView(Landroid/app/AlertDialog;ZLjava/io/File;)V
    .locals 2

    .line 143
    invoke-virtual {p1}, Landroid/app/AlertDialog;->dismiss()V

    iget-object p1, p0, Lcom/jo0sef/flow/ToolsView;->a:Lcom/jo0sef/flow/MainActivity;

    if-eqz p2, :cond_0

    invoke-virtual {p1}, Lcom/jo0sef/flow/MainActivity;->refreshFiles()V

    iget-object p1, p0, Lcom/jo0sef/flow/ToolsView;->a:Lcom/jo0sef/flow/MainActivity;

    const-string p2, "Ringtone saved"

    const-string v0, "\u0627\u0644\u0646\u063a\u0645\u0629 \u0627\u062a\u062d\u0641\u0638\u062a"

    invoke-static {p2, v0}, Lcom/jo0sef/flow/S;->l(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2

    const-string v0, "Share"

    invoke-static {v0}, Lcom/jo0sef/flow/S;->t(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const-string v1, "Save to device"

    invoke-static {v1}, Lcom/jo0sef/flow/S;->t(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    filled-new-array {v0, v1}, [Ljava/lang/String;

    move-result-object v0

    new-instance v1, Lcom/jo0sef/flow/ToolsView$$ExternalSyntheticLambda15;

    invoke-direct {v1, p0, p3}, Lcom/jo0sef/flow/ToolsView$$ExternalSyntheticLambda15;-><init>(Lcom/jo0sef/flow/ToolsView;Ljava/io/File;)V

    invoke-static {p1, p2, v0, v1}, Lcom/jo0sef/flow/Ui;->choose(Landroid/content/Context;Ljava/lang/String;[Ljava/lang/String;Lcom/jo0sef/flow/Ui$Pick;)V

    goto :goto_0

    :cond_0
    const-string p2, "Tools"

    invoke-static {p2}, Lcom/jo0sef/flow/S;->t(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2

    const-string p3, "This file\'s audio is not AAC, so it can\'t be cut without re-encoding."

    const-string v0, "\u0635\u0648\u062a \u0627\u0644\u0645\u0644\u0641 \u062f\u0647 \u0645\u0634 AAC\u060c \u0641\u0645\u064a\u0646\u0641\u0639\u0634 \u064a\u062a\u0642\u0637\u0639 \u0645\u0646 \u063a\u064a\u0631 \u0625\u0639\u0627\u062f\u0629 \u062a\u0631\u0645\u064a\u0632."

    invoke-static {p3, v0}, Lcom/jo0sef/flow/S;->l(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p3

    invoke-static {p1, p2, p3}, Lcom/jo0sef/flow/Ui;->alert(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)V

    :goto_0
    return-void
.end method

.method synthetic lambda$ringtone$20$com-jo0sef-flow-ToolsView(Ljava/io/File;ILandroid/app/AlertDialog;)V
    .locals 7

    .line 142
    invoke-virtual {p0}, Lcom/jo0sef/flow/ToolsView;->outDir()Ljava/io/File;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p1}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Lcom/jo0sef/flow/S;->baseName(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, " ringtone.m4a"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/jo0sef/flow/S;->unique(Ljava/io/File;Ljava/lang/String;)Ljava/io/File;

    move-result-object v0

    invoke-virtual {p1}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v2

    int-to-double v3, p2

    add-int/lit8 p2, p2, 0x1e

    int-to-double v5, p2

    invoke-static/range {v1 .. v6}, Lcom/jo0sef/flow/Media;->clipAudio(Ljava/lang/String;Ljava/lang/String;DD)Z

    move-result p1

    .line 143
    iget-object p2, p0, Lcom/jo0sef/flow/ToolsView;->a:Lcom/jo0sef/flow/MainActivity;

    new-instance v1, Lcom/jo0sef/flow/ToolsView$$ExternalSyntheticLambda7;

    invoke-direct {v1, p0, p3, p1, v0}, Lcom/jo0sef/flow/ToolsView$$ExternalSyntheticLambda7;-><init>(Lcom/jo0sef/flow/ToolsView;Landroid/app/AlertDialog;ZLjava/io/File;)V

    invoke-virtual {p2, v1}, Lcom/jo0sef/flow/MainActivity;->runOnUiThread(Ljava/lang/Runnable;)V

    return-void
.end method

.method synthetic lambda$ringtone$21$com-jo0sef-flow-ToolsView(Landroid/widget/SeekBar;Ljava/io/File;Landroid/content/DialogInterface;I)V
    .locals 1

    .line 140
    iget-object p3, p0, Lcom/jo0sef/flow/ToolsView;->a:Lcom/jo0sef/flow/MainActivity;

    const-string p4, "Creating..."

    const-string v0, "\u0628\u0639\u0645\u0644..."

    invoke-static {p4, v0}, Lcom/jo0sef/flow/S;->l(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p4

    invoke-static {p3, p4}, Lcom/jo0sef/flow/Ui;->busy(Landroid/content/Context;Ljava/lang/String;)Landroid/app/AlertDialog;

    move-result-object p3

    invoke-virtual {p1}, Landroid/widget/SeekBar;->getProgress()I

    move-result p1

    .line 141
    new-instance p4, Ljava/lang/Thread;

    new-instance v0, Lcom/jo0sef/flow/ToolsView$$ExternalSyntheticLambda6;

    invoke-direct {v0, p0, p2, p1, p3}, Lcom/jo0sef/flow/ToolsView$$ExternalSyntheticLambda6;-><init>(Lcom/jo0sef/flow/ToolsView;Ljava/io/File;ILandroid/app/AlertDialog;)V

    invoke-direct {p4, v0}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;)V

    .line 144
    invoke-virtual {p4}, Ljava/lang/Thread;->start()V

    return-void
.end method

.method synthetic lambda$toMp4$10$com-jo0sef-flow-ToolsView(Ljava/io/File;Landroid/app/AlertDialog;)V
    .locals 3

    .line 103
    invoke-virtual {p0}, Lcom/jo0sef/flow/ToolsView;->outDir()Ljava/io/File;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p1}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Lcom/jo0sef/flow/S;->baseName(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, ".mp4"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/jo0sef/flow/S;->unique(Ljava/io/File;Ljava/lang/String;)Ljava/io/File;

    move-result-object v0

    invoke-virtual {p1}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Lcom/jo0sef/flow/Media;->remuxAll(Ljava/lang/String;Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_0

    invoke-virtual {v0}, Ljava/io/File;->delete()Z

    invoke-virtual {p1}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v1

    invoke-static {}, Lcom/jo0sef/flow/S;->tempDir()Ljava/io/File;

    move-result-object v2

    invoke-static {p1, v1, v2}, Lcom/jo0sef/flow/Transcoder;->toMp4(Ljava/lang/String;Ljava/lang/String;Ljava/io/File;)Z

    move-result v1

    .line 104
    :cond_0
    iget-object p1, p0, Lcom/jo0sef/flow/ToolsView;->a:Lcom/jo0sef/flow/MainActivity;

    new-instance v2, Lcom/jo0sef/flow/ToolsView$$ExternalSyntheticLambda19;

    invoke-direct {v2, p0, p2, v1, v0}, Lcom/jo0sef/flow/ToolsView$$ExternalSyntheticLambda19;-><init>(Lcom/jo0sef/flow/ToolsView;Landroid/app/AlertDialog;ZLjava/io/File;)V

    invoke-virtual {p1, v2}, Lcom/jo0sef/flow/MainActivity;->runOnUiThread(Ljava/lang/Runnable;)V

    return-void
.end method

.method synthetic lambda$toMp4$9$com-jo0sef-flow-ToolsView(Landroid/app/AlertDialog;ZLjava/io/File;)V
    .locals 3

    .line 104
    invoke-virtual {p1}, Landroid/app/AlertDialog;->dismiss()V

    const-string p1, "Tools"

    if-eqz p2, :cond_0

    iget-object p2, p0, Lcom/jo0sef/flow/ToolsView;->a:Lcom/jo0sef/flow/MainActivity;

    invoke-static {p1}, Lcom/jo0sef/flow/S;->t(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "Saved in the Tools folder in My Files:\n"

    const-string v2, "\u0627\u062a\u062d\u0641\u0638 \u0641\u064a \u0641\u0648\u0644\u062f\u0631 Tools \u0641\u064a \u0645\u0644\u0641\u0627\u062a\u064a:\n"

    invoke-static {v1, v2}, Lcom/jo0sef/flow/S;->l(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p3}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object p3

    invoke-virtual {v0, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p3

    invoke-static {p2, p1, p3}, Lcom/jo0sef/flow/Ui;->alert(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)V

    iget-object p1, p0, Lcom/jo0sef/flow/ToolsView;->a:Lcom/jo0sef/flow/MainActivity;

    invoke-virtual {p1}, Lcom/jo0sef/flow/MainActivity;->refreshFiles()V

    goto :goto_0

    :cond_0
    invoke-virtual {p3}, Ljava/io/File;->delete()Z

    iget-object p2, p0, Lcom/jo0sef/flow/ToolsView;->a:Lcom/jo0sef/flow/MainActivity;

    invoke-static {p1}, Lcom/jo0sef/flow/S;->t(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    const-string p3, "This phone could not convert the file (its codec is not supported here)."

    const-string v0, "\u0627\u0644\u0645\u0648\u0628\u0627\u064a\u0644 \u062f\u0647 \u0645\u0639\u0631\u0641\u0634 \u064a\u062d\u0648\u0651\u0644 \u0627\u0644\u0645\u0644\u0641 (\u0627\u0644\u0643\u0648\u062f\u0643 \u0645\u0634 \u0645\u062f\u0639\u0648\u0645 \u0639\u0646\u062f\u0647)."

    invoke-static {p3, v0}, Lcom/jo0sef/flow/S;->l(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p3

    invoke-static {p2, p1, p3}, Lcom/jo0sef/flow/Ui;->alert(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)V

    :goto_0
    return-void
.end method

.method media(II)Ljava/util/List;
    .locals 7
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(II)",
            "Ljava/util/List<",
            "Ljava/io/File;",
            ">;"
        }
    .end annotation

    .line 80
    new-instance v6, Ljava/util/ArrayList;

    invoke-direct {v6}, Ljava/util/ArrayList;-><init>()V

    invoke-static {}, Lcom/jo0sef/flow/S;->docs()Ljava/io/File;

    move-result-object v1

    const/4 v5, 0x0

    move-object v0, p0

    move-object v2, v6

    move v3, p1

    move v4, p2

    invoke-virtual/range {v0 .. v5}, Lcom/jo0sef/flow/ToolsView;->walk(Ljava/io/File;Ljava/util/List;III)V

    new-instance p1, Lcom/jo0sef/flow/ToolsView$$ExternalSyntheticLambda13;

    invoke-direct {p1}, Lcom/jo0sef/flow/ToolsView$$ExternalSyntheticLambda13;-><init>()V

    invoke-static {v6, p1}, Ljava/util/Collections;->sort(Ljava/util/List;Ljava/util/Comparator;)V

    invoke-interface {v6}, Ljava/util/List;->size()I

    move-result p1

    const/16 p2, 0x96

    if-le p1, p2, :cond_0

    const/4 p1, 0x0

    invoke-interface {v6, p1, p2}, Ljava/util/List;->subList(II)Ljava/util/List;

    move-result-object v6

    :cond_0
    return-object v6
.end method

.method outDir()Ljava/io/File;
    .locals 3

    .line 122
    new-instance v0, Ljava/io/File;

    invoke-static {}, Lcom/jo0sef/flow/S;->docs()Ljava/io/File;

    move-result-object v1

    const-string v2, "Tools"

    invoke-direct {v0, v1, v2}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/io/File;->mkdirs()Z

    return-object v0
.end method

.method pick(II)V
    .locals 4

    const/4 p1, 0x1

    if-ne p2, p1, :cond_0

    const/4 p1, 0x3

    goto :goto_0

    :cond_0
    const/4 p1, -0x1

    :goto_0
    const/4 v0, 0x2

    .line 87
    invoke-virtual {p0, v0, p1}, Lcom/jo0sef/flow/ToolsView;->media(II)Ljava/util/List;

    move-result-object p1

    invoke-interface {p1}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_1

    iget-object p1, p0, Lcom/jo0sef/flow/ToolsView;->a:Lcom/jo0sef/flow/MainActivity;

    const-string p2, "Tools"

    invoke-static {p2}, Lcom/jo0sef/flow/S;->t(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2

    const-string v0, "No matching files in My Files."

    const-string v1, "\u0645\u0641\u064a\u0634 \u0645\u0644\u0641\u0627\u062a \u0645\u0646\u0627\u0633\u0628\u0629 \u0641\u064a \u0645\u0644\u0641\u0627\u062a\u064a."

    invoke-static {v0, v1}, Lcom/jo0sef/flow/S;->l(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-static {p1, p2, v0}, Lcom/jo0sef/flow/Ui;->alert(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)V

    return-void

    .line 88
    :cond_1
    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result v0

    new-array v1, v0, [Ljava/lang/String;

    const/4 v2, 0x0

    :goto_1
    if-ge v2, v0, :cond_2

    invoke-interface {p1, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/io/File;

    invoke-virtual {v3}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v3

    invoke-static {v3}, Lcom/jo0sef/flow/S;->cleanTitle(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    aput-object v3, v1, v2

    add-int/lit8 v2, v2, 0x1

    goto :goto_1

    .line 89
    :cond_2
    iget-object v0, p0, Lcom/jo0sef/flow/ToolsView;->a:Lcom/jo0sef/flow/MainActivity;

    const-string v2, "Choose a file"

    const-string v3, "\u0627\u062e\u062a\u0627\u0631 \u0645\u0644\u0641"

    invoke-static {v2, v3}, Lcom/jo0sef/flow/S;->l(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    new-instance v3, Lcom/jo0sef/flow/ToolsView$$ExternalSyntheticLambda0;

    invoke-direct {v3, p0, p2, p1}, Lcom/jo0sef/flow/ToolsView$$ExternalSyntheticLambda0;-><init>(Lcom/jo0sef/flow/ToolsView;ILjava/util/List;)V

    invoke-static {v0, v2, v1, v3}, Lcom/jo0sef/flow/Ui;->choose(Landroid/content/Context;Ljava/lang/String;[Ljava/lang/String;Lcom/jo0sef/flow/Ui$Pick;)V

    return-void
.end method

.method pickBg()V
    .locals 7

    .line 108
    new-instance v6, Ljava/util/ArrayList;

    invoke-direct {v6}, Ljava/util/ArrayList;-><init>()V

    invoke-static {}, Lcom/jo0sef/flow/S;->docs()Ljava/io/File;

    move-result-object v1

    const/4 v3, 0x1

    const/4 v4, 0x1

    const/4 v5, 0x0

    move-object v0, p0

    move-object v2, v6

    invoke-virtual/range {v0 .. v5}, Lcom/jo0sef/flow/ToolsView;->walk(Ljava/io/File;Ljava/util/List;III)V

    new-instance v0, Lcom/jo0sef/flow/ToolsView$$ExternalSyntheticLambda17;

    invoke-direct {v0}, Lcom/jo0sef/flow/ToolsView$$ExternalSyntheticLambda17;-><init>()V

    invoke-static {v6, v0}, Ljava/util/Collections;->sort(Ljava/util/List;Ljava/util/Comparator;)V

    invoke-interface {v6}, Ljava/util/List;->size()I

    move-result v0

    const/4 v1, 0x0

    const/16 v2, 0x96

    if-le v0, v2, :cond_0

    invoke-interface {v6, v1, v2}, Ljava/util/List;->subList(II)Ljava/util/List;

    move-result-object v6

    .line 109
    :cond_0
    invoke-interface {v6}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_1

    iget-object v0, p0, Lcom/jo0sef/flow/ToolsView;->a:Lcom/jo0sef/flow/MainActivity;

    const-string v1, "Tools"

    invoke-static {v1}, Lcom/jo0sef/flow/S;->t(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    const-string v2, "No images in My Files."

    const-string v3, "\u0645\u0641\u064a\u0634 \u0635\u0648\u0631 \u0641\u064a \u0645\u0644\u0641\u0627\u062a\u064a."

    invoke-static {v2, v3}, Lcom/jo0sef/flow/S;->l(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-static {v0, v1, v2}, Lcom/jo0sef/flow/Ui;->alert(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)V

    return-void

    .line 110
    :cond_1
    invoke-interface {v6}, Ljava/util/List;->size()I

    move-result v0

    new-array v2, v0, [Ljava/lang/String;

    :goto_0
    if-ge v1, v0, :cond_2

    invoke-interface {v6, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/io/File;

    invoke-virtual {v3}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v3

    invoke-static {v3}, Lcom/jo0sef/flow/S;->cleanTitle(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    aput-object v3, v2, v1

    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 111
    :cond_2
    iget-object v0, p0, Lcom/jo0sef/flow/ToolsView;->a:Lcom/jo0sef/flow/MainActivity;

    const-string v1, "Choose an image"

    const-string v3, "\u0627\u062e\u062a\u0627\u0631 \u0635\u0648\u0631\u0629"

    invoke-static {v1, v3}, Lcom/jo0sef/flow/S;->l(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    new-instance v3, Lcom/jo0sef/flow/ToolsView$$ExternalSyntheticLambda18;

    invoke-direct {v3, p0, v6}, Lcom/jo0sef/flow/ToolsView$$ExternalSyntheticLambda18;-><init>(Lcom/jo0sef/flow/ToolsView;Ljava/util/List;)V

    invoke-static {v0, v1, v2, v3}, Lcom/jo0sef/flow/Ui;->choose(Landroid/content/Context;Ljava/lang/String;[Ljava/lang/String;Lcom/jo0sef/flow/Ui$Pick;)V

    return-void
.end method

.method pickConvert()V
    .locals 5

    const/4 v0, 0x2

    const/4 v1, 0x3

    .line 93
    invoke-virtual {p0, v0, v1}, Lcom/jo0sef/flow/ToolsView;->media(II)Ljava/util/List;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_0

    iget-object v0, p0, Lcom/jo0sef/flow/ToolsView;->a:Lcom/jo0sef/flow/MainActivity;

    const-string v1, "Tools"

    invoke-static {v1}, Lcom/jo0sef/flow/S;->t(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    const-string v2, "No matching files in My Files."

    const-string v3, "\u0645\u0641\u064a\u0634 \u0645\u0644\u0641\u0627\u062a \u0645\u0646\u0627\u0633\u0628\u0629 \u0641\u064a \u0645\u0644\u0641\u0627\u062a\u064a."

    invoke-static {v2, v3}, Lcom/jo0sef/flow/S;->l(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-static {v0, v1, v2}, Lcom/jo0sef/flow/Ui;->alert(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)V

    return-void

    .line 94
    :cond_0
    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v1

    new-array v2, v1, [Ljava/lang/String;

    const/4 v3, 0x0

    :goto_0
    if-ge v3, v1, :cond_1

    invoke-interface {v0, v3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/io/File;

    invoke-virtual {v4}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v4

    invoke-static {v4}, Lcom/jo0sef/flow/S;->cleanTitle(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    aput-object v4, v2, v3

    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    .line 95
    :cond_1
    iget-object v1, p0, Lcom/jo0sef/flow/ToolsView;->a:Lcom/jo0sef/flow/MainActivity;

    const-string v3, "Choose a file"

    const-string v4, "\u0627\u062e\u062a\u0627\u0631 \u0645\u0644\u0641"

    invoke-static {v3, v4}, Lcom/jo0sef/flow/S;->l(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    new-instance v4, Lcom/jo0sef/flow/ToolsView$$ExternalSyntheticLambda1;

    invoke-direct {v4, p0, v0}, Lcom/jo0sef/flow/ToolsView$$ExternalSyntheticLambda1;-><init>(Lcom/jo0sef/flow/ToolsView;Ljava/util/List;)V

    invoke-static {v1, v3, v2, v4}, Lcom/jo0sef/flow/Ui;->choose(Landroid/content/Context;Ljava/lang/String;[Ljava/lang/String;Lcom/jo0sef/flow/Ui$Pick;)V

    return-void
.end method

.method removeBg(Ljava/io/File;)V
    .locals 3

    .line 114
    iget-object v0, p0, Lcom/jo0sef/flow/ToolsView;->a:Lcom/jo0sef/flow/MainActivity;

    const-string v1, "Removing background..."

    const-string v2, "\u0628\u0634\u064a\u0644 \u0627\u0644\u062e\u0644\u0641\u064a\u0629..."

    invoke-static {v1, v2}, Lcom/jo0sef/flow/S;->l(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/jo0sef/flow/Ui;->busy(Landroid/content/Context;Ljava/lang/String;)Landroid/app/AlertDialog;

    move-result-object v0

    .line 115
    new-instance v1, Ljava/lang/Thread;

    new-instance v2, Lcom/jo0sef/flow/ToolsView$$ExternalSyntheticLambda21;

    invoke-direct {v2, p0, p1, v0}, Lcom/jo0sef/flow/ToolsView$$ExternalSyntheticLambda21;-><init>(Lcom/jo0sef/flow/ToolsView;Ljava/io/File;Landroid/app/AlertDialog;)V

    invoke-direct {v1, v2}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;)V

    .line 120
    invoke-virtual {v1}, Ljava/lang/Thread;->start()V

    return-void
.end method

.method ringtone(Ljava/io/File;)V
    .locals 7

    .line 131
    new-instance v0, Landroid/media/MediaMetadataRetriever;

    invoke-direct {v0}, Landroid/media/MediaMetadataRetriever;-><init>()V

    const/4 v1, 0x0

    .line 132
    :try_start_0
    invoke-virtual {p1}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Landroid/media/MediaMetadataRetriever;->setDataSource(Ljava/lang/String;)V

    const/16 v2, 0x9

    invoke-virtual {v0, v2}, Landroid/media/MediaMetadataRetriever;->extractMetadata(I)Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v2
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_1
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :try_start_1
    invoke-virtual {v0}, Landroid/media/MediaMetadataRetriever;->release()V
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_3

    goto :goto_0

    :catchall_0
    move-exception p1

    :try_start_2
    invoke-virtual {v0}, Landroid/media/MediaMetadataRetriever;->release()V
    :try_end_2
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_0

    :catch_0
    throw p1

    :catch_1
    :try_start_3
    invoke-virtual {v0}, Landroid/media/MediaMetadataRetriever;->release()V
    :try_end_3
    .catch Ljava/lang/Exception; {:try_start_3 .. :try_end_3} :catch_2

    :catch_2
    move v2, v1

    .line 133
    :catch_3
    :goto_0
    div-int/lit16 v2, v2, 0x3e8

    add-int/lit8 v2, v2, -0x1e

    invoke-static {v1, v2}, Ljava/lang/Math;->max(II)I

    move-result v0

    .line 134
    new-instance v2, Landroid/widget/LinearLayout;

    iget-object v3, p0, Lcom/jo0sef/flow/ToolsView;->a:Lcom/jo0sef/flow/MainActivity;

    invoke-direct {v2, v3}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/4 v3, 0x1

    invoke-virtual {v2, v3}, Landroid/widget/LinearLayout;->setOrientation(I)V

    const/high16 v4, 0x41b00000    # 22.0f

    invoke-static {v4}, Lcom/jo0sef/flow/Ui;->dp(F)I

    move-result v5

    const/high16 v6, 0x41200000    # 10.0f

    invoke-static {v6}, Lcom/jo0sef/flow/Ui;->dp(F)I

    move-result v6

    invoke-static {v4}, Lcom/jo0sef/flow/Ui;->dp(F)I

    move-result v4

    invoke-virtual {v2, v5, v6, v4, v1}, Landroid/widget/LinearLayout;->setPaddingRelative(IIII)V

    .line 135
    iget-object v1, p0, Lcom/jo0sef/flow/ToolsView;->a:Lcom/jo0sef/flow/MainActivity;

    invoke-static {}, Lcom/jo0sef/flow/S;->light()Z

    move-result v4

    if-eqz v4, :cond_0

    const/high16 v4, -0x1000000

    goto :goto_1

    :cond_0
    const/4 v4, -0x1

    :goto_1
    const-string v5, ""

    const/high16 v6, 0x41700000    # 15.0f

    invoke-static {v1, v5, v6, v3, v4}, Lcom/jo0sef/flow/Ui;->tv(Landroid/content/Context;Ljava/lang/String;FZI)Landroid/widget/TextView;

    move-result-object v1

    invoke-virtual {v2, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 136
    new-instance v4, Landroid/widget/SeekBar;

    iget-object v5, p0, Lcom/jo0sef/flow/ToolsView;->a:Lcom/jo0sef/flow/MainActivity;

    invoke-direct {v4, v5}, Landroid/widget/SeekBar;-><init>(Landroid/content/Context;)V

    invoke-static {v3, v0}, Ljava/lang/Math;->max(II)I

    move-result v0

    invoke-virtual {v4, v0}, Landroid/widget/SeekBar;->setMax(I)V

    invoke-virtual {v2, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 137
    new-instance v0, Lcom/jo0sef/flow/ToolsView$$ExternalSyntheticLambda9;

    invoke-direct {v0, v1, v4}, Lcom/jo0sef/flow/ToolsView$$ExternalSyntheticLambda9;-><init>(Landroid/widget/TextView;Landroid/widget/SeekBar;)V

    invoke-interface {v0}, Ljava/lang/Runnable;->run()V

    .line 138
    new-instance v1, Lcom/jo0sef/flow/ToolsView$1;

    invoke-direct {v1, p0, v0}, Lcom/jo0sef/flow/ToolsView$1;-><init>(Lcom/jo0sef/flow/ToolsView;Ljava/lang/Runnable;)V

    invoke-virtual {v4, v1}, Landroid/widget/SeekBar;->setOnSeekBarChangeListener(Landroid/widget/SeekBar$OnSeekBarChangeListener;)V

    .line 139
    iget-object v0, p0, Lcom/jo0sef/flow/ToolsView;->a:Lcom/jo0sef/flow/MainActivity;

    invoke-static {v0}, Lcom/jo0sef/flow/Ui;->builder(Landroid/content/Context;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    const-string v1, "Ringtone"

    const-string v3, "\u0646\u063a\u0645\u0629"

    invoke-static {v1, v3}, Lcom/jo0sef/flow/S;->l(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    invoke-virtual {v0, v2}, Landroid/app/AlertDialog$Builder;->setView(Landroid/view/View;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    const-string v1, "Create"

    const-string v2, "\u0627\u0639\u0645\u0644"

    invoke-static {v1, v2}, Lcom/jo0sef/flow/S;->l(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    new-instance v2, Lcom/jo0sef/flow/ToolsView$$ExternalSyntheticLambda10;

    invoke-direct {v2, p0, v4, p1}, Lcom/jo0sef/flow/ToolsView$$ExternalSyntheticLambda10;-><init>(Lcom/jo0sef/flow/ToolsView;Landroid/widget/SeekBar;Ljava/io/File;)V

    invoke-virtual {v0, v1, v2}, Landroid/app/AlertDialog$Builder;->setPositiveButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object p1

    const-string v0, "Cancel"

    .line 145
    invoke-static {v0}, Lcom/jo0sef/flow/S;->t(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const/4 v1, 0x0

    invoke-virtual {p1, v0, v1}, Landroid/app/AlertDialog$Builder;->setNegativeButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object p1

    invoke-virtual {p1}, Landroid/app/AlertDialog$Builder;->create()Landroid/app/AlertDialog;

    move-result-object p1

    .line 139
    invoke-static {p1}, Lcom/jo0sef/flow/Ui;->show(Landroid/app/AlertDialog;)Landroid/app/AlertDialog;

    return-void
.end method

.method toMp4(Ljava/io/File;)V
    .locals 3

    .line 101
    iget-object v0, p0, Lcom/jo0sef/flow/ToolsView;->a:Lcom/jo0sef/flow/MainActivity;

    const-string v1, "Converting... this can take a while for long videos."

    const-string v2, "\u0628\u062d\u0648\u0651\u0644... \u0645\u0645\u0643\u0646 \u064a\u0627\u062e\u062f \u0648\u0642\u062a \u0645\u0639 \u0627\u0644\u0641\u064a\u062f\u064a\u0648\u0647\u0627\u062a \u0627\u0644\u0637\u0648\u064a\u0644\u0629."

    invoke-static {v1, v2}, Lcom/jo0sef/flow/S;->l(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/jo0sef/flow/Ui;->busy(Landroid/content/Context;Ljava/lang/String;)Landroid/app/AlertDialog;

    move-result-object v0

    .line 102
    new-instance v1, Ljava/lang/Thread;

    new-instance v2, Lcom/jo0sef/flow/ToolsView$$ExternalSyntheticLambda20;

    invoke-direct {v2, p0, p1, v0}, Lcom/jo0sef/flow/ToolsView$$ExternalSyntheticLambda20;-><init>(Lcom/jo0sef/flow/ToolsView;Ljava/io/File;Landroid/app/AlertDialog;)V

    invoke-direct {v1, v2}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;)V

    .line 105
    invoke-virtual {v1}, Ljava/lang/Thread;->start()V

    return-void
.end method

.method tool(ILjava/lang/String;Ljava/lang/String;ILjava/lang/Runnable;)Landroid/view/View;
    .locals 6

    .line 74
    new-instance v0, Landroid/widget/LinearLayout;

    iget-object v1, p0, Lcom/jo0sef/flow/ToolsView;->a:Lcom/jo0sef/flow/MainActivity;

    invoke-direct {v0, v1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/16 v1, 0x10

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setGravity(I)V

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

    const/high16 v1, 0x41b00000    # 22.0f

    invoke-static {v0, v1}, Lcom/jo0sef/flow/Ui;->glass(Landroid/view/View;F)V

    .line 75
    new-instance v1, Landroid/widget/FrameLayout;

    iget-object v2, p0, Lcom/jo0sef/flow/ToolsView;->a:Lcom/jo0sef/flow/MainActivity;

    invoke-direct {v1, v2}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;)V

    const v2, 0x3e6147ae    # 0.22f

    invoke-static {p4, v2}, Lcom/jo0sef/flow/S;->alpha(IF)I

    move-result v2

    const/high16 v3, 0x41600000    # 14.0f

    invoke-static {v1, v2, v3}, Lcom/jo0sef/flow/Ui;->pill(Landroid/view/View;IF)V

    iget-object v2, p0, Lcom/jo0sef/flow/ToolsView;->a:Lcom/jo0sef/flow/MainActivity;

    const/high16 v4, 0x41d00000    # 26.0f

    invoke-static {v2, p1, v4, p4}, Lcom/jo0sef/flow/Ui;->icon(Landroid/content/Context;IFI)Landroid/widget/ImageView;

    move-result-object p1

    new-instance p4, Landroid/widget/FrameLayout$LayoutParams;

    invoke-static {v4}, Lcom/jo0sef/flow/Ui;->dp(F)I

    move-result v2

    invoke-static {v4}, Lcom/jo0sef/flow/Ui;->dp(F)I

    move-result v4

    const/16 v5, 0x11

    invoke-direct {p4, v2, v4, v5}, Landroid/widget/FrameLayout$LayoutParams;-><init>(III)V

    invoke-virtual {v1, p1, p4}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    const/high16 p1, 0x42500000    # 52.0f

    invoke-static {p1}, Lcom/jo0sef/flow/Ui;->dp(F)I

    move-result p4

    invoke-static {p1}, Lcom/jo0sef/flow/Ui;->dp(F)I

    move-result p1

    invoke-static {p4, p1}, Lcom/jo0sef/flow/Ui;->lp(II)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object p1

    invoke-virtual {v0, v1, p1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 76
    new-instance p1, Landroid/widget/LinearLayout;

    iget-object p4, p0, Lcom/jo0sef/flow/ToolsView;->a:Lcom/jo0sef/flow/MainActivity;

    invoke-direct {p1, p4}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/4 p4, 0x1

    invoke-virtual {p1, p4}, Landroid/widget/LinearLayout;->setOrientation(I)V

    invoke-static {v3}, Lcom/jo0sef/flow/Ui;->dp(F)I

    move-result v1

    const/4 v2, 0x0

    invoke-virtual {p1, v1, v2, v2, v2}, Landroid/widget/LinearLayout;->setPaddingRelative(IIII)V

    iget-object v1, p0, Lcom/jo0sef/flow/ToolsView;->a:Lcom/jo0sef/flow/MainActivity;

    const/high16 v3, 0x41880000    # 17.0f

    invoke-static {v1, p2, v3, p4}, Lcom/jo0sef/flow/Ui;->tv(Landroid/content/Context;Ljava/lang/String;FZ)Landroid/widget/TextView;

    move-result-object p2

    invoke-virtual {p1, p2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    iget-object p2, p0, Lcom/jo0sef/flow/ToolsView;->a:Lcom/jo0sef/flow/MainActivity;

    invoke-static {}, Lcom/jo0sef/flow/S;->sub()I

    move-result p4

    const/high16 v1, 0x41400000    # 12.0f

    invoke-static {p2, p3, v1, v2, p4}, Lcom/jo0sef/flow/Ui;->tv(Landroid/content/Context;Ljava/lang/String;FZI)Landroid/widget/TextView;

    move-result-object p2

    const/4 p3, -0x2

    invoke-static {p3, p3}, Lcom/jo0sef/flow/Ui;->lp(II)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object p4

    const/4 v2, 0x0

    const/high16 v3, 0x40800000    # 4.0f

    invoke-static {p4, v2, v3, v2, v2}, Lcom/jo0sef/flow/Ui;->margins(Landroid/widget/LinearLayout$LayoutParams;FFFF)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object p4

    invoke-virtual {p1, p2, p4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    const/high16 p2, 0x3f800000    # 1.0f

    invoke-static {p2}, Lcom/jo0sef/flow/Ui;->lpw(F)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object p2

    invoke-virtual {v0, p1, p2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 77
    new-instance p1, Lcom/jo0sef/flow/ToolsView$$ExternalSyntheticLambda16;

    invoke-direct {p1, p5}, Lcom/jo0sef/flow/ToolsView$$ExternalSyntheticLambda16;-><init>(Ljava/lang/Runnable;)V

    invoke-virtual {v0, p1}, Landroid/widget/LinearLayout;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    const/4 p1, -0x1

    invoke-static {p1, p3}, Lcom/jo0sef/flow/Ui;->lp(II)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object p1

    invoke-static {v1}, Lcom/jo0sef/flow/Ui;->dp(F)I

    move-result p2

    iput p2, p1, Landroid/widget/LinearLayout$LayoutParams;->bottomMargin:I

    invoke-virtual {v0, p1}, Landroid/widget/LinearLayout;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    return-object v0
.end method

.method walk(Ljava/io/File;Ljava/util/List;III)V
    .locals 8
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/io/File;",
            "Ljava/util/List<",
            "Ljava/io/File;",
            ">;III)V"
        }
    .end annotation

    .line 83
    invoke-virtual {p1}, Ljava/io/File;->listFiles()[Ljava/io/File;

    move-result-object p1

    if-eqz p1, :cond_5

    const/4 v0, 0x5

    if-le p5, v0, :cond_0

    goto :goto_2

    .line 84
    :cond_0
    array-length v0, p1

    const/4 v1, 0x0

    :goto_0
    if-ge v1, v0, :cond_5

    aget-object v3, p1, v1

    invoke-virtual {v3}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v2

    const-string v4, "."

    invoke-virtual {v2, v4}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_1

    goto :goto_1

    :cond_1
    invoke-virtual {v3}, Ljava/io/File;->isDirectory()Z

    move-result v2

    if-eqz v2, :cond_2

    add-int/lit8 v7, p5, 0x1

    move-object v2, p0

    move-object v4, p2

    move v5, p3

    move v6, p4

    invoke-virtual/range {v2 .. v7}, Lcom/jo0sef/flow/ToolsView;->walk(Ljava/io/File;Ljava/util/List;III)V

    goto :goto_1

    :cond_2
    invoke-static {v3}, Lcom/jo0sef/flow/S;->kind(Ljava/io/File;)I

    move-result v2

    if-eq v2, p3, :cond_3

    if-ne v2, p4, :cond_4

    :cond_3
    invoke-interface {p2, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :cond_4
    :goto_1
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_5
    :goto_2
    return-void
.end method
