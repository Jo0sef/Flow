.class Lcom/jo0sef/flow/FilesScreen;
.super Lcom/jo0sef/flow/Screen;
.source "FilesScreen.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/jo0sef/flow/FilesScreen$H;
    }
.end annotation


# instance fields
.field ad:Lcom/jo0sef/flow/Adp;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/jo0sef/flow/Adp<",
            "Ljava/io/File;",
            ">;"
        }
    .end annotation
.end field

.field again:Z

.field backBtn:Landroid/widget/ImageView;

.field chips:Landroid/widget/LinearLayout;

.field dir:Ljava/io/File;

.field empty:Landroid/widget/LinearLayout;

.field emptyS:Landroid/widget/TextView;

.field emptyT:Landroid/widget/TextView;

.field filter:I

.field loading:Z

.field lv:Landroid/widget/ListView;

.field query:Ljava/lang/String;

.field final sel:Ljava/util/Set;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field selBtn:Landroid/widget/TextView;

.field selecting:Z

.field shown:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ljava/io/File;",
            ">;"
        }
    .end annotation
.end field

.field sortBtn:Landroid/widget/ImageView;

.field title:Landroid/widget/TextView;

.field trashBtn:Landroid/widget/ImageView;


# direct methods
.method constructor <init>(Lcom/jo0sef/flow/MainActivity;)V
    .locals 0

    .line 32
    invoke-direct {p0, p1}, Lcom/jo0sef/flow/Screen;-><init>(Lcom/jo0sef/flow/MainActivity;)V

    const-string p1, ""

    .line 30
    iput-object p1, p0, Lcom/jo0sef/flow/FilesScreen;->query:Ljava/lang/String;

    new-instance p1, Ljava/util/HashSet;

    invoke-direct {p1}, Ljava/util/HashSet;-><init>()V

    iput-object p1, p0, Lcom/jo0sef/flow/FilesScreen;->sel:Ljava/util/Set;

    .line 31
    new-instance p1, Ljava/util/ArrayList;

    invoke-direct {p1}, Ljava/util/ArrayList;-><init>()V

    iput-object p1, p0, Lcom/jo0sef/flow/FilesScreen;->shown:Ljava/util/List;

    .line 32
    invoke-static {}, Lcom/jo0sef/flow/S;->docs()Ljava/io/File;

    move-result-object p1

    iput-object p1, p0, Lcom/jo0sef/flow/FilesScreen;->dir:Ljava/io/File;

    return-void
.end method

.method static synthetic lambda$fetchCovers$37(Lcom/jo0sef/flow/Covers$Job;Landroid/content/DialogInterface;I)V
    .locals 0

    const/4 p1, 0x1

    .line 260
    iput-boolean p1, p0, Lcom/jo0sef/flow/Covers$Job;->cancel:Z

    return-void
.end method

.method static synthetic lambda$fetchCovers$38(Landroid/app/AlertDialog;Ljava/lang/String;)V
    .locals 0

    .line 268
    invoke-virtual {p0, p1}, Landroid/app/AlertDialog;->setMessage(Ljava/lang/CharSequence;)V

    return-void
.end method

.method static synthetic lambda$menu$26(Ljava/util/List;I)V
    .locals 0

    .line 189
    invoke-interface {p0, p1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/Runnable;

    invoke-interface {p0}, Ljava/lang/Runnable;->run()V

    return-void
.end method

.method static synthetic lambda$reload$12(Ljava/util/Set;ZILjava/util/Map;Ljava/io/File;Ljava/io/File;)I
    .locals 3

    .line 111
    invoke-static {p4}, Lcom/jo0sef/flow/FilesScreen;->rel(Ljava/io/File;)Ljava/lang/String;

    move-result-object v0

    invoke-interface {p0, v0}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v0

    invoke-static {p5}, Lcom/jo0sef/flow/FilesScreen;->rel(Ljava/io/File;)Ljava/lang/String;

    move-result-object v1

    invoke-interface {p0, v1}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result p0

    const/4 v1, -0x1

    const/4 v2, 0x1

    if-eq v0, p0, :cond_1

    if-eqz v0, :cond_0

    goto :goto_0

    :cond_0
    move v1, v2

    :goto_0
    return v1

    .line 112
    :cond_1
    invoke-virtual {p4}, Ljava/io/File;->isDirectory()Z

    move-result p0

    invoke-virtual {p5}, Ljava/io/File;->isDirectory()Z

    move-result v0

    if-eqz p1, :cond_3

    if-eq p0, v0, :cond_3

    if-eqz p0, :cond_2

    goto :goto_1

    :cond_2
    move v1, v2

    :goto_1
    return v1

    :cond_3
    const/4 p0, 0x0

    if-eq p2, v2, :cond_8

    const/4 p1, 0x2

    if-eq p2, p1, :cond_7

    const/4 p1, 0x3

    if-eq p2, p1, :cond_6

    const/4 p0, 0x4

    if-eq p2, p0, :cond_5

    const/4 p0, 0x5

    if-eq p2, p0, :cond_4

    .line 114
    invoke-virtual {p4}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p5}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Ljava/lang/String;->compareToIgnoreCase(Ljava/lang/String;)I

    move-result p0

    return p0

    .line 113
    :cond_4
    invoke-interface {p3, p4}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, [J

    aget-wide p1, p0, v2

    invoke-interface {p3, p5}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, [J

    aget-wide p3, p0, v2

    invoke-static {p1, p2, p3, p4}, Ljava/lang/Long;->compare(JJ)I

    move-result p0

    return p0

    .line 114
    :cond_5
    invoke-virtual {p5}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p4}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Ljava/lang/String;->compareToIgnoreCase(Ljava/lang/String;)I

    move-result p0

    return p0

    .line 113
    :cond_6
    invoke-interface {p3, p4}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, [J

    aget-wide v0, p1, p0

    invoke-interface {p3, p5}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, [J

    aget-wide p0, p1, p0

    invoke-static {v0, v1, p0, p1}, Ljava/lang/Long;->compare(JJ)I

    move-result p0

    return p0

    :cond_7
    invoke-interface {p3, p5}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, [J

    aget-wide p1, p0, v2

    invoke-interface {p3, p4}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, [J

    aget-wide p3, p0, v2

    invoke-static {p1, p2, p3, p4}, Ljava/lang/Long;->compare(JJ)I

    move-result p0

    return p0

    :cond_8
    invoke-interface {p3, p5}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, [J

    aget-wide v0, p1, p0

    invoke-interface {p3, p4}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, [J

    aget-wide p0, p1, p0

    invoke-static {v0, v1, p0, p1}, Ljava/lang/Long;->compare(JJ)I

    move-result p0

    return p0
.end method

.method static pins()Ljava/util/Set;
    .locals 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 134
    new-instance v0, Ljava/util/HashSet;

    invoke-direct {v0}, Ljava/util/HashSet;-><init>()V

    :try_start_0
    new-instance v1, Lorg/json/JSONArray;

    sget-object v2, Lcom/jo0sef/flow/S;->sp:Landroid/content/SharedPreferences;

    const-string v3, "pins"

    const-string v4, "[]"

    invoke-interface {v2, v3, v4}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-direct {v1, v2}, Lorg/json/JSONArray;-><init>(Ljava/lang/String;)V

    const/4 v2, 0x0

    :goto_0
    invoke-virtual {v1}, Lorg/json/JSONArray;->length()I

    move-result v3

    if-ge v2, v3, :cond_0

    invoke-virtual {v1, v2}, Lorg/json/JSONArray;->getString(I)Ljava/lang/String;

    move-result-object v3

    invoke-interface {v0, v3}, Ljava/util/Set;->add(Ljava/lang/Object;)Z
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :catch_0
    :cond_0
    return-object v0
.end method

.method static rel(Ljava/io/File;)Ljava/lang/String;
    .locals 3

    .line 133
    invoke-static {}, Lcom/jo0sef/flow/S;->docs()Ljava/io/File;

    move-result-object v0

    invoke-virtual {v0}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v1

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v2

    if-le v1, v2, :cond_0

    invoke-virtual {p0}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v0

    add-int/lit8 v0, v0, 0x1

    invoke-virtual {p0, v0}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object p0

    goto :goto_0

    :cond_0
    invoke-virtual {p0}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object p0

    :goto_0
    return-object p0
.end method

.method static savePins(Ljava/util/Set;)V
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;)V"
        }
    .end annotation

    .line 135
    sget-object v0, Lcom/jo0sef/flow/S;->sp:Landroid/content/SharedPreferences;

    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    new-instance v1, Lorg/json/JSONArray;

    invoke-direct {v1, p0}, Lorg/json/JSONArray;-><init>(Ljava/util/Collection;)V

    invoke-virtual {v1}, Lorg/json/JSONArray;->toString()Ljava/lang/String;

    move-result-object p0

    const-string v1, "pins"

    invoke-interface {v0, v1, p0}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    invoke-interface {p0}, Landroid/content/SharedPreferences$Editor;->apply()V

    return-void
.end method

.method static setSortFor(Ljava/io/File;I)V
    .locals 4

    const-string v0, "sortmap"

    .line 131
    :try_start_0
    new-instance v1, Lorg/json/JSONObject;

    sget-object v2, Lcom/jo0sef/flow/S;->sp:Landroid/content/SharedPreferences;

    const-string v3, "{}"

    invoke-interface {v2, v0, v3}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-direct {v1, v2}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    invoke-static {p0}, Lcom/jo0sef/flow/FilesScreen;->sortKey(Ljava/io/File;)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v1, p0, p1}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    sget-object p0, Lcom/jo0sef/flow/S;->sp:Landroid/content/SharedPreferences;

    invoke-interface {p0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    invoke-virtual {v1}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-interface {p0, v0, p1}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    invoke-interface {p0}, Landroid/content/SharedPreferences$Editor;->apply()V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    :catch_0
    return-void
.end method

.method static sortFor(Ljava/io/File;)I
    .locals 4

    .line 127
    :try_start_0
    new-instance v0, Lorg/json/JSONObject;

    sget-object v1, Lcom/jo0sef/flow/S;->sp:Landroid/content/SharedPreferences;

    const-string v2, "sortmap"

    const-string v3, "{}"

    invoke-interface {v1, v2, v3}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    invoke-static {p0}, Lcom/jo0sef/flow/FilesScreen;->sortKey(Ljava/io/File;)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_0

    invoke-virtual {v0, p0}, Lorg/json/JSONObject;->getInt(Ljava/lang/String;)I

    move-result p0
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return p0

    .line 128
    :catch_0
    :cond_0
    sget-object p0, Lcom/jo0sef/flow/S;->sp:Landroid/content/SharedPreferences;

    const-string v0, "sortby"

    const/4 v1, 0x0

    invoke-interface {p0, v0, v1}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result p0

    return p0
.end method

.method static sortKey(Ljava/io/File;)Ljava/lang/String;
    .locals 2

    .line 125
    invoke-virtual {p0}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v0

    invoke-static {}, Lcom/jo0sef/flow/S;->docs()Ljava/io/File;

    move-result-object v1

    invoke-virtual {v1}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    const-string p0, "/"

    goto :goto_0

    :cond_0
    invoke-static {p0}, Lcom/jo0sef/flow/FilesScreen;->rel(Ljava/io/File;)Ljava/lang/String;

    move-result-object p0

    :goto_0
    return-object p0
.end method


# virtual methods
.method action(ILjava/lang/String;ILandroid/view/View$OnClickListener;)Landroid/view/View;
    .locals 8

    .line 70
    new-instance v0, Landroid/widget/LinearLayout;

    iget-object v1, p0, Lcom/jo0sef/flow/FilesScreen;->a:Lcom/jo0sef/flow/MainActivity;

    invoke-direct {v0, v1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setOrientation(I)V

    const/16 v2, 0x11

    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->setGravity(I)V

    const/high16 v3, 0x41a00000    # 20.0f

    invoke-static {v0, v3}, Lcom/jo0sef/flow/Ui;->glass(Landroid/view/View;F)V

    const/high16 v3, 0x41000000    # 8.0f

    invoke-static {v3}, Lcom/jo0sef/flow/Ui;->dp(F)I

    move-result v4

    const/high16 v5, 0x41200000    # 10.0f

    invoke-static {v5}, Lcom/jo0sef/flow/Ui;->dp(F)I

    move-result v6

    invoke-static {v3}, Lcom/jo0sef/flow/Ui;->dp(F)I

    move-result v7

    invoke-static {v3}, Lcom/jo0sef/flow/Ui;->dp(F)I

    move-result v3

    invoke-virtual {v0, v4, v6, v7, v3}, Landroid/widget/LinearLayout;->setPaddingRelative(IIII)V

    .line 71
    iget-object v3, p0, Lcom/jo0sef/flow/FilesScreen;->a:Lcom/jo0sef/flow/MainActivity;

    const/high16 v4, 0x41d00000    # 26.0f

    invoke-static {v3, p1, v4, p3}, Lcom/jo0sef/flow/Ui;->icon(Landroid/content/Context;IFI)Landroid/widget/ImageView;

    move-result-object p1

    invoke-virtual {v0, p1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    iget-object p1, p0, Lcom/jo0sef/flow/FilesScreen;->a:Lcom/jo0sef/flow/MainActivity;

    const/high16 p3, 0x41300000    # 11.0f

    invoke-static {p1, p2, p3, v1}, Lcom/jo0sef/flow/Ui;->tv(Landroid/content/Context;Ljava/lang/String;FZ)Landroid/widget/TextView;

    move-result-object p1

    invoke-virtual {p1, v2}, Landroid/widget/TextView;->setGravity(I)V

    const/high16 p2, 0x40a00000    # 5.0f

    invoke-static {p2}, Lcom/jo0sef/flow/Ui;->dp(F)I

    move-result p2

    const/4 p3, 0x0

    invoke-virtual {p1, p3, p2, p3, p3}, Landroid/widget/TextView;->setPaddingRelative(IIII)V

    invoke-virtual {p1, v1}, Landroid/widget/TextView;->setMaxLines(I)V

    invoke-virtual {v0, p1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 72
    invoke-virtual {v0, p4}, Landroid/widget/LinearLayout;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    const/high16 p1, 0x42b00000    # 88.0f

    invoke-static {p1}, Lcom/jo0sef/flow/Ui;->dp(F)I

    move-result p1

    const/high16 p2, 0x42980000    # 76.0f

    invoke-static {p2}, Lcom/jo0sef/flow/Ui;->dp(F)I

    move-result p2

    invoke-static {p1, p2}, Lcom/jo0sef/flow/Ui;->lp(II)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object p1

    invoke-static {v5}, Lcom/jo0sef/flow/Ui;->dp(F)I

    move-result p2

    invoke-virtual {p1, p2}, Landroid/widget/LinearLayout$LayoutParams;->setMarginEnd(I)V

    invoke-virtual {v0, p1}, Landroid/widget/LinearLayout;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    return-object v0
.end method

.method back()Z
    .locals 3

    .line 79
    iget-boolean v0, p0, Lcom/jo0sef/flow/FilesScreen;->selecting:Z

    const/4 v1, 0x1

    if-eqz v0, :cond_0

    invoke-virtual {p0}, Lcom/jo0sef/flow/FilesScreen;->toggleSelect()V

    return v1

    :cond_0
    iget-object v0, p0, Lcom/jo0sef/flow/FilesScreen;->dir:Ljava/io/File;

    invoke-static {}, Lcom/jo0sef/flow/S;->docs()Ljava/io/File;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/io/File;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_1

    invoke-virtual {p0}, Lcom/jo0sef/flow/FilesScreen;->goUp()V

    return v1

    :cond_1
    const/4 v0, 0x0

    return v0
.end method

.method barTapped()V
    .locals 1

    .line 92
    iget-boolean v0, p0, Lcom/jo0sef/flow/FilesScreen;->selecting:Z

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/jo0sef/flow/FilesScreen;->sel:Ljava/util/Set;

    invoke-interface {v0}, Ljava/util/Set;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_0

    invoke-virtual {p0}, Lcom/jo0sef/flow/FilesScreen;->deleteSelected()V

    goto :goto_0

    :cond_0
    invoke-virtual {p0}, Lcom/jo0sef/flow/FilesScreen;->toggleSelect()V

    :goto_0
    return-void
.end method

.method build()Landroid/view/View;
    .locals 19

    move-object/from16 v0, p0

    .line 37
    new-instance v1, Landroid/widget/FrameLayout;

    iget-object v2, v0, Lcom/jo0sef/flow/FilesScreen;->a:Lcom/jo0sef/flow/MainActivity;

    invoke-direct {v1, v2}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;)V

    .line 38
    new-instance v2, Landroid/widget/LinearLayout;

    iget-object v3, v0, Lcom/jo0sef/flow/FilesScreen;->a:Lcom/jo0sef/flow/MainActivity;

    invoke-direct {v2, v3}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/4 v3, 0x1

    invoke-virtual {v2, v3}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 39
    new-instance v4, Landroid/widget/LinearLayout;

    iget-object v5, v0, Lcom/jo0sef/flow/FilesScreen;->a:Lcom/jo0sef/flow/MainActivity;

    invoke-direct {v4, v5}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/16 v5, 0x10

    invoke-virtual {v4, v5}, Landroid/widget/LinearLayout;->setGravity(I)V

    const/high16 v5, 0x41400000    # 12.0f

    invoke-static {v5}, Lcom/jo0sef/flow/Ui;->dp(F)I

    move-result v6

    const/high16 v7, 0x41200000    # 10.0f

    invoke-static {v7}, Lcom/jo0sef/flow/Ui;->dp(F)I

    move-result v8

    const/high16 v9, 0x41000000    # 8.0f

    invoke-static {v9}, Lcom/jo0sef/flow/Ui;->dp(F)I

    move-result v10

    const/high16 v11, 0x40800000    # 4.0f

    invoke-static {v11}, Lcom/jo0sef/flow/Ui;->dp(F)I

    move-result v12

    invoke-virtual {v4, v6, v8, v10, v12}, Landroid/widget/LinearLayout;->setPaddingRelative(IIII)V

    .line 40
    iget-object v13, v0, Lcom/jo0sef/flow/FilesScreen;->a:Lcom/jo0sef/flow/MainActivity;

    const v14, 0x7f020001

    const/high16 v15, 0x42300000    # 44.0f

    const/high16 v16, 0x41c00000    # 24.0f

    invoke-static {}, Lcom/jo0sef/flow/S;->accent()I

    move-result v17

    new-instance v6, Lcom/jo0sef/flow/FilesScreen$$ExternalSyntheticLambda30;

    invoke-direct {v6, v0}, Lcom/jo0sef/flow/FilesScreen$$ExternalSyntheticLambda30;-><init>(Lcom/jo0sef/flow/FilesScreen;)V

    move-object/from16 v18, v6

    invoke-static/range {v13 .. v18}, Lcom/jo0sef/flow/Ui;->iconBtn(Landroid/content/Context;IFFILandroid/view/View$OnClickListener;)Landroid/widget/ImageView;

    move-result-object v6

    iput-object v6, v0, Lcom/jo0sef/flow/FilesScreen;->backBtn:Landroid/widget/ImageView;

    invoke-virtual {v4, v6}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 41
    iget-object v6, v0, Lcom/jo0sef/flow/FilesScreen;->a:Lcom/jo0sef/flow/MainActivity;

    const/high16 v8, 0x41e00000    # 28.0f

    const-string v10, ""

    invoke-static {v6, v10, v8, v3}, Lcom/jo0sef/flow/Ui;->tv(Landroid/content/Context;Ljava/lang/String;FZ)Landroid/widget/TextView;

    move-result-object v6

    iput-object v6, v0, Lcom/jo0sef/flow/FilesScreen;->title:Landroid/widget/TextView;

    invoke-virtual {v6, v3}, Landroid/widget/TextView;->setMaxLines(I)V

    iget-object v6, v0, Lcom/jo0sef/flow/FilesScreen;->title:Landroid/widget/TextView;

    sget-object v8, Landroid/text/TextUtils$TruncateAt;->END:Landroid/text/TextUtils$TruncateAt;

    invoke-virtual {v6, v8}, Landroid/widget/TextView;->setEllipsize(Landroid/text/TextUtils$TruncateAt;)V

    iget-object v6, v0, Lcom/jo0sef/flow/FilesScreen;->title:Landroid/widget/TextView;

    const/high16 v8, 0x3f800000    # 1.0f

    invoke-static {v8}, Lcom/jo0sef/flow/Ui;->lpw(F)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v8

    invoke-virtual {v4, v6, v8}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 42
    iget-object v6, v0, Lcom/jo0sef/flow/FilesScreen;->a:Lcom/jo0sef/flow/MainActivity;

    invoke-static {}, Lcom/jo0sef/flow/S;->accent()I

    move-result v8

    const/high16 v12, 0x41800000    # 16.0f

    invoke-static {v6, v10, v12, v3, v8}, Lcom/jo0sef/flow/Ui;->tv(Landroid/content/Context;Ljava/lang/String;FZI)Landroid/widget/TextView;

    move-result-object v6

    iput-object v6, v0, Lcom/jo0sef/flow/FilesScreen;->selBtn:Landroid/widget/TextView;

    invoke-static {v7}, Lcom/jo0sef/flow/Ui;->dp(F)I

    move-result v8

    invoke-static {v9}, Lcom/jo0sef/flow/Ui;->dp(F)I

    move-result v13

    invoke-static {v7}, Lcom/jo0sef/flow/Ui;->dp(F)I

    move-result v7

    invoke-static {v9}, Lcom/jo0sef/flow/Ui;->dp(F)I

    move-result v14

    invoke-virtual {v6, v8, v13, v7, v14}, Landroid/widget/TextView;->setPaddingRelative(IIII)V

    iget-object v6, v0, Lcom/jo0sef/flow/FilesScreen;->selBtn:Landroid/widget/TextView;

    new-instance v7, Lcom/jo0sef/flow/FilesScreen$$ExternalSyntheticLambda32;

    invoke-direct {v7, v0}, Lcom/jo0sef/flow/FilesScreen$$ExternalSyntheticLambda32;-><init>(Lcom/jo0sef/flow/FilesScreen;)V

    invoke-virtual {v6, v7}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    iget-object v6, v0, Lcom/jo0sef/flow/FilesScreen;->selBtn:Landroid/widget/TextView;

    invoke-virtual {v4, v6}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 43
    iget-object v13, v0, Lcom/jo0sef/flow/FilesScreen;->a:Lcom/jo0sef/flow/MainActivity;

    const v14, 0x7f020021

    invoke-static {}, Lcom/jo0sef/flow/S;->accent()I

    move-result v17

    new-instance v6, Lcom/jo0sef/flow/FilesScreen$$ExternalSyntheticLambda33;

    invoke-direct {v6, v0}, Lcom/jo0sef/flow/FilesScreen$$ExternalSyntheticLambda33;-><init>(Lcom/jo0sef/flow/FilesScreen;)V

    move-object/from16 v18, v6

    invoke-static/range {v13 .. v18}, Lcom/jo0sef/flow/Ui;->iconBtn(Landroid/content/Context;IFFILandroid/view/View$OnClickListener;)Landroid/widget/ImageView;

    move-result-object v6

    iput-object v6, v0, Lcom/jo0sef/flow/FilesScreen;->sortBtn:Landroid/widget/ImageView;

    invoke-virtual {v4, v6}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 44
    iget-object v13, v0, Lcom/jo0sef/flow/FilesScreen;->a:Lcom/jo0sef/flow/MainActivity;

    const v14, 0x7f020025

    invoke-static {}, Lcom/jo0sef/flow/S;->accent()I

    move-result v17

    new-instance v6, Lcom/jo0sef/flow/FilesScreen$$ExternalSyntheticLambda34;

    invoke-direct {v6, v0}, Lcom/jo0sef/flow/FilesScreen$$ExternalSyntheticLambda34;-><init>(Lcom/jo0sef/flow/FilesScreen;)V

    move-object/from16 v18, v6

    invoke-static/range {v13 .. v18}, Lcom/jo0sef/flow/Ui;->iconBtn(Landroid/content/Context;IFFILandroid/view/View$OnClickListener;)Landroid/widget/ImageView;

    move-result-object v6

    iput-object v6, v0, Lcom/jo0sef/flow/FilesScreen;->trashBtn:Landroid/widget/ImageView;

    invoke-virtual {v4, v6}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 45
    invoke-virtual {v2, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 47
    new-instance v4, Landroid/widget/HorizontalScrollView;

    iget-object v6, v0, Lcom/jo0sef/flow/FilesScreen;->a:Lcom/jo0sef/flow/MainActivity;

    invoke-direct {v4, v6}, Landroid/widget/HorizontalScrollView;-><init>(Landroid/content/Context;)V

    const/4 v6, 0x0

    invoke-virtual {v4, v6}, Landroid/widget/HorizontalScrollView;->setHorizontalScrollBarEnabled(Z)V

    new-instance v7, Landroid/widget/LinearLayout;

    iget-object v8, v0, Lcom/jo0sef/flow/FilesScreen;->a:Lcom/jo0sef/flow/MainActivity;

    invoke-direct {v7, v8}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    invoke-static {v12}, Lcom/jo0sef/flow/Ui;->dp(F)I

    move-result v8

    const/high16 v13, 0x40c00000    # 6.0f

    invoke-static {v13}, Lcom/jo0sef/flow/Ui;->dp(F)I

    move-result v14

    invoke-static {v12}, Lcom/jo0sef/flow/Ui;->dp(F)I

    move-result v15

    invoke-static {v13}, Lcom/jo0sef/flow/Ui;->dp(F)I

    move-result v5

    invoke-virtual {v7, v8, v14, v15, v5}, Landroid/widget/LinearLayout;->setPaddingRelative(IIII)V

    invoke-virtual {v4, v7}, Landroid/widget/HorizontalScrollView;->addView(Landroid/view/View;)V

    const-string v5, "New folder"

    .line 48
    invoke-static {v5}, Lcom/jo0sef/flow/S;->t(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    new-instance v8, Lcom/jo0sef/flow/FilesScreen$$ExternalSyntheticLambda35;

    invoke-direct {v8, v0}, Lcom/jo0sef/flow/FilesScreen$$ExternalSyntheticLambda35;-><init>(Lcom/jo0sef/flow/FilesScreen;)V

    const v14, 0x7f02000b

    const/16 v15, -0x29f6

    invoke-virtual {v0, v14, v5, v15, v8}, Lcom/jo0sef/flow/FilesScreen;->action(ILjava/lang/String;ILandroid/view/View$OnClickListener;)Landroid/view/View;

    move-result-object v5

    invoke-virtual {v7, v5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    const-string v5, "Import files"

    .line 49
    invoke-static {v5}, Lcom/jo0sef/flow/S;->t(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    new-instance v8, Lcom/jo0sef/flow/FilesScreen$$ExternalSyntheticLambda36;

    invoke-direct {v8, v0}, Lcom/jo0sef/flow/FilesScreen$$ExternalSyntheticLambda36;-><init>(Lcom/jo0sef/flow/FilesScreen;)V

    const v14, 0x7f020011

    const v15, -0xf57b01

    invoke-virtual {v0, v14, v5, v15, v8}, Lcom/jo0sef/flow/FilesScreen;->action(ILjava/lang/String;ILandroid/view/View$OnClickListener;)Landroid/view/View;

    move-result-object v5

    invoke-virtual {v7, v5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    const-string v5, "Import folder"

    const-string v8, "\u0627\u0633\u062a\u064a\u0631\u0627\u062f \u0641\u0648\u0644\u062f\u0631"

    .line 50
    invoke-static {v5, v8}, Lcom/jo0sef/flow/S;->l(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    new-instance v8, Lcom/jo0sef/flow/FilesScreen$$ExternalSyntheticLambda37;

    invoke-direct {v8, v0}, Lcom/jo0sef/flow/FilesScreen$$ExternalSyntheticLambda37;-><init>(Lcom/jo0sef/flow/FilesScreen;)V

    const v14, 0x7f02000a

    const v15, -0x9b2d01

    invoke-virtual {v0, v14, v5, v15, v8}, Lcom/jo0sef/flow/FilesScreen;->action(ILjava/lang/String;ILandroid/view/View$OnClickListener;)Landroid/view/View;

    move-result-object v5

    invoke-virtual {v7, v5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    const-string v5, "From Photos"

    .line 51
    invoke-static {v5}, Lcom/jo0sef/flow/S;->t(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    new-instance v8, Lcom/jo0sef/flow/FilesScreen$$ExternalSyntheticLambda38;

    invoke-direct {v8, v0}, Lcom/jo0sef/flow/FilesScreen$$ExternalSyntheticLambda38;-><init>(Lcom/jo0sef/flow/FilesScreen;)V

    const v15, 0x7f020010

    const v14, -0xc8a1

    invoke-virtual {v0, v15, v5, v14, v8}, Lcom/jo0sef/flow/FilesScreen;->action(ILjava/lang/String;ILandroid/view/View$OnClickListener;)Landroid/view/View;

    move-result-object v5

    invoke-virtual {v7, v5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    const-string v5, "Tools"

    .line 52
    invoke-static {v5}, Lcom/jo0sef/flow/S;->t(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    new-instance v8, Lcom/jo0sef/flow/FilesScreen$$ExternalSyntheticLambda39;

    invoke-direct {v8, v0}, Lcom/jo0sef/flow/FilesScreen$$ExternalSyntheticLambda39;-><init>(Lcom/jo0sef/flow/FilesScreen;)V

    const v14, 0x7f020024

    const v15, -0x40a50e

    invoke-virtual {v0, v14, v5, v15, v8}, Lcom/jo0sef/flow/FilesScreen;->action(ILjava/lang/String;ILandroid/view/View$OnClickListener;)Landroid/view/View;

    move-result-object v5

    invoke-virtual {v7, v5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    const-string v5, "Select"

    .line 53
    invoke-static {v5}, Lcom/jo0sef/flow/S;->t(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    new-instance v8, Lcom/jo0sef/flow/FilesScreen$$ExternalSyntheticLambda40;

    invoke-direct {v8, v0}, Lcom/jo0sef/flow/FilesScreen$$ExternalSyntheticLambda40;-><init>(Lcom/jo0sef/flow/FilesScreen;)V

    const v14, 0x7f020003

    const v15, -0xcf2ea8

    invoke-virtual {v0, v14, v5, v15, v8}, Lcom/jo0sef/flow/FilesScreen;->action(ILjava/lang/String;ILandroid/view/View$OnClickListener;)Landroid/view/View;

    move-result-object v5

    invoke-virtual {v7, v5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 54
    invoke-virtual {v2, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 55
    new-instance v4, Landroid/widget/EditText;

    iget-object v5, v0, Lcom/jo0sef/flow/FilesScreen;->a:Lcom/jo0sef/flow/MainActivity;

    invoke-direct {v4, v5}, Landroid/widget/EditText;-><init>(Landroid/content/Context;)V

    const-string v5, "Search"

    invoke-static {v5}, Lcom/jo0sef/flow/S;->t(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v5}, Landroid/widget/EditText;->setHint(Ljava/lang/CharSequence;)V

    invoke-static {}, Lcom/jo0sef/flow/S;->sub()I

    move-result v5

    invoke-virtual {v4, v5}, Landroid/widget/EditText;->setHintTextColor(I)V

    invoke-static {}, Lcom/jo0sef/flow/S;->text()I

    move-result v5

    invoke-virtual {v4, v5}, Landroid/widget/EditText;->setTextColor(I)V

    const/high16 v5, 0x41700000    # 15.0f

    invoke-virtual {v4, v5}, Landroid/widget/EditText;->setTextSize(F)V

    invoke-virtual {v4, v3}, Landroid/widget/EditText;->setSingleLine(Z)V

    const/high16 v5, 0x42300000    # 44.0f

    invoke-static {v5}, Lcom/jo0sef/flow/Ui;->dp(F)I

    move-result v5

    const/high16 v7, 0x41600000    # 14.0f

    invoke-static {v7}, Lcom/jo0sef/flow/Ui;->dp(F)I

    move-result v8

    invoke-virtual {v4, v5, v6, v8, v6}, Landroid/widget/EditText;->setPaddingRelative(IIII)V

    invoke-static {v4, v12}, Lcom/jo0sef/flow/Ui;->glass(Landroid/view/View;F)V

    const v5, 0x7f02001f

    .line 56
    invoke-virtual {v0, v5}, Lcom/jo0sef/flow/FilesScreen;->tinted(I)Landroid/graphics/drawable/Drawable;

    move-result-object v5

    const/4 v8, 0x0

    invoke-virtual {v4, v5, v8, v8, v8}, Landroid/widget/EditText;->setCompoundDrawablesRelativeWithIntrinsicBounds(Landroid/graphics/drawable/Drawable;Landroid/graphics/drawable/Drawable;Landroid/graphics/drawable/Drawable;Landroid/graphics/drawable/Drawable;)V

    invoke-static {v9}, Lcom/jo0sef/flow/Ui;->dp(F)I

    move-result v5

    invoke-virtual {v4, v5}, Landroid/widget/EditText;->setCompoundDrawablePadding(I)V

    invoke-static {v7}, Lcom/jo0sef/flow/Ui;->dp(F)I

    move-result v5

    invoke-static {v7}, Lcom/jo0sef/flow/Ui;->dp(F)I

    move-result v14

    invoke-virtual {v4, v5, v6, v14, v6}, Landroid/widget/EditText;->setPaddingRelative(IIII)V

    invoke-virtual {v4, v8}, Landroid/widget/EditText;->setBackground(Landroid/graphics/drawable/Drawable;)V

    invoke-static {v4, v12}, Lcom/jo0sef/flow/Ui;->glass(Landroid/view/View;F)V

    const v5, 0x800013

    invoke-virtual {v4, v5}, Landroid/widget/EditText;->setGravity(I)V

    .line 57
    new-instance v5, Lcom/jo0sef/flow/FilesScreen$1;

    invoke-direct {v5, v0}, Lcom/jo0sef/flow/FilesScreen$1;-><init>(Lcom/jo0sef/flow/FilesScreen;)V

    invoke-virtual {v4, v5}, Landroid/widget/EditText;->addTextChangedListener(Landroid/text/TextWatcher;)V

    const/high16 v5, 0x42380000    # 46.0f

    .line 58
    invoke-static {v5}, Lcom/jo0sef/flow/Ui;->dp(F)I

    move-result v5

    const/4 v14, -0x1

    invoke-static {v14, v5}, Lcom/jo0sef/flow/Ui;->lp(II)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v5

    invoke-static {v5, v12, v11, v12, v13}, Lcom/jo0sef/flow/Ui;->margins(Landroid/widget/LinearLayout$LayoutParams;FFFF)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v5

    invoke-virtual {v2, v4, v5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 59
    new-instance v4, Landroid/widget/HorizontalScrollView;

    iget-object v5, v0, Lcom/jo0sef/flow/FilesScreen;->a:Lcom/jo0sef/flow/MainActivity;

    invoke-direct {v4, v5}, Landroid/widget/HorizontalScrollView;-><init>(Landroid/content/Context;)V

    invoke-virtual {v4, v6}, Landroid/widget/HorizontalScrollView;->setHorizontalScrollBarEnabled(Z)V

    new-instance v5, Landroid/widget/LinearLayout;

    iget-object v15, v0, Lcom/jo0sef/flow/FilesScreen;->a:Lcom/jo0sef/flow/MainActivity;

    invoke-direct {v5, v15}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    iput-object v5, v0, Lcom/jo0sef/flow/FilesScreen;->chips:Landroid/widget/LinearLayout;

    invoke-static {v12}, Lcom/jo0sef/flow/Ui;->dp(F)I

    move-result v15

    const/high16 v18, 0x40000000    # 2.0f

    invoke-static/range {v18 .. v18}, Lcom/jo0sef/flow/Ui;->dp(F)I

    move-result v11

    invoke-static {v12}, Lcom/jo0sef/flow/Ui;->dp(F)I

    move-result v7

    invoke-static {v13}, Lcom/jo0sef/flow/Ui;->dp(F)I

    move-result v13

    invoke-virtual {v5, v15, v11, v7, v13}, Landroid/widget/LinearLayout;->setPaddingRelative(IIII)V

    iget-object v5, v0, Lcom/jo0sef/flow/FilesScreen;->chips:Landroid/widget/LinearLayout;

    invoke-virtual {v4, v5}, Landroid/widget/HorizontalScrollView;->addView(Landroid/view/View;)V

    invoke-virtual {v2, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 60
    new-instance v4, Landroid/widget/ListView;

    iget-object v5, v0, Lcom/jo0sef/flow/FilesScreen;->a:Lcom/jo0sef/flow/MainActivity;

    invoke-direct {v4, v5}, Landroid/widget/ListView;-><init>(Landroid/content/Context;)V

    iput-object v4, v0, Lcom/jo0sef/flow/FilesScreen;->lv:Landroid/widget/ListView;

    invoke-virtual {v4, v8}, Landroid/widget/ListView;->setDivider(Landroid/graphics/drawable/Drawable;)V

    iget-object v4, v0, Lcom/jo0sef/flow/FilesScreen;->lv:Landroid/widget/ListView;

    const v5, 0x106000d

    invoke-virtual {v4, v5}, Landroid/widget/ListView;->setSelector(I)V

    iget-object v4, v0, Lcom/jo0sef/flow/FilesScreen;->lv:Landroid/widget/ListView;

    invoke-virtual {v4, v6}, Landroid/widget/ListView;->setClipToPadding(Z)V

    iget-object v4, v0, Lcom/jo0sef/flow/FilesScreen;->lv:Landroid/widget/ListView;

    invoke-static {v12}, Lcom/jo0sef/flow/Ui;->dp(F)I

    move-result v5

    invoke-static/range {v18 .. v18}, Lcom/jo0sef/flow/Ui;->dp(F)I

    move-result v7

    invoke-static {v12}, Lcom/jo0sef/flow/Ui;->dp(F)I

    move-result v8

    invoke-static {v9}, Lcom/jo0sef/flow/Ui;->dp(F)I

    move-result v9

    invoke-virtual {v4, v5, v7, v8, v9}, Landroid/widget/ListView;->setPaddingRelative(IIII)V

    iget-object v4, v0, Lcom/jo0sef/flow/FilesScreen;->lv:Landroid/widget/ListView;

    const/4 v5, 0x2

    invoke-virtual {v4, v5}, Landroid/widget/ListView;->setOverScrollMode(I)V

    .line 61
    new-instance v4, Lcom/jo0sef/flow/Adp;

    new-instance v5, Lcom/jo0sef/flow/FilesScreen$$ExternalSyntheticLambda31;

    invoke-direct {v5, v0}, Lcom/jo0sef/flow/FilesScreen$$ExternalSyntheticLambda31;-><init>(Lcom/jo0sef/flow/FilesScreen;)V

    invoke-direct {v4, v5}, Lcom/jo0sef/flow/Adp;-><init>(Lcom/jo0sef/flow/Adp$Fn;)V

    iput-object v4, v0, Lcom/jo0sef/flow/FilesScreen;->ad:Lcom/jo0sef/flow/Adp;

    iget-object v5, v0, Lcom/jo0sef/flow/FilesScreen;->lv:Landroid/widget/ListView;

    invoke-virtual {v5, v4}, Landroid/widget/ListView;->setAdapter(Landroid/widget/ListAdapter;)V

    new-instance v4, Lcom/jo0sef/flow/Pull;

    iget-object v5, v0, Lcom/jo0sef/flow/FilesScreen;->lv:Landroid/widget/ListView;

    new-instance v7, Lcom/jo0sef/flow/FilesScreen$$ExternalSyntheticLambda9;

    invoke-direct {v7, v0}, Lcom/jo0sef/flow/FilesScreen$$ExternalSyntheticLambda9;-><init>(Lcom/jo0sef/flow/FilesScreen;)V

    invoke-direct {v4, v5, v7}, Lcom/jo0sef/flow/Pull;-><init>(Landroid/widget/ListView;Ljava/lang/Runnable;)V

    new-instance v5, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v5, v14, v14}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v2, v4, v5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 62
    new-instance v5, Landroid/widget/FrameLayout$LayoutParams;

    invoke-direct {v5, v14, v14}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v1, v2, v5}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 63
    new-instance v2, Landroid/widget/LinearLayout;

    iget-object v5, v0, Lcom/jo0sef/flow/FilesScreen;->a:Lcom/jo0sef/flow/MainActivity;

    invoke-direct {v2, v5}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    iput-object v2, v0, Lcom/jo0sef/flow/FilesScreen;->empty:Landroid/widget/LinearLayout;

    invoke-virtual {v2, v3}, Landroid/widget/LinearLayout;->setOrientation(I)V

    iget-object v2, v0, Lcom/jo0sef/flow/FilesScreen;->empty:Landroid/widget/LinearLayout;

    const/16 v5, 0x11

    invoke-virtual {v2, v5}, Landroid/widget/LinearLayout;->setGravity(I)V

    iget-object v2, v0, Lcom/jo0sef/flow/FilesScreen;->empty:Landroid/widget/LinearLayout;

    const/high16 v5, 0x42f00000    # 120.0f

    invoke-static {v5}, Lcom/jo0sef/flow/Ui;->dp(F)I

    move-result v5

    invoke-virtual {v2, v6, v5, v6, v6}, Landroid/widget/LinearLayout;->setPaddingRelative(IIII)V

    .line 64
    iget-object v2, v0, Lcom/jo0sef/flow/FilesScreen;->empty:Landroid/widget/LinearLayout;

    iget-object v5, v0, Lcom/jo0sef/flow/FilesScreen;->a:Lcom/jo0sef/flow/MainActivity;

    invoke-static {}, Lcom/jo0sef/flow/S;->text()I

    move-result v7

    const v8, 0x3eb33333    # 0.35f

    invoke-static {v7, v8}, Lcom/jo0sef/flow/S;->alpha(IF)I

    move-result v7

    const/high16 v8, 0x42800000    # 64.0f

    const v9, 0x7f02000a

    invoke-static {v5, v9, v8, v7}, Lcom/jo0sef/flow/Ui;->icon(Landroid/content/Context;IFI)Landroid/widget/ImageView;

    move-result-object v5

    invoke-virtual {v2, v5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    iget-object v2, v0, Lcom/jo0sef/flow/FilesScreen;->a:Lcom/jo0sef/flow/MainActivity;

    const/high16 v5, 0x41900000    # 18.0f

    invoke-static {v2, v10, v5, v3}, Lcom/jo0sef/flow/Ui;->tv(Landroid/content/Context;Ljava/lang/String;FZ)Landroid/widget/TextView;

    move-result-object v2

    iput-object v2, v0, Lcom/jo0sef/flow/FilesScreen;->emptyT:Landroid/widget/TextView;

    const/high16 v3, 0x41400000    # 12.0f

    invoke-static {v3}, Lcom/jo0sef/flow/Ui;->dp(F)I

    move-result v3

    invoke-virtual {v2, v6, v3, v6, v6}, Landroid/widget/TextView;->setPaddingRelative(IIII)V

    iget-object v2, v0, Lcom/jo0sef/flow/FilesScreen;->empty:Landroid/widget/LinearLayout;

    iget-object v3, v0, Lcom/jo0sef/flow/FilesScreen;->emptyT:Landroid/widget/TextView;

    invoke-static {v3}, Lcom/jo0sef/flow/Ui;->ctr(Landroid/widget/TextView;)Landroid/widget/TextView;

    move-result-object v3

    const/4 v5, -0x2

    invoke-static {v14, v5}, Lcom/jo0sef/flow/Ui;->lp(II)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v7

    invoke-virtual {v2, v3, v7}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 65
    iget-object v2, v0, Lcom/jo0sef/flow/FilesScreen;->a:Lcom/jo0sef/flow/MainActivity;

    invoke-static {}, Lcom/jo0sef/flow/S;->sub()I

    move-result v3

    const/high16 v7, 0x41600000    # 14.0f

    invoke-static {v2, v10, v7, v6, v3}, Lcom/jo0sef/flow/Ui;->tv(Landroid/content/Context;Ljava/lang/String;FZI)Landroid/widget/TextView;

    move-result-object v2

    iput-object v2, v0, Lcom/jo0sef/flow/FilesScreen;->emptyS:Landroid/widget/TextView;

    const/high16 v3, 0x41f00000    # 30.0f

    invoke-static {v3}, Lcom/jo0sef/flow/Ui;->dp(F)I

    move-result v7

    const/high16 v8, 0x40800000    # 4.0f

    invoke-static {v8}, Lcom/jo0sef/flow/Ui;->dp(F)I

    move-result v8

    invoke-static {v3}, Lcom/jo0sef/flow/Ui;->dp(F)I

    move-result v3

    invoke-virtual {v2, v7, v8, v3, v6}, Landroid/widget/TextView;->setPaddingRelative(IIII)V

    iget-object v2, v0, Lcom/jo0sef/flow/FilesScreen;->empty:Landroid/widget/LinearLayout;

    iget-object v3, v0, Lcom/jo0sef/flow/FilesScreen;->emptyS:Landroid/widget/TextView;

    invoke-static {v3}, Lcom/jo0sef/flow/Ui;->ctr(Landroid/widget/TextView;)Landroid/widget/TextView;

    move-result-object v3

    invoke-static {v14, v5}, Lcom/jo0sef/flow/Ui;->lp(II)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v5

    invoke-virtual {v2, v3, v5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    iget-object v2, v0, Lcom/jo0sef/flow/FilesScreen;->empty:Landroid/widget/LinearLayout;

    invoke-virtual {v2, v6}, Landroid/widget/LinearLayout;->setClickable(Z)V

    .line 66
    iget-object v2, v0, Lcom/jo0sef/flow/FilesScreen;->empty:Landroid/widget/LinearLayout;

    new-instance v3, Landroid/widget/FrameLayout$LayoutParams;

    invoke-direct {v3, v14, v14}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v1, v2, v3}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    iget-object v2, v0, Lcom/jo0sef/flow/FilesScreen;->empty:Landroid/widget/LinearLayout;

    invoke-virtual {v4, v2}, Lcom/jo0sef/flow/Pull;->follow(Landroid/view/View;)Lcom/jo0sef/flow/Pull;

    invoke-virtual/range {p0 .. p0}, Lcom/jo0sef/flow/FilesScreen;->updateChips()V

    invoke-virtual/range {p0 .. p0}, Lcom/jo0sef/flow/FilesScreen;->updateBar()V

    invoke-virtual/range {p0 .. p0}, Lcom/jo0sef/flow/FilesScreen;->reload()V

    return-object v1
.end method

.method collect(Ljava/io/File;Ljava/util/List;I)V
    .locals 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/io/File;",
            "Ljava/util/List<",
            "Ljava/io/File;",
            ">;I)V"
        }
    .end annotation

    .line 208
    invoke-virtual {p1}, Ljava/io/File;->listFiles()[Ljava/io/File;

    move-result-object p1

    if-eqz p1, :cond_2

    const/4 v0, 0x4

    if-le p3, v0, :cond_0

    goto :goto_1

    :cond_0
    array-length v0, p1

    const/4 v1, 0x0

    :goto_0
    if-ge v1, v0, :cond_2

    aget-object v2, p1, v1

    invoke-virtual {v2}, Ljava/io/File;->isDirectory()Z

    move-result v3

    if-eqz v3, :cond_1

    invoke-virtual {v2}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v3

    const-string v4, "."

    invoke-virtual {v3, v4}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v3

    if-nez v3, :cond_1

    invoke-interface {p2, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    add-int/lit8 v3, p3, 0x1

    invoke-virtual {p0, v2, p2, v3}, Lcom/jo0sef/flow/FilesScreen;->collect(Ljava/io/File;Ljava/util/List;I)V

    :cond_1
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_2
    :goto_1
    return-void
.end method

.method deleteSelected()V
    .locals 5

    .line 94
    iget-object v0, p0, Lcom/jo0sef/flow/FilesScreen;->a:Lcom/jo0sef/flow/MainActivity;

    const-string v1, "Move to Trash?"

    invoke-static {v1}, Lcom/jo0sef/flow/S;->t(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v3, p0, Lcom/jo0sef/flow/FilesScreen;->sel:Ljava/util/Set;

    invoke-interface {v3}, Ljava/util/Set;->size()I

    move-result v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v3, " "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v3, "items"

    const-string v4, "\u0639\u0646\u0635\u0631"

    invoke-static {v3, v4}, Lcom/jo0sef/flow/S;->l(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    const-string v3, "Delete"

    invoke-static {v3}, Lcom/jo0sef/flow/S;->t(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    new-instance v4, Lcom/jo0sef/flow/FilesScreen$$ExternalSyntheticLambda26;

    invoke-direct {v4, p0}, Lcom/jo0sef/flow/FilesScreen$$ExternalSyntheticLambda26;-><init>(Lcom/jo0sef/flow/FilesScreen;)V

    invoke-static {v0, v1, v2, v3, v4}, Lcom/jo0sef/flow/Ui;->confirm(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/Runnable;)V

    return-void
.end method

.method fetchCovers(Ljava/util/List;)V
    .locals 8
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Ljava/io/File;",
            ">;)V"
        }
    .end annotation

    .line 259
    iget-object v3, p0, Lcom/jo0sef/flow/FilesScreen;->dir:Ljava/io/File;

    new-instance v4, Lcom/jo0sef/flow/Covers$Job;

    invoke-direct {v4}, Lcom/jo0sef/flow/Covers$Job;-><init>()V

    .line 260
    iget-object v0, p0, Lcom/jo0sef/flow/FilesScreen;->a:Lcom/jo0sef/flow/MainActivity;

    invoke-static {v0}, Lcom/jo0sef/flow/Ui;->builder(Landroid/content/Context;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    const-string v1, "Fetch missing covers"

    invoke-static {v1}, Lcom/jo0sef/flow/S;->t(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    const-string v1, "Scanning audio files..."

    const-string v2, "\u0628\u0641\u062d\u0635 \u0645\u0644\u0641\u0627\u062a \u0627\u0644\u0635\u0648\u062a..."

    invoke-static {v1, v2}, Lcom/jo0sef/flow/S;->l(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/app/AlertDialog$Builder;->setMessage(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/app/AlertDialog$Builder;->setCancelable(Z)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    const-string v1, "Cancel"

    invoke-static {v1}, Lcom/jo0sef/flow/S;->t(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    new-instance v2, Lcom/jo0sef/flow/FilesScreen$$ExternalSyntheticLambda6;

    invoke-direct {v2, v4}, Lcom/jo0sef/flow/FilesScreen$$ExternalSyntheticLambda6;-><init>(Lcom/jo0sef/flow/Covers$Job;)V

    invoke-virtual {v0, v1, v2}, Landroid/app/AlertDialog$Builder;->setNegativeButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    invoke-virtual {v0}, Landroid/app/AlertDialog$Builder;->create()Landroid/app/AlertDialog;

    move-result-object v0

    invoke-static {v0}, Lcom/jo0sef/flow/Ui;->show(Landroid/app/AlertDialog;)Landroid/app/AlertDialog;

    move-result-object v5

    .line 261
    new-instance v6, Ljava/lang/Thread;

    new-instance v7, Lcom/jo0sef/flow/FilesScreen$$ExternalSyntheticLambda7;

    move-object v0, v7

    move-object v1, p0

    move-object v2, p1

    invoke-direct/range {v0 .. v5}, Lcom/jo0sef/flow/FilesScreen$$ExternalSyntheticLambda7;-><init>(Lcom/jo0sef/flow/FilesScreen;Ljava/util/List;Ljava/io/File;Lcom/jo0sef/flow/Covers$Job;Landroid/app/AlertDialog;)V

    invoke-direct {v6, v7}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;)V

    .line 279
    invoke-virtual {v6}, Ljava/lang/Thread;->start()V

    return-void
.end method

.method goRoot()V
    .locals 2

    .line 80
    iget-object v0, p0, Lcom/jo0sef/flow/FilesScreen;->dir:Ljava/io/File;

    invoke-static {}, Lcom/jo0sef/flow/S;->docs()Ljava/io/File;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/io/File;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_0

    invoke-static {}, Lcom/jo0sef/flow/S;->docs()Ljava/io/File;

    move-result-object v0

    iput-object v0, p0, Lcom/jo0sef/flow/FilesScreen;->dir:Ljava/io/File;

    iget-object v0, p0, Lcom/jo0sef/flow/FilesScreen;->sel:Ljava/util/Set;

    invoke-interface {v0}, Ljava/util/Set;->clear()V

    invoke-virtual {p0}, Lcom/jo0sef/flow/FilesScreen;->updateBar()V

    invoke-virtual {p0}, Lcom/jo0sef/flow/FilesScreen;->reload()V

    :cond_0
    return-void
.end method

.method goUp()V
    .locals 3

    .line 81
    iget-object v0, p0, Lcom/jo0sef/flow/FilesScreen;->dir:Ljava/io/File;

    invoke-virtual {v0}, Ljava/io/File;->getParentFile()Ljava/io/File;

    move-result-object v0

    if-eqz v0, :cond_0

    iget-object v1, p0, Lcom/jo0sef/flow/FilesScreen;->dir:Ljava/io/File;

    invoke-static {}, Lcom/jo0sef/flow/S;->docs()Ljava/io/File;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/io/File;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_0

    iput-object v0, p0, Lcom/jo0sef/flow/FilesScreen;->dir:Ljava/io/File;

    iget-object v0, p0, Lcom/jo0sef/flow/FilesScreen;->sel:Ljava/util/Set;

    invoke-interface {v0}, Ljava/util/Set;->clear()V

    invoke-virtual {p0}, Lcom/jo0sef/flow/FilesScreen;->updateBar()V

    invoke-virtual {p0}, Lcom/jo0sef/flow/FilesScreen;->reload()V

    :cond_0
    return-void
.end method

.method importFiles(Ljava/lang/String;)V
    .locals 3

    .line 211
    iget-object v0, p0, Lcom/jo0sef/flow/FilesScreen;->dir:Ljava/io/File;

    .line 212
    iget-object v1, p0, Lcom/jo0sef/flow/FilesScreen;->a:Lcom/jo0sef/flow/MainActivity;

    new-instance v2, Lcom/jo0sef/flow/FilesScreen$$ExternalSyntheticLambda15;

    invoke-direct {v2, p0, v0}, Lcom/jo0sef/flow/FilesScreen$$ExternalSyntheticLambda15;-><init>(Lcom/jo0sef/flow/FilesScreen;Ljava/io/File;)V

    invoke-virtual {v1, p1, v2}, Lcom/jo0sef/flow/MainActivity;->pickFiles(Ljava/lang/String;Lcom/jo0sef/flow/MainActivity$UriCb;)V

    return-void
.end method

.method importFolder()V
    .locals 3

    .line 230
    iget-object v0, p0, Lcom/jo0sef/flow/FilesScreen;->dir:Ljava/io/File;

    .line 231
    iget-object v1, p0, Lcom/jo0sef/flow/FilesScreen;->a:Lcom/jo0sef/flow/MainActivity;

    new-instance v2, Lcom/jo0sef/flow/FilesScreen$$ExternalSyntheticLambda13;

    invoke-direct {v2, p0, v0}, Lcom/jo0sef/flow/FilesScreen$$ExternalSyntheticLambda13;-><init>(Lcom/jo0sef/flow/FilesScreen;Ljava/io/File;)V

    invoke-virtual {v1, v2}, Lcom/jo0sef/flow/MainActivity;->pickFolder(Lcom/jo0sef/flow/MainActivity$UriCb;)V

    return-void
.end method

.method synthetic lambda$build$0$com-jo0sef-flow-FilesScreen(Landroid/view/View;)V
    .locals 0

    .line 40
    invoke-virtual {p0}, Lcom/jo0sef/flow/FilesScreen;->goUp()V

    return-void
.end method

.method synthetic lambda$build$1$com-jo0sef-flow-FilesScreen(Landroid/view/View;)V
    .locals 0

    .line 42
    invoke-virtual {p0}, Lcom/jo0sef/flow/FilesScreen;->barTapped()V

    return-void
.end method

.method synthetic lambda$build$2$com-jo0sef-flow-FilesScreen(Landroid/view/View;)V
    .locals 0

    .line 43
    invoke-virtual {p0}, Lcom/jo0sef/flow/FilesScreen;->sortMenu()V

    return-void
.end method

.method synthetic lambda$build$3$com-jo0sef-flow-FilesScreen(Landroid/view/View;)V
    .locals 0

    .line 44
    iget-object p1, p0, Lcom/jo0sef/flow/FilesScreen;->a:Lcom/jo0sef/flow/MainActivity;

    invoke-virtual {p1}, Lcom/jo0sef/flow/MainActivity;->openTrash()V

    return-void
.end method

.method synthetic lambda$build$4$com-jo0sef-flow-FilesScreen(Landroid/view/View;)V
    .locals 0

    .line 48
    invoke-virtual {p0}, Lcom/jo0sef/flow/FilesScreen;->newFolder()V

    return-void
.end method

.method synthetic lambda$build$5$com-jo0sef-flow-FilesScreen(Landroid/view/View;)V
    .locals 0

    .line 0
    const-string p1, "*/*"

    .line 49
    invoke-virtual {p0, p1}, Lcom/jo0sef/flow/FilesScreen;->importFiles(Ljava/lang/String;)V

    return-void
.end method

.method synthetic lambda$build$6$com-jo0sef-flow-FilesScreen(Landroid/view/View;)V
    .locals 0

    .line 50
    invoke-virtual {p0}, Lcom/jo0sef/flow/FilesScreen;->importFolder()V

    return-void
.end method

.method synthetic lambda$build$7$com-jo0sef-flow-FilesScreen(Landroid/view/View;)V
    .locals 0

    .line 0
    const-string p1, "image/*,video/*"

    .line 51
    invoke-virtual {p0, p1}, Lcom/jo0sef/flow/FilesScreen;->importFiles(Ljava/lang/String;)V

    return-void
.end method

.method synthetic lambda$build$8$com-jo0sef-flow-FilesScreen(Landroid/view/View;)V
    .locals 0

    .line 52
    iget-object p1, p0, Lcom/jo0sef/flow/FilesScreen;->a:Lcom/jo0sef/flow/MainActivity;

    invoke-virtual {p1}, Lcom/jo0sef/flow/MainActivity;->openTools()V

    return-void
.end method

.method synthetic lambda$build$9$com-jo0sef-flow-FilesScreen(Landroid/view/View;)V
    .locals 0

    .line 53
    invoke-virtual {p0}, Lcom/jo0sef/flow/FilesScreen;->toggleSelect()V

    return-void
.end method

.method synthetic lambda$deleteSelected$11$com-jo0sef-flow-FilesScreen()V
    .locals 3

    .line 94
    new-instance v0, Ljava/util/ArrayList;

    iget-object v1, p0, Lcom/jo0sef/flow/FilesScreen;->sel:Ljava/util/Set;

    invoke-direct {v0, v1}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    invoke-virtual {v0}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_1

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    invoke-static {}, Lcom/jo0sef/flow/Player;->active()Z

    move-result v2

    if-eqz v2, :cond_0

    sget-object v2, Lcom/jo0sef/flow/Player;->path:Ljava/lang/String;

    invoke-virtual {v2, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_0

    iget-object v2, p0, Lcom/jo0sef/flow/FilesScreen;->a:Lcom/jo0sef/flow/MainActivity;

    invoke-virtual {v2}, Lcom/jo0sef/flow/MainActivity;->stopPlayer()V

    :cond_0
    new-instance v2, Ljava/io/File;

    invoke-direct {v2, v1}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    invoke-static {v2}, Lcom/jo0sef/flow/Trash;->put(Ljava/io/File;)Z

    invoke-static {v2}, Lcom/jo0sef/flow/ToolsFix;->onAppDelete(Ljava/io/File;)V

    goto :goto_0

    :cond_1
    iget-object v0, p0, Lcom/jo0sef/flow/FilesScreen;->sel:Ljava/util/Set;

    invoke-interface {v0}, Ljava/util/Set;->clear()V

    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/jo0sef/flow/FilesScreen;->selecting:Z

    invoke-virtual {p0}, Lcom/jo0sef/flow/FilesScreen;->updateBar()V

    invoke-virtual {p0}, Lcom/jo0sef/flow/FilesScreen;->reload()V

    return-void
.end method

.method synthetic lambda$fetchCovers$39$com-jo0sef-flow-FilesScreen(Landroid/app/AlertDialog;Lcom/jo0sef/flow/Covers$Job;)V
    .locals 2

    .line 274
    :try_start_0
    invoke-virtual {p1}, Landroid/app/AlertDialog;->dismiss()V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    :catch_0
    invoke-static {}, Lcom/jo0sef/flow/Thumbs;->clear()V

    invoke-virtual {p0}, Lcom/jo0sef/flow/FilesScreen;->reload()V

    .line 275
    iget p1, p2, Lcom/jo0sef/flow/Covers$Job;->total:I

    if-nez p1, :cond_0

    const-string p1, "Every audio file here already has a cover."

    const-string p2, "\u0643\u0644 \u0645\u0644\u0641\u0627\u062a \u0627\u0644\u0635\u0648\u062a \u0647\u0646\u0627 \u0639\u0646\u062f\u0647\u0627 \u063a\u0644\u0627\u0641."

    invoke-static {p1, p2}, Lcom/jo0sef/flow/S;->l(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    goto :goto_1

    .line 276
    :cond_0
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    iget-boolean v0, p2, Lcom/jo0sef/flow/Covers$Job;->cancel:Z

    if-eqz v0, :cond_1

    const-string v0, "Stopped. Found "

    const-string v1, "\u0627\u062a\u0648\u0642\u0641. \u0644\u0642\u064a\u062a "

    goto :goto_0

    :cond_1
    const-string v0, "Found "

    const-string v1, "\u0644\u0642\u064a\u062a "

    :goto_0
    invoke-static {v0, v1}, Lcom/jo0sef/flow/S;->l(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v0, p2, Lcom/jo0sef/flow/Covers$Job;->found:I

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v0, " of "

    const-string v1, " \u0645\u0646 "

    invoke-static {v0, v1}, Lcom/jo0sef/flow/S;->l(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget p2, p2, Lcom/jo0sef/flow/Covers$Job;->total:I

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p2, " files without a cover. Songs with no confident match were left alone."

    const-string v0, " \u0645\u0644\u0641 \u0645\u0646 \u063a\u064a\u0631 \u063a\u0644\u0627\u0641. \u0627\u0644\u0623\u063a\u0627\u0646\u064a \u0627\u0644\u0644\u064a \u0645\u0644\u0642\u062a\u0634 \u0644\u064a\u0647\u0627 \u062a\u0637\u0627\u0628\u0642 \u0623\u0643\u064a\u062f \u0627\u062a\u0633\u0627\u0628\u062a \u0632\u064a \u0645\u0627 \u0647\u064a."

    invoke-static {p2, v0}, Lcom/jo0sef/flow/S;->l(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    .line 277
    :goto_1
    iget-object p2, p0, Lcom/jo0sef/flow/FilesScreen;->a:Lcom/jo0sef/flow/MainActivity;

    const-string v0, "Covers"

    const-string v1, "\u0627\u0644\u0623\u063a\u0644\u0641\u0629"

    invoke-static {v0, v1}, Lcom/jo0sef/flow/S;->l(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-static {p2, v0, p1}, Lcom/jo0sef/flow/Ui;->alert(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method synthetic lambda$fetchCovers$40$com-jo0sef-flow-FilesScreen(Ljava/util/List;Ljava/io/File;Lcom/jo0sef/flow/Covers$Job;Landroid/app/AlertDialog;)V
    .locals 5

    .line 262
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    if-eqz p1, :cond_0

    .line 263
    invoke-interface {v0, p1}, Ljava/util/List;->addAll(Ljava/util/Collection;)Z

    goto :goto_2

    .line 264
    :cond_0
    invoke-virtual {p2}, Ljava/io/File;->listFiles()[Ljava/io/File;

    move-result-object p1

    if-eqz p1, :cond_4

    array-length p2, p1

    const/4 v1, 0x0

    :goto_0
    if-ge v1, p2, :cond_4

    aget-object v2, p1, v1

    invoke-virtual {v2}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v3

    const-string v4, "."

    invoke-virtual {v3, v4}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v3

    if-nez v3, :cond_3

    invoke-static {v2}, Lcom/jo0sef/flow/S;->kind(Ljava/io/File;)I

    move-result v3

    const/4 v4, 0x3

    if-eq v3, v4, :cond_1

    goto :goto_1

    :cond_1
    invoke-virtual {v2}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v3

    invoke-static {v3}, Lcom/jo0sef/flow/Covers;->has(Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_2

    goto :goto_1

    :cond_2
    invoke-interface {v0, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :cond_3
    :goto_1
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 265
    :cond_4
    :goto_2
    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result p1

    iput p1, p3, Lcom/jo0sef/flow/Covers$Job;->total:I

    .line 266
    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_3
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result p2

    if-eqz p2, :cond_7

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Ljava/io/File;

    .line 267
    iget-boolean v0, p3, Lcom/jo0sef/flow/Covers$Job;->cancel:Z

    if-eqz v0, :cond_5

    goto :goto_4

    .line 268
    :cond_5
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "Checked "

    const-string v2, "\u0627\u062a\u0641\u062d\u0635 "

    invoke-static {v1, v2}, Lcom/jo0sef/flow/S;->l(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p3, Lcom/jo0sef/flow/Covers$Job;->done:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, " / "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p3, Lcom/jo0sef/flow/Covers$Job;->total:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, "\n"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Lcom/jo0sef/flow/S;->baseName(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Lcom/jo0sef/flow/S;->cleanTitle(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    iget-object v1, p0, Lcom/jo0sef/flow/FilesScreen;->a:Lcom/jo0sef/flow/MainActivity;

    new-instance v2, Lcom/jo0sef/flow/FilesScreen$$ExternalSyntheticLambda3;

    invoke-direct {v2, p4, v0}, Lcom/jo0sef/flow/FilesScreen$$ExternalSyntheticLambda3;-><init>(Landroid/app/AlertDialog;Ljava/lang/String;)V

    invoke-virtual {v1, v2}, Lcom/jo0sef/flow/MainActivity;->runOnUiThread(Ljava/lang/Runnable;)V

    .line 269
    invoke-virtual {p2}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0, p3}, Lcom/jo0sef/flow/Covers;->find(Ljava/lang/String;Lcom/jo0sef/flow/Covers$Job;)[B

    move-result-object v0

    if-eqz v0, :cond_6

    .line 270
    iget-boolean v1, p3, Lcom/jo0sef/flow/Covers$Job;->cancel:Z

    if-nez v1, :cond_6

    invoke-virtual {p2}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object p2

    invoke-static {p2, v0}, Lcom/jo0sef/flow/Covers;->saveSidecar(Ljava/lang/String;[B)V

    iget p2, p3, Lcom/jo0sef/flow/Covers$Job;->found:I

    add-int/lit8 p2, p2, 0x1

    iput p2, p3, Lcom/jo0sef/flow/Covers$Job;->found:I

    .line 271
    :cond_6
    iget p2, p3, Lcom/jo0sef/flow/Covers$Job;->done:I

    add-int/lit8 p2, p2, 0x1

    iput p2, p3, Lcom/jo0sef/flow/Covers$Job;->done:I

    goto :goto_3

    .line 273
    :cond_7
    :goto_4
    iget-object p1, p0, Lcom/jo0sef/flow/FilesScreen;->a:Lcom/jo0sef/flow/MainActivity;

    new-instance p2, Lcom/jo0sef/flow/FilesScreen$$ExternalSyntheticLambda4;

    invoke-direct {p2, p0, p4, p3}, Lcom/jo0sef/flow/FilesScreen$$ExternalSyntheticLambda4;-><init>(Lcom/jo0sef/flow/FilesScreen;Landroid/app/AlertDialog;Lcom/jo0sef/flow/Covers$Job;)V

    invoke-virtual {p1, p2}, Lcom/jo0sef/flow/MainActivity;->runOnUiThread(Ljava/lang/Runnable;)V

    return-void
.end method

.method synthetic lambda$importFiles$30$com-jo0sef-flow-FilesScreen(Landroid/app/AlertDialog;I)V
    .locals 3

    .line 224
    invoke-virtual {p1}, Landroid/app/AlertDialog;->dismiss()V

    iget-object p1, p0, Lcom/jo0sef/flow/FilesScreen;->a:Lcom/jo0sef/flow/MainActivity;

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "Imported "

    const-string v2, "\u0627\u062a\u0633\u062a\u0648\u0631\u062f "

    invoke-static {v1, v2}, Lcom/jo0sef/flow/S;->l(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-static {p1, p2}, Lcom/jo0sef/flow/Ui;->toast(Landroid/content/Context;Ljava/lang/String;)V

    invoke-virtual {p0}, Lcom/jo0sef/flow/FilesScreen;->reload()V

    return-void
.end method

.method synthetic lambda$importFiles$31$com-jo0sef-flow-FilesScreen(Ljava/util/List;Ljava/io/File;Landroid/app/AlertDialog;)V
    .locals 10

    .line 216
    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    const/4 v0, 0x0

    move v1, v0

    :catch_0
    :goto_0
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_3

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/net/Uri;

    :try_start_0
    const-string v9, "import"

    .line 218
    iget-object v3, p0, Lcom/jo0sef/flow/FilesScreen;->a:Lcom/jo0sef/flow/MainActivity;

    invoke-virtual {v3}, Lcom/jo0sef/flow/MainActivity;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v3

    const/4 v5, 0x0

    const/4 v6, 0x0

    const/4 v7, 0x0

    const/4 v8, 0x0

    move-object v4, v2

    invoke-virtual/range {v3 .. v8}, Landroid/content/ContentResolver;->query(Landroid/net/Uri;[Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;)Landroid/database/Cursor;

    move-result-object v3

    if-eqz v3, :cond_1

    .line 219
    invoke-interface {v3}, Landroid/database/Cursor;->moveToFirst()Z

    move-result v4

    if-eqz v4, :cond_0

    const-string v4, "_display_name"

    invoke-interface {v3, v4}, Landroid/database/Cursor;->getColumnIndex(Ljava/lang/String;)I

    move-result v4

    if-ltz v4, :cond_0

    invoke-interface {v3, v4}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v4

    move-object v9, v4

    :cond_0
    invoke-interface {v3}, Landroid/database/Cursor;->close()V

    .line 220
    :cond_1
    invoke-static {v9}, Lcom/jo0sef/flow/S;->safeName(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-static {p2, v3}, Lcom/jo0sef/flow/S;->unique(Ljava/io/File;Ljava/lang/String;)Ljava/io/File;

    move-result-object v3

    iget-object v4, p0, Lcom/jo0sef/flow/FilesScreen;->a:Lcom/jo0sef/flow/MainActivity;

    invoke-virtual {v4}, Lcom/jo0sef/flow/MainActivity;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v4

    invoke-virtual {v4, v2}, Landroid/content/ContentResolver;->openInputStream(Landroid/net/Uri;)Ljava/io/InputStream;

    move-result-object v2

    new-instance v4, Ljava/io/FileOutputStream;

    invoke-direct {v4, v3}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;)V

    const/high16 v3, 0x10000

    new-array v3, v3, [B

    .line 221
    :goto_1
    invoke-virtual {v2, v3}, Ljava/io/InputStream;->read([B)I

    move-result v5

    if-lez v5, :cond_2

    invoke-virtual {v4, v3, v0, v5}, Ljava/io/FileOutputStream;->write([BII)V

    goto :goto_1

    :cond_2
    invoke-virtual {v2}, Ljava/io/InputStream;->close()V

    invoke-virtual {v4}, Ljava/io/FileOutputStream;->close()V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 224
    :cond_3
    iget-object p1, p0, Lcom/jo0sef/flow/FilesScreen;->a:Lcom/jo0sef/flow/MainActivity;

    new-instance p2, Lcom/jo0sef/flow/FilesScreen$$ExternalSyntheticLambda1;

    invoke-direct {p2, p0, p3, v1}, Lcom/jo0sef/flow/FilesScreen$$ExternalSyntheticLambda1;-><init>(Lcom/jo0sef/flow/FilesScreen;Landroid/app/AlertDialog;I)V

    invoke-virtual {p1, p2}, Lcom/jo0sef/flow/MainActivity;->runOnUiThread(Ljava/lang/Runnable;)V

    return-void
.end method

.method synthetic lambda$importFiles$32$com-jo0sef-flow-FilesScreen(Ljava/io/File;Ljava/util/List;)V
    .locals 3

    .line 213
    iget-object v0, p0, Lcom/jo0sef/flow/FilesScreen;->a:Lcom/jo0sef/flow/MainActivity;

    const-string v1, "Importing..."

    const-string v2, "\u0628\u0633\u062a\u0648\u0631\u062f..."

    invoke-static {v1, v2}, Lcom/jo0sef/flow/S;->l(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/jo0sef/flow/Ui;->busy(Landroid/content/Context;Ljava/lang/String;)Landroid/app/AlertDialog;

    move-result-object v0

    .line 214
    new-instance v1, Ljava/lang/Thread;

    new-instance v2, Lcom/jo0sef/flow/FilesScreen$$ExternalSyntheticLambda8;

    invoke-direct {v2, p0, p2, p1, v0}, Lcom/jo0sef/flow/FilesScreen$$ExternalSyntheticLambda8;-><init>(Lcom/jo0sef/flow/FilesScreen;Ljava/util/List;Ljava/io/File;Landroid/app/AlertDialog;)V

    invoke-direct {v1, v2}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;)V

    .line 225
    invoke-virtual {v1}, Ljava/lang/Thread;->start()V

    return-void
.end method

.method synthetic lambda$importFolder$33$com-jo0sef-flow-FilesScreen(Landroid/app/AlertDialog;I)V
    .locals 3

    .line 243
    invoke-virtual {p1}, Landroid/app/AlertDialog;->dismiss()V

    iget-object p1, p0, Lcom/jo0sef/flow/FilesScreen;->a:Lcom/jo0sef/flow/MainActivity;

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "Imported "

    const-string v2, "\u0627\u062a\u0633\u062a\u0648\u0631\u062f "

    invoke-static {v1, v2}, Lcom/jo0sef/flow/S;->l(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-static {p1, p2}, Lcom/jo0sef/flow/Ui;->toast(Landroid/content/Context;Ljava/lang/String;)V

    invoke-virtual {p0}, Lcom/jo0sef/flow/FilesScreen;->reload()V

    return-void
.end method

.method synthetic lambda$importFolder$34$com-jo0sef-flow-FilesScreen(Landroid/net/Uri;Ljava/io/File;Landroid/app/AlertDialog;)V
    .locals 3

    .line 237
    :try_start_0
    invoke-static {p1}, Landroid/provider/DocumentsContract;->getTreeDocumentId(Landroid/net/Uri;)Ljava/lang/String;

    move-result-object v0

    const-string v1, ":"

    .line 238
    invoke-virtual {v0, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v1

    if-eqz v1, :cond_0

    const/16 v1, 0x3a

    invoke-virtual {v0, v1}, Ljava/lang/String;->lastIndexOf(I)I

    move-result v1

    add-int/lit8 v1, v1, 0x1

    invoke-virtual {v0, v1}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v1

    goto :goto_0

    :cond_0
    move-object v1, v0

    :goto_0
    const-string v2, "/"

    invoke-virtual {v1, v2}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v2

    if-eqz v2, :cond_1

    const/16 v2, 0x2f

    invoke-virtual {v1, v2}, Ljava/lang/String;->lastIndexOf(I)I

    move-result v2

    add-int/lit8 v2, v2, 0x1

    invoke-virtual {v1, v2}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v1

    .line 239
    :cond_1
    invoke-virtual {v1}, Ljava/lang/String;->isEmpty()Z

    move-result v2

    if-eqz v2, :cond_2

    const-string v1, "Folder"

    .line 240
    :cond_2
    invoke-static {v1}, Lcom/jo0sef/flow/S;->safeName(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-static {p2, v1}, Lcom/jo0sef/flow/S;->unique(Ljava/io/File;Ljava/lang/String;)Ljava/io/File;

    move-result-object p2

    invoke-virtual {p2}, Ljava/io/File;->mkdirs()Z

    .line 241
    iget-object v1, p0, Lcom/jo0sef/flow/FilesScreen;->a:Lcom/jo0sef/flow/MainActivity;

    invoke-virtual {v1}, Lcom/jo0sef/flow/MainActivity;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v1

    invoke-static {v1, p1, v0, p2}, Lcom/jo0sef/flow/S;->copyTree(Landroid/content/ContentResolver;Landroid/net/Uri;Ljava/lang/String;Ljava/io/File;)I

    move-result p1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_1

    :catchall_0
    const/4 p1, 0x0

    .line 243
    :goto_1
    iget-object p2, p0, Lcom/jo0sef/flow/FilesScreen;->a:Lcom/jo0sef/flow/MainActivity;

    new-instance v0, Lcom/jo0sef/flow/FilesScreen$$ExternalSyntheticLambda16;

    invoke-direct {v0, p0, p3, p1}, Lcom/jo0sef/flow/FilesScreen$$ExternalSyntheticLambda16;-><init>(Lcom/jo0sef/flow/FilesScreen;Landroid/app/AlertDialog;I)V

    invoke-virtual {p2, v0}, Lcom/jo0sef/flow/MainActivity;->runOnUiThread(Ljava/lang/Runnable;)V

    return-void
.end method

.method synthetic lambda$importFolder$35$com-jo0sef-flow-FilesScreen(Ljava/io/File;Ljava/util/List;)V
    .locals 3

    .line 0
    const/4 v0, 0x0

    .line 232
    invoke-interface {p2, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Landroid/net/Uri;

    .line 233
    iget-object v0, p0, Lcom/jo0sef/flow/FilesScreen;->a:Lcom/jo0sef/flow/MainActivity;

    const-string v1, "Importing..."

    const-string v2, "\u0628\u0633\u062a\u0648\u0631\u062f..."

    invoke-static {v1, v2}, Lcom/jo0sef/flow/S;->l(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/jo0sef/flow/Ui;->busy(Landroid/content/Context;Ljava/lang/String;)Landroid/app/AlertDialog;

    move-result-object v0

    .line 234
    new-instance v1, Ljava/lang/Thread;

    new-instance v2, Lcom/jo0sef/flow/FilesScreen$$ExternalSyntheticLambda42;

    invoke-direct {v2, p0, p2, p1, v0}, Lcom/jo0sef/flow/FilesScreen$$ExternalSyntheticLambda42;-><init>(Lcom/jo0sef/flow/FilesScreen;Landroid/net/Uri;Ljava/io/File;Landroid/app/AlertDialog;)V

    invoke-direct {v1, v2}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;)V

    .line 244
    invoke-virtual {v1}, Ljava/lang/Thread;->start()V

    return-void
.end method

.method synthetic lambda$menu$18$com-jo0sef-flow-FilesScreen(Ljava/io/File;)V
    .locals 1

    .line 182
    iget-object v0, p0, Lcom/jo0sef/flow/FilesScreen;->a:Lcom/jo0sef/flow/MainActivity;

    invoke-static {v0, p1}, Lcom/jo0sef/flow/Actions;->open(Landroid/content/Context;Ljava/io/File;)V

    return-void
.end method

.method synthetic lambda$menu$19$com-jo0sef-flow-FilesScreen(Ljava/io/File;)V
    .locals 0

    .line 183
    invoke-virtual {p0, p1}, Lcom/jo0sef/flow/FilesScreen;->rename(Ljava/io/File;)V

    return-void
.end method

.method synthetic lambda$menu$20$com-jo0sef-flow-FilesScreen(Ljava/io/File;)V
    .locals 0

    .line 184
    invoke-virtual {p0, p1}, Lcom/jo0sef/flow/FilesScreen;->moveTo(Ljava/io/File;)V

    return-void
.end method

.method synthetic lambda$menu$21$com-jo0sef-flow-FilesScreen(Ljava/io/File;)V
    .locals 2

    .line 185
    invoke-static {}, Lcom/jo0sef/flow/FilesScreen;->pins()Ljava/util/Set;

    move-result-object v0

    invoke-static {p1}, Lcom/jo0sef/flow/FilesScreen;->rel(Ljava/io/File;)Ljava/lang/String;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/Set;->remove(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_0

    invoke-static {p1}, Lcom/jo0sef/flow/FilesScreen;->rel(Ljava/io/File;)Ljava/lang/String;

    move-result-object p1

    invoke-interface {v0, p1}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    :cond_0
    invoke-static {v0}, Lcom/jo0sef/flow/FilesScreen;->savePins(Ljava/util/Set;)V

    invoke-virtual {p0}, Lcom/jo0sef/flow/FilesScreen;->reload()V

    return-void
.end method

.method synthetic lambda$menu$22$com-jo0sef-flow-FilesScreen(Ljava/io/File;)V
    .locals 1

    .line 186
    iget-object v0, p0, Lcom/jo0sef/flow/FilesScreen;->a:Lcom/jo0sef/flow/MainActivity;

    invoke-static {v0, p1}, Lcom/jo0sef/flow/Actions;->share(Landroid/content/Context;Ljava/io/File;)V

    return-void
.end method

.method synthetic lambda$menu$23$com-jo0sef-flow-FilesScreen(Ljava/io/File;)V
    .locals 1

    .line 186
    iget-object v0, p0, Lcom/jo0sef/flow/FilesScreen;->a:Lcom/jo0sef/flow/MainActivity;

    invoke-static {v0, p1}, Lcom/jo0sef/flow/ToolsFix;->saveDevice(Landroid/content/Context;Ljava/io/File;)V

    return-void
.end method

.method synthetic lambda$menu$24$com-jo0sef-flow-FilesScreen(Ljava/io/File;)V
    .locals 0

    .line 187
    invoke-static {p1}, Ljava/util/Collections;->singletonList(Ljava/lang/Object;)Ljava/util/List;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcom/jo0sef/flow/FilesScreen;->fetchCovers(Ljava/util/List;)V

    return-void
.end method

.method synthetic lambda$menu$25$com-jo0sef-flow-FilesScreen(Ljava/io/File;)V
    .locals 2

    .line 188
    iget-object v0, p0, Lcom/jo0sef/flow/FilesScreen;->a:Lcom/jo0sef/flow/MainActivity;

    new-instance v1, Lcom/jo0sef/flow/FilesScreen$$ExternalSyntheticLambda9;

    invoke-direct {v1, p0}, Lcom/jo0sef/flow/FilesScreen$$ExternalSyntheticLambda9;-><init>(Lcom/jo0sef/flow/FilesScreen;)V

    invoke-static {v0, p1, v1}, Lcom/jo0sef/flow/Actions;->moveToTrash(Landroid/content/Context;Ljava/io/File;Ljava/lang/Runnable;)V

    return-void
.end method

.method synthetic lambda$moveTo$29$com-jo0sef-flow-FilesScreen(Ljava/util/List;Ljava/io/File;I)V
    .locals 0

    .line 206
    invoke-interface {p1, p3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/io/File;

    invoke-virtual {p2}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object p3

    invoke-static {p1, p3}, Lcom/jo0sef/flow/S;->unique(Ljava/io/File;Ljava/lang/String;)Ljava/io/File;

    move-result-object p1

    invoke-virtual {p2, p1}, Ljava/io/File;->renameTo(Ljava/io/File;)Z

    move-result p1

    if-nez p1, :cond_0

    iget-object p1, p0, Lcom/jo0sef/flow/FilesScreen;->a:Lcom/jo0sef/flow/MainActivity;

    const-string p2, "Could not complete that."

    invoke-static {p2}, Lcom/jo0sef/flow/S;->t(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2

    invoke-static {p1, p2}, Lcom/jo0sef/flow/Ui;->toast(Landroid/content/Context;Ljava/lang/String;)V

    :cond_0
    invoke-virtual {p0}, Lcom/jo0sef/flow/FilesScreen;->reload()V

    return-void
.end method

.method synthetic lambda$newFolder$28$com-jo0sef-flow-FilesScreen(Ljava/lang/String;)V
    .locals 2

    .line 199
    invoke-virtual {p1}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_3

    const-string v0, "/"

    invoke-virtual {p1, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_0

    :cond_0
    new-instance v0, Ljava/io/File;

    iget-object v1, p0, Lcom/jo0sef/flow/FilesScreen;->dir:Ljava/io/File;

    invoke-direct {v0, v1, p1}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/io/File;->exists()Z

    move-result p1

    if-nez p1, :cond_1

    invoke-virtual {v0}, Ljava/io/File;->mkdirs()Z

    move-result p1

    if-nez p1, :cond_2

    :cond_1
    iget-object p1, p0, Lcom/jo0sef/flow/FilesScreen;->a:Lcom/jo0sef/flow/MainActivity;

    const-string v0, "Could not complete that."

    invoke-static {v0}, Lcom/jo0sef/flow/S;->t(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-static {p1, v0}, Lcom/jo0sef/flow/Ui;->toast(Landroid/content/Context;Ljava/lang/String;)V

    :cond_2
    invoke-virtual {p0}, Lcom/jo0sef/flow/FilesScreen;->reload()V

    :cond_3
    :goto_0
    return-void
.end method

.method synthetic lambda$reload$13$com-jo0sef-flow-FilesScreen(Ljava/io/File;Ljava/util/List;Ljava/lang/String;I)V
    .locals 2

    .line 0
    const/4 v0, 0x0

    .line 117
    iput-boolean v0, p0, Lcom/jo0sef/flow/FilesScreen;->loading:Z

    iget-object v1, p0, Lcom/jo0sef/flow/FilesScreen;->dir:Ljava/io/File;

    invoke-virtual {p1, v1}, Ljava/io/File;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_1

    iget-boolean p1, p0, Lcom/jo0sef/flow/FilesScreen;->again:Z

    if-eqz p1, :cond_0

    iput-boolean v0, p0, Lcom/jo0sef/flow/FilesScreen;->again:Z

    invoke-virtual {p0}, Lcom/jo0sef/flow/FilesScreen;->reload()V

    :cond_0
    return-void

    .line 118
    :cond_1
    iput-object p2, p0, Lcom/jo0sef/flow/FilesScreen;->shown:Ljava/util/List;

    iget-object p1, p0, Lcom/jo0sef/flow/FilesScreen;->ad:Lcom/jo0sef/flow/Adp;

    invoke-virtual {p1, p2}, Lcom/jo0sef/flow/Adp;->set(Ljava/util/List;)V

    invoke-interface {p2}, Ljava/util/List;->isEmpty()Z

    move-result p1

    iget-object p2, p0, Lcom/jo0sef/flow/FilesScreen;->empty:Landroid/widget/LinearLayout;

    if-eqz p1, :cond_2

    move p1, v0

    goto :goto_0

    :cond_2
    const/16 p1, 0x8

    :goto_0
    invoke-virtual {p2, p1}, Landroid/widget/LinearLayout;->setVisibility(I)V

    .line 119
    invoke-virtual {p3}, Ljava/lang/String;->isEmpty()Z

    move-result p1

    if-eqz p1, :cond_4

    if-eqz p4, :cond_3

    goto :goto_1

    :cond_3
    move p1, v0

    goto :goto_2

    :cond_4
    :goto_1
    const/4 p1, 0x1

    :goto_2
    iget-object p2, p0, Lcom/jo0sef/flow/FilesScreen;->emptyT:Landroid/widget/TextView;

    if-eqz p1, :cond_5

    const-string p3, "Nothing here"

    invoke-static {p3}, Lcom/jo0sef/flow/S;->t(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p3

    goto :goto_3

    :cond_5
    const-string p3, "This folder is empty"

    const-string p4, "\u0627\u0644\u0641\u0648\u0644\u062f\u0631 \u062f\u0647 \u0641\u0627\u0636\u064a"

    invoke-static {p3, p4}, Lcom/jo0sef/flow/S;->l(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p3

    :goto_3
    invoke-virtual {p2, p3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    iget-object p2, p0, Lcom/jo0sef/flow/FilesScreen;->emptyS:Landroid/widget/TextView;

    if-eqz p1, :cond_6

    const-string p1, "Try another filter or search."

    const-string p3, "\u062c\u0631\u0628 \u0641\u0644\u062a\u0631 \u062a\u0627\u0646\u064a \u0623\u0648 \u0628\u062d\u062b \u062a\u0627\u0646\u064a."

    goto :goto_4

    :cond_6
    const-string p1, "Import files or download something."

    const-string p3, "\u0627\u0633\u062a\u0648\u0631\u062f \u0645\u0644\u0641\u0627\u062a \u0623\u0648 \u0646\u0632\u0651\u0644 \u062d\u0627\u062c\u0629."

    :goto_4
    invoke-static {p1, p3}, Lcom/jo0sef/flow/S;->l(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p2, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 120
    iget-boolean p1, p0, Lcom/jo0sef/flow/FilesScreen;->again:Z

    if-eqz p1, :cond_7

    iput-boolean v0, p0, Lcom/jo0sef/flow/FilesScreen;->again:Z

    invoke-virtual {p0}, Lcom/jo0sef/flow/FilesScreen;->reload()V

    :cond_7
    return-void
.end method

.method synthetic lambda$reload$14$com-jo0sef-flow-FilesScreen(Ljava/io/File;ILjava/lang/String;Ljava/util/Set;ZI)V
    .locals 13

    .line 0
    move v5, p2

    .line 103
    invoke-virtual {p1}, Ljava/io/File;->listFiles()[Ljava/io/File;

    move-result-object v0

    new-instance v3, Ljava/util/ArrayList;

    invoke-direct {v3}, Ljava/util/ArrayList;-><init>()V

    const/4 v1, 0x0

    const/4 v2, 0x2

    const/4 v4, 0x1

    if-eqz v0, :cond_9

    .line 104
    array-length v6, v0

    move v7, v1

    :goto_0
    if-ge v7, v6, :cond_9

    aget-object v8, v0, v7

    .line 105
    invoke-virtual {v8}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v9

    const-string v10, "."

    invoke-virtual {v9, v10}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v9

    if-eqz v9, :cond_1

    :cond_0
    :goto_1
    move-object/from16 v10, p3

    goto :goto_2

    :cond_1
    invoke-static {v8}, Lcom/jo0sef/flow/S;->kind(Ljava/io/File;)I

    move-result v9

    if-ne v5, v4, :cond_2

    if-eqz v9, :cond_2

    goto :goto_1

    :cond_2
    if-ne v5, v2, :cond_3

    if-eq v9, v4, :cond_3

    goto :goto_1

    :cond_3
    const/4 v10, 0x3

    if-ne v5, v10, :cond_4

    if-eq v9, v2, :cond_4

    goto :goto_1

    :cond_4
    const/4 v11, 0x4

    if-ne v5, v11, :cond_5

    if-eq v9, v10, :cond_5

    goto :goto_1

    :cond_5
    const/4 v10, 0x5

    if-ne v5, v10, :cond_6

    if-lt v9, v11, :cond_0

    if-nez v9, :cond_6

    goto :goto_1

    .line 107
    :cond_6
    invoke-virtual/range {p3 .. p3}, Ljava/lang/String;->isEmpty()Z

    move-result v9

    if-nez v9, :cond_7

    invoke-virtual {v8}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v9

    sget-object v10, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {v9, v10}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v9

    move-object/from16 v10, p3

    invoke-virtual {v9, v10}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v9

    if-nez v9, :cond_8

    goto :goto_2

    :cond_7
    move-object/from16 v10, p3

    :cond_8
    invoke-interface {v3, v8}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :goto_2
    add-int/lit8 v7, v7, 0x1

    goto :goto_0

    :cond_9
    move-object/from16 v10, p3

    .line 109
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    invoke-interface {v3}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v6

    :goto_3
    invoke-interface {v6}, Ljava/util/Iterator;->hasNext()Z

    move-result v7

    if-eqz v7, :cond_b

    invoke-interface {v6}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Ljava/io/File;

    new-array v8, v2, [J

    invoke-virtual {v7}, Ljava/io/File;->lastModified()J

    move-result-wide v11

    aput-wide v11, v8, v1

    invoke-virtual {v7}, Ljava/io/File;->isDirectory()Z

    move-result v9

    if-eqz v9, :cond_a

    const-wide/16 v11, 0x0

    goto :goto_4

    :cond_a
    invoke-virtual {v7}, Ljava/io/File;->length()J

    move-result-wide v11

    :goto_4
    aput-wide v11, v8, v4

    invoke-interface {v0, v7, v8}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_3

    .line 110
    :cond_b
    new-instance v1, Lcom/jo0sef/flow/FilesScreen$$ExternalSyntheticLambda11;

    move-object/from16 v2, p4

    move/from16 v4, p5

    move/from16 v6, p6

    invoke-direct {v1, v2, v4, v6, v0}, Lcom/jo0sef/flow/FilesScreen$$ExternalSyntheticLambda11;-><init>(Ljava/util/Set;ZILjava/util/Map;)V

    invoke-static {v3, v1}, Ljava/util/Collections;->sort(Ljava/util/List;Ljava/util/Comparator;)V

    move-object v6, p0

    .line 116
    iget-object v7, v6, Lcom/jo0sef/flow/FilesScreen;->a:Lcom/jo0sef/flow/MainActivity;

    new-instance v8, Lcom/jo0sef/flow/FilesScreen$$ExternalSyntheticLambda12;

    move-object v0, v8

    move-object v1, p0

    move-object v2, p1

    move-object/from16 v4, p3

    move v5, p2

    invoke-direct/range {v0 .. v5}, Lcom/jo0sef/flow/FilesScreen$$ExternalSyntheticLambda12;-><init>(Lcom/jo0sef/flow/FilesScreen;Ljava/io/File;Ljava/util/List;Ljava/lang/String;I)V

    invoke-virtual {v7, v8}, Lcom/jo0sef/flow/MainActivity;->runOnUiThread(Ljava/lang/Runnable;)V

    return-void
.end method

.method synthetic lambda$rename$27$com-jo0sef-flow-FilesScreen(Ljava/io/File;Ljava/lang/String;)V
    .locals 2

    .line 193
    invoke-virtual {p2}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_3

    const-string v0, "/"

    invoke-virtual {p2, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_0

    :cond_0
    new-instance v0, Ljava/io/File;

    invoke-virtual {p1}, Ljava/io/File;->getParentFile()Ljava/io/File;

    move-result-object v1

    invoke-direct {v0, v1, p2}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 194
    invoke-virtual {v0}, Ljava/io/File;->exists()Z

    move-result p2

    if-eqz p2, :cond_1

    iget-object p1, p0, Lcom/jo0sef/flow/FilesScreen;->a:Lcom/jo0sef/flow/MainActivity;

    const-string p2, "That name is taken"

    const-string v0, "\u0627\u0644\u0627\u0633\u0645 \u062f\u0647 \u0645\u0633\u062a\u062e\u062f\u0645"

    invoke-static {p2, v0}, Lcom/jo0sef/flow/S;->l(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2

    invoke-static {p1, p2}, Lcom/jo0sef/flow/Ui;->toast(Landroid/content/Context;Ljava/lang/String;)V

    return-void

    .line 195
    :cond_1
    invoke-virtual {p1, v0}, Ljava/io/File;->renameTo(Ljava/io/File;)Z

    move-result p1

    if-nez p1, :cond_2

    iget-object p1, p0, Lcom/jo0sef/flow/FilesScreen;->a:Lcom/jo0sef/flow/MainActivity;

    const-string p2, "Could not complete that."

    invoke-static {p2}, Lcom/jo0sef/flow/S;->t(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2

    invoke-static {p1, p2}, Lcom/jo0sef/flow/Ui;->toast(Landroid/content/Context;Ljava/lang/String;)V

    :cond_2
    invoke-virtual {p0}, Lcom/jo0sef/flow/FilesScreen;->reload()V

    :cond_3
    :goto_0
    return-void
.end method

.method synthetic lambda$row$15$com-jo0sef-flow-FilesScreen(Ljava/io/File;Landroid/view/View;)V
    .locals 0

    .line 170
    invoke-virtual {p0, p1}, Lcom/jo0sef/flow/FilesScreen;->menu(Ljava/io/File;)V

    return-void
.end method

.method synthetic lambda$row$16$com-jo0sef-flow-FilesScreen(Ljava/io/File;Landroid/view/View;)V
    .locals 0

    .line 170
    invoke-virtual {p0, p1}, Lcom/jo0sef/flow/FilesScreen;->tap(Ljava/io/File;)V

    return-void
.end method

.method synthetic lambda$row$17$com-jo0sef-flow-FilesScreen(Ljava/io/File;Landroid/view/View;)Z
    .locals 0

    .line 170
    iget-boolean p2, p0, Lcom/jo0sef/flow/FilesScreen;->selecting:Z

    if-nez p2, :cond_0

    invoke-virtual {p0}, Lcom/jo0sef/flow/FilesScreen;->toggleSelect()V

    iget-object p2, p0, Lcom/jo0sef/flow/FilesScreen;->sel:Ljava/util/Set;

    invoke-virtual {p1}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object p1

    invoke-interface {p2, p1}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    invoke-virtual {p0}, Lcom/jo0sef/flow/FilesScreen;->updateBar()V

    iget-object p1, p0, Lcom/jo0sef/flow/FilesScreen;->ad:Lcom/jo0sef/flow/Adp;

    invoke-virtual {p1}, Lcom/jo0sef/flow/Adp;->notifyDataSetChanged()V

    :cond_0
    const/4 p1, 0x1

    return p1
.end method

.method synthetic lambda$sortMenu$36$com-jo0sef-flow-FilesScreen([II)V
    .locals 1

    .line 0
    const/4 v0, 0x6

    if-ge p2, v0, :cond_0

    .line 254
    iget-object v0, p0, Lcom/jo0sef/flow/FilesScreen;->dir:Ljava/io/File;

    aget p1, p1, p2

    invoke-static {v0, p1}, Lcom/jo0sef/flow/FilesScreen;->setSortFor(Ljava/io/File;I)V

    invoke-virtual {p0}, Lcom/jo0sef/flow/FilesScreen;->reload()V

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    invoke-virtual {p0, p1}, Lcom/jo0sef/flow/FilesScreen;->fetchCovers(Ljava/util/List;)V

    :goto_0
    return-void
.end method

.method synthetic lambda$updateChips$10$com-jo0sef-flow-FilesScreen(ILandroid/view/View;)V
    .locals 0

    .line 76
    iput p1, p0, Lcom/jo0sef/flow/FilesScreen;->filter:I

    invoke-virtual {p0}, Lcom/jo0sef/flow/FilesScreen;->updateChips()V

    invoke-virtual {p0}, Lcom/jo0sef/flow/FilesScreen;->reload()V

    return-void
.end method

.method menu(Ljava/io/File;)V
    .locals 5

    .line 180
    invoke-virtual {p1}, Ljava/io/File;->isDirectory()Z

    move-result v0

    invoke-static {}, Lcom/jo0sef/flow/FilesScreen;->pins()Ljava/util/Set;

    move-result-object v1

    invoke-static {p1}, Lcom/jo0sef/flow/FilesScreen;->rel(Ljava/io/File;)Ljava/lang/String;

    move-result-object v2

    invoke-interface {v1, v2}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v1

    .line 181
    new-instance v2, Ljava/util/ArrayList;

    invoke-direct {v2}, Ljava/util/ArrayList;-><init>()V

    new-instance v3, Ljava/util/ArrayList;

    invoke-direct {v3}, Ljava/util/ArrayList;-><init>()V

    if-nez v0, :cond_0

    const-string v4, "Open"

    .line 182
    invoke-static {v4}, Lcom/jo0sef/flow/S;->t(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-interface {v2, v4}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    new-instance v4, Lcom/jo0sef/flow/FilesScreen$$ExternalSyntheticLambda17;

    invoke-direct {v4, p0, p1}, Lcom/jo0sef/flow/FilesScreen$$ExternalSyntheticLambda17;-><init>(Lcom/jo0sef/flow/FilesScreen;Ljava/io/File;)V

    invoke-interface {v3, v4}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :cond_0
    const-string v4, "Rename"

    .line 183
    invoke-static {v4}, Lcom/jo0sef/flow/S;->t(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-interface {v2, v4}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    new-instance v4, Lcom/jo0sef/flow/FilesScreen$$ExternalSyntheticLambda18;

    invoke-direct {v4, p0, p1}, Lcom/jo0sef/flow/FilesScreen$$ExternalSyntheticLambda18;-><init>(Lcom/jo0sef/flow/FilesScreen;Ljava/io/File;)V

    invoke-interface {v3, v4}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    const-string v4, "Move to"

    .line 184
    invoke-static {v4}, Lcom/jo0sef/flow/S;->t(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-interface {v2, v4}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    new-instance v4, Lcom/jo0sef/flow/FilesScreen$$ExternalSyntheticLambda19;

    invoke-direct {v4, p0, p1}, Lcom/jo0sef/flow/FilesScreen$$ExternalSyntheticLambda19;-><init>(Lcom/jo0sef/flow/FilesScreen;Ljava/io/File;)V

    invoke-interface {v3, v4}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    if-eqz v1, :cond_1

    const-string v1, "Unpin"

    const-string v4, "\u0625\u0644\u063a\u0627\u0621 \u0627\u0644\u062a\u062b\u0628\u064a\u062a"

    goto :goto_0

    :cond_1
    const-string v1, "Pin to top"

    const-string v4, "\u062a\u062b\u0628\u064a\u062a \u0641\u064a \u0627\u0644\u0623\u0648\u0644"

    .line 185
    :goto_0
    invoke-static {v1, v4}, Lcom/jo0sef/flow/S;->l(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-interface {v2, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    new-instance v1, Lcom/jo0sef/flow/FilesScreen$$ExternalSyntheticLambda20;

    invoke-direct {v1, p0, p1}, Lcom/jo0sef/flow/FilesScreen$$ExternalSyntheticLambda20;-><init>(Lcom/jo0sef/flow/FilesScreen;Ljava/io/File;)V

    invoke-interface {v3, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    if-nez v0, :cond_2

    const-string v0, "Share"

    .line 186
    invoke-static {v0}, Lcom/jo0sef/flow/S;->t(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-interface {v2, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    new-instance v0, Lcom/jo0sef/flow/FilesScreen$$ExternalSyntheticLambda21;

    invoke-direct {v0, p0, p1}, Lcom/jo0sef/flow/FilesScreen$$ExternalSyntheticLambda21;-><init>(Lcom/jo0sef/flow/FilesScreen;Ljava/io/File;)V

    invoke-interface {v3, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    const-string v0, "Save to device"

    invoke-static {v0}, Lcom/jo0sef/flow/S;->t(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-interface {v2, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    new-instance v0, Lcom/jo0sef/flow/FilesScreen$$ExternalSyntheticLambda22;

    invoke-direct {v0, p0, p1}, Lcom/jo0sef/flow/FilesScreen$$ExternalSyntheticLambda22;-><init>(Lcom/jo0sef/flow/FilesScreen;Ljava/io/File;)V

    invoke-interface {v3, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 187
    :cond_2
    invoke-static {p1}, Lcom/jo0sef/flow/S;->kind(Ljava/io/File;)I

    move-result v0

    const/4 v1, 0x3

    if-ne v0, v1, :cond_3

    const-string v0, "Fetch cover for this song"

    const-string v1, "\u0647\u0627\u062a \u063a\u0644\u0627\u0641 \u0627\u0644\u0623\u063a\u0646\u064a\u0629 \u062f\u064a"

    invoke-static {v0, v1}, Lcom/jo0sef/flow/S;->l(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-interface {v2, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    new-instance v0, Lcom/jo0sef/flow/FilesScreen$$ExternalSyntheticLambda23;

    invoke-direct {v0, p0, p1}, Lcom/jo0sef/flow/FilesScreen$$ExternalSyntheticLambda23;-><init>(Lcom/jo0sef/flow/FilesScreen;Ljava/io/File;)V

    invoke-interface {v3, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :cond_3
    const-string v0, "Delete"

    .line 188
    invoke-static {v0}, Lcom/jo0sef/flow/S;->t(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-interface {v2, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    new-instance v0, Lcom/jo0sef/flow/FilesScreen$$ExternalSyntheticLambda24;

    invoke-direct {v0, p0, p1}, Lcom/jo0sef/flow/FilesScreen$$ExternalSyntheticLambda24;-><init>(Lcom/jo0sef/flow/FilesScreen;Ljava/io/File;)V

    invoke-interface {v3, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 189
    iget-object v0, p0, Lcom/jo0sef/flow/FilesScreen;->a:Lcom/jo0sef/flow/MainActivity;

    invoke-virtual {p1}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Lcom/jo0sef/flow/S;->cleanTitle(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    const/4 v1, 0x0

    new-array v1, v1, [Ljava/lang/String;

    invoke-interface {v2, v1}, Ljava/util/List;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    move-result-object v1

    check-cast v1, [Ljava/lang/String;

    new-instance v2, Lcom/jo0sef/flow/FilesScreen$$ExternalSyntheticLambda25;

    invoke-direct {v2, v3}, Lcom/jo0sef/flow/FilesScreen$$ExternalSyntheticLambda25;-><init>(Ljava/util/List;)V

    invoke-static {v0, p1, v1, v2}, Lcom/jo0sef/flow/Ui;->choose(Landroid/content/Context;Ljava/lang/String;[Ljava/lang/String;Lcom/jo0sef/flow/Ui$Pick;)V

    return-void
.end method

.method moveTo(Ljava/io/File;)V
    .locals 7

    .line 202
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    invoke-static {}, Lcom/jo0sef/flow/S;->docs()Ljava/io/File;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    invoke-static {}, Lcom/jo0sef/flow/S;->docs()Ljava/io/File;

    move-result-object v1

    const/4 v2, 0x0

    invoke-virtual {p0, v1, v0, v2}, Lcom/jo0sef/flow/FilesScreen;->collect(Ljava/io/File;Ljava/util/List;I)V

    .line 203
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    new-instance v3, Ljava/util/ArrayList;

    invoke-direct {v3}, Ljava/util/ArrayList;-><init>()V

    .line 204
    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_0
    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_3

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/io/File;

    invoke-virtual {p1}, Ljava/io/File;->getParentFile()Ljava/io/File;

    move-result-object v5

    invoke-virtual {v4, v5}, Ljava/io/File;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-nez v5, :cond_0

    invoke-virtual {p1}, Ljava/io/File;->isDirectory()Z

    move-result v5

    if-eqz v5, :cond_1

    invoke-virtual {v4}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {p1}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v5, v6}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v5

    if-eqz v5, :cond_1

    goto :goto_0

    :cond_1
    invoke-interface {v3, v4}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    invoke-static {}, Lcom/jo0sef/flow/S;->docs()Ljava/io/File;

    move-result-object v5

    invoke-virtual {v4, v5}, Ljava/io/File;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_2

    const-string v4, "My Files"

    invoke-static {v4}, Lcom/jo0sef/flow/S;->t(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    goto :goto_1

    :cond_2
    invoke-static {v4}, Lcom/jo0sef/flow/FilesScreen;->rel(Ljava/io/File;)Ljava/lang/String;

    move-result-object v4

    :goto_1
    invoke-interface {v1, v4}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_0

    .line 205
    :cond_3
    invoke-interface {v3}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_4

    iget-object p1, p0, Lcom/jo0sef/flow/FilesScreen;->a:Lcom/jo0sef/flow/MainActivity;

    const-string v0, "No other folder"

    const-string v1, "\u0645\u0641\u064a\u0634 \u0641\u0648\u0644\u062f\u0631 \u062a\u0627\u0646\u064a"

    invoke-static {v0, v1}, Lcom/jo0sef/flow/S;->l(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-static {p1, v0}, Lcom/jo0sef/flow/Ui;->toast(Landroid/content/Context;Ljava/lang/String;)V

    return-void

    .line 206
    :cond_4
    iget-object v0, p0, Lcom/jo0sef/flow/FilesScreen;->a:Lcom/jo0sef/flow/MainActivity;

    const-string v4, "Move to"

    invoke-static {v4}, Lcom/jo0sef/flow/S;->t(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    new-array v2, v2, [Ljava/lang/String;

    invoke-interface {v1, v2}, Ljava/util/List;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    move-result-object v1

    check-cast v1, [Ljava/lang/String;

    new-instance v2, Lcom/jo0sef/flow/FilesScreen$$ExternalSyntheticLambda14;

    invoke-direct {v2, p0, v3, p1}, Lcom/jo0sef/flow/FilesScreen$$ExternalSyntheticLambda14;-><init>(Lcom/jo0sef/flow/FilesScreen;Ljava/util/List;Ljava/io/File;)V

    invoke-static {v0, v4, v1, v2}, Lcom/jo0sef/flow/Ui;->choose(Landroid/content/Context;Ljava/lang/String;[Ljava/lang/String;Lcom/jo0sef/flow/Ui$Pick;)V

    return-void
.end method

.method newFolder()V
    .locals 5

    .line 199
    iget-object v0, p0, Lcom/jo0sef/flow/FilesScreen;->a:Lcom/jo0sef/flow/MainActivity;

    const-string v1, "New folder"

    invoke-static {v1}, Lcom/jo0sef/flow/S;->t(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    const-string v2, "Create"

    invoke-static {v2}, Lcom/jo0sef/flow/S;->t(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    new-instance v3, Lcom/jo0sef/flow/FilesScreen$$ExternalSyntheticLambda0;

    invoke-direct {v3, p0}, Lcom/jo0sef/flow/FilesScreen$$ExternalSyntheticLambda0;-><init>(Lcom/jo0sef/flow/FilesScreen;)V

    const-string v4, ""

    invoke-static {v0, v1, v4, v2, v3}, Lcom/jo0sef/flow/Ui;->input(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lcom/jo0sef/flow/Ui$Text;)V

    return-void
.end method

.method onShow()V
    .locals 1

    .line 78
    invoke-static {}, Lcom/jo0sef/flow/Trash;->autoPurge()V

    iget-object v0, p0, Lcom/jo0sef/flow/FilesScreen;->dir:Ljava/io/File;

    invoke-virtual {v0}, Ljava/io/File;->exists()Z

    move-result v0

    if-nez v0, :cond_0

    invoke-static {}, Lcom/jo0sef/flow/S;->docs()Ljava/io/File;

    move-result-object v0

    iput-object v0, p0, Lcom/jo0sef/flow/FilesScreen;->dir:Ljava/io/File;

    :cond_0
    invoke-virtual {p0}, Lcom/jo0sef/flow/FilesScreen;->updateBar()V

    invoke-virtual {p0}, Lcom/jo0sef/flow/FilesScreen;->reload()V

    return-void
.end method

.method open(Ljava/io/File;)V
    .locals 0

    .line 82
    iput-object p1, p0, Lcom/jo0sef/flow/FilesScreen;->dir:Ljava/io/File;

    iget-object p1, p0, Lcom/jo0sef/flow/FilesScreen;->sel:Ljava/util/Set;

    invoke-interface {p1}, Ljava/util/Set;->clear()V

    invoke-virtual {p0}, Lcom/jo0sef/flow/FilesScreen;->updateBar()V

    invoke-virtual {p0}, Lcom/jo0sef/flow/FilesScreen;->reload()V

    return-void
.end method

.method reload()V
    .locals 10

    .line 99
    iget-boolean v0, p0, Lcom/jo0sef/flow/FilesScreen;->loading:Z

    const/4 v1, 0x1

    if-eqz v0, :cond_0

    iput-boolean v1, p0, Lcom/jo0sef/flow/FilesScreen;->again:Z

    return-void

    :cond_0
    iput-boolean v1, p0, Lcom/jo0sef/flow/FilesScreen;->loading:Z

    .line 100
    iget-object v4, p0, Lcom/jo0sef/flow/FilesScreen;->dir:Ljava/io/File;

    iget-object v0, p0, Lcom/jo0sef/flow/FilesScreen;->query:Ljava/lang/String;

    sget-object v2, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {v0, v2}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v6

    iget v5, p0, Lcom/jo0sef/flow/FilesScreen;->filter:I

    invoke-static {v4}, Lcom/jo0sef/flow/FilesScreen;->sortFor(Ljava/io/File;)I

    move-result v9

    sget-object v0, Lcom/jo0sef/flow/S;->sp:Landroid/content/SharedPreferences;

    const-string v2, "foldersfirst"

    invoke-interface {v0, v2, v1}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v8

    .line 101
    invoke-static {}, Lcom/jo0sef/flow/FilesScreen;->pins()Ljava/util/Set;

    move-result-object v7

    .line 102
    new-instance v0, Ljava/lang/Thread;

    new-instance v1, Lcom/jo0sef/flow/FilesScreen$$ExternalSyntheticLambda10;

    move-object v2, v1

    move-object v3, p0

    invoke-direct/range {v2 .. v9}, Lcom/jo0sef/flow/FilesScreen$$ExternalSyntheticLambda10;-><init>(Lcom/jo0sef/flow/FilesScreen;Ljava/io/File;ILjava/lang/String;Ljava/util/Set;ZI)V

    invoke-direct {v0, v1}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;)V

    .line 122
    invoke-virtual {v0}, Ljava/lang/Thread;->start()V

    return-void
.end method

.method rename(Ljava/io/File;)V
    .locals 5

    .line 192
    iget-object v0, p0, Lcom/jo0sef/flow/FilesScreen;->a:Lcom/jo0sef/flow/MainActivity;

    const-string v1, "Rename"

    invoke-static {v1}, Lcom/jo0sef/flow/S;->t(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p1}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v3

    invoke-static {v1}, Lcom/jo0sef/flow/S;->t(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    new-instance v4, Lcom/jo0sef/flow/FilesScreen$$ExternalSyntheticLambda41;

    invoke-direct {v4, p0, p1}, Lcom/jo0sef/flow/FilesScreen$$ExternalSyntheticLambda41;-><init>(Lcom/jo0sef/flow/FilesScreen;Ljava/io/File;)V

    invoke-static {v0, v2, v3, v1, v4}, Lcom/jo0sef/flow/Ui;->input(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lcom/jo0sef/flow/Ui$Text;)V

    return-void
.end method

.method row(Ljava/io/File;ILandroid/view/View;Landroid/view/ViewGroup;)Landroid/view/View;
    .locals 23

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    const/high16 v3, 0x41400000    # 12.0f

    const-string v4, ""

    const/4 v5, -0x1

    const/4 v6, 0x1

    const/4 v7, 0x0

    if-nez p3, :cond_0

    .line 141
    new-instance v8, Landroid/widget/FrameLayout;

    iget-object v9, v0, Lcom/jo0sef/flow/FilesScreen;->a:Lcom/jo0sef/flow/MainActivity;

    invoke-direct {v8, v9}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;)V

    const/high16 v9, 0x41200000    # 10.0f

    invoke-static {v9}, Lcom/jo0sef/flow/Ui;->dp(F)I

    move-result v10

    invoke-virtual {v8, v7, v7, v7, v10}, Landroid/widget/FrameLayout;->setPaddingRelative(IIII)V

    new-instance v10, Landroid/widget/AbsListView$LayoutParams;

    const/4 v11, -0x2

    invoke-direct {v10, v5, v11}, Landroid/widget/AbsListView$LayoutParams;-><init>(II)V

    invoke-virtual {v8, v10}, Landroid/widget/FrameLayout;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 142
    new-instance v10, Lcom/jo0sef/flow/FilesScreen$H;

    invoke-direct {v10}, Lcom/jo0sef/flow/FilesScreen$H;-><init>()V

    new-instance v12, Landroid/widget/LinearLayout;

    iget-object v13, v0, Lcom/jo0sef/flow/FilesScreen;->a:Lcom/jo0sef/flow/MainActivity;

    invoke-direct {v12, v13}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    iput-object v12, v10, Lcom/jo0sef/flow/FilesScreen$H;->root:Landroid/widget/LinearLayout;

    iget-object v12, v10, Lcom/jo0sef/flow/FilesScreen$H;->root:Landroid/widget/LinearLayout;

    const/16 v13, 0x10

    invoke-virtual {v12, v13}, Landroid/widget/LinearLayout;->setGravity(I)V

    iget-object v12, v10, Lcom/jo0sef/flow/FilesScreen$H;->root:Landroid/widget/LinearLayout;

    invoke-static {v3}, Lcom/jo0sef/flow/Ui;->dp(F)I

    move-result v14

    invoke-static {v9}, Lcom/jo0sef/flow/Ui;->dp(F)I

    move-result v15

    const/high16 v16, 0x40c00000    # 6.0f

    invoke-static/range {v16 .. v16}, Lcom/jo0sef/flow/Ui;->dp(F)I

    move-result v11

    invoke-static {v9}, Lcom/jo0sef/flow/Ui;->dp(F)I

    move-result v2

    invoke-virtual {v12, v14, v15, v11, v2}, Landroid/widget/LinearLayout;->setPaddingRelative(IIII)V

    iget-object v2, v10, Lcom/jo0sef/flow/FilesScreen$H;->root:Landroid/widget/LinearLayout;

    const/high16 v11, 0x41b00000    # 22.0f

    invoke-static {v2, v11}, Lcom/jo0sef/flow/Ui;->glass(Landroid/view/View;F)V

    .line 143
    new-instance v2, Landroid/widget/FrameLayout;

    iget-object v11, v0, Lcom/jo0sef/flow/FilesScreen;->a:Lcom/jo0sef/flow/MainActivity;

    invoke-direct {v2, v11}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;)V

    iput-object v2, v10, Lcom/jo0sef/flow/FilesScreen$H;->tile:Landroid/widget/FrameLayout;

    new-instance v2, Landroid/widget/ImageView;

    iget-object v11, v0, Lcom/jo0sef/flow/FilesScreen;->a:Lcom/jo0sef/flow/MainActivity;

    invoke-direct {v2, v11}, Landroid/widget/ImageView;-><init>(Landroid/content/Context;)V

    iput-object v2, v10, Lcom/jo0sef/flow/FilesScreen$H;->ic:Landroid/widget/ImageView;

    iget-object v2, v10, Lcom/jo0sef/flow/FilesScreen$H;->tile:Landroid/widget/FrameLayout;

    iget-object v11, v10, Lcom/jo0sef/flow/FilesScreen$H;->ic:Landroid/widget/ImageView;

    new-instance v12, Landroid/widget/FrameLayout$LayoutParams;

    const/high16 v14, 0x41d00000    # 26.0f

    invoke-static {v14}, Lcom/jo0sef/flow/Ui;->dp(F)I

    move-result v15

    invoke-static {v14}, Lcom/jo0sef/flow/Ui;->dp(F)I

    move-result v14

    const/16 v9, 0x11

    invoke-direct {v12, v15, v14, v9}, Landroid/widget/FrameLayout$LayoutParams;-><init>(III)V

    invoke-virtual {v2, v11, v12}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 144
    new-instance v2, Landroid/widget/ImageView;

    iget-object v9, v0, Lcom/jo0sef/flow/FilesScreen;->a:Lcom/jo0sef/flow/MainActivity;

    invoke-direct {v2, v9}, Landroid/widget/ImageView;-><init>(Landroid/content/Context;)V

    iput-object v2, v10, Lcom/jo0sef/flow/FilesScreen$H;->th:Landroid/widget/ImageView;

    iget-object v2, v10, Lcom/jo0sef/flow/FilesScreen$H;->th:Landroid/widget/ImageView;

    sget-object v9, Landroid/widget/ImageView$ScaleType;->CENTER_CROP:Landroid/widget/ImageView$ScaleType;

    invoke-virtual {v2, v9}, Landroid/widget/ImageView;->setScaleType(Landroid/widget/ImageView$ScaleType;)V

    iget-object v2, v10, Lcom/jo0sef/flow/FilesScreen$H;->th:Landroid/widget/ImageView;

    invoke-virtual {v2, v6}, Landroid/widget/ImageView;->setClipToOutline(Z)V

    .line 145
    iget-object v2, v10, Lcom/jo0sef/flow/FilesScreen$H;->th:Landroid/widget/ImageView;

    new-instance v9, Lcom/jo0sef/flow/FilesScreen$2;

    invoke-direct {v9, v0}, Lcom/jo0sef/flow/FilesScreen$2;-><init>(Lcom/jo0sef/flow/FilesScreen;)V

    invoke-virtual {v2, v9}, Landroid/widget/ImageView;->setOutlineProvider(Landroid/view/ViewOutlineProvider;)V

    .line 146
    iget-object v2, v10, Lcom/jo0sef/flow/FilesScreen$H;->tile:Landroid/widget/FrameLayout;

    iget-object v9, v10, Lcom/jo0sef/flow/FilesScreen$H;->th:Landroid/widget/ImageView;

    new-instance v11, Landroid/widget/FrameLayout$LayoutParams;

    invoke-direct {v11, v5, v5}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v2, v9, v11}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    iget-object v2, v10, Lcom/jo0sef/flow/FilesScreen$H;->root:Landroid/widget/LinearLayout;

    iget-object v9, v10, Lcom/jo0sef/flow/FilesScreen$H;->tile:Landroid/widget/FrameLayout;

    const/high16 v11, 0x42500000    # 52.0f

    invoke-static {v11}, Lcom/jo0sef/flow/Ui;->dp(F)I

    move-result v12

    invoke-static {v11}, Lcom/jo0sef/flow/Ui;->dp(F)I

    move-result v11

    invoke-static {v12, v11}, Lcom/jo0sef/flow/Ui;->lp(II)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v11

    invoke-virtual {v2, v9, v11}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 147
    new-instance v2, Landroid/widget/LinearLayout;

    iget-object v9, v0, Lcom/jo0sef/flow/FilesScreen;->a:Lcom/jo0sef/flow/MainActivity;

    invoke-direct {v2, v9}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    invoke-virtual {v2, v6}, Landroid/widget/LinearLayout;->setOrientation(I)V

    invoke-static {v3}, Lcom/jo0sef/flow/Ui;->dp(F)I

    move-result v9

    const/high16 v11, 0x40800000    # 4.0f

    invoke-static {v11}, Lcom/jo0sef/flow/Ui;->dp(F)I

    move-result v11

    invoke-virtual {v2, v9, v7, v11, v7}, Landroid/widget/LinearLayout;->setPaddingRelative(IIII)V

    .line 148
    iget-object v9, v0, Lcom/jo0sef/flow/FilesScreen;->a:Lcom/jo0sef/flow/MainActivity;

    const/high16 v11, 0x41700000    # 15.0f

    invoke-static {v9, v4, v11, v6}, Lcom/jo0sef/flow/Ui;->tv(Landroid/content/Context;Ljava/lang/String;FZ)Landroid/widget/TextView;

    move-result-object v9

    iput-object v9, v10, Lcom/jo0sef/flow/FilesScreen$H;->name:Landroid/widget/TextView;

    iget-object v9, v10, Lcom/jo0sef/flow/FilesScreen$H;->name:Landroid/widget/TextView;

    invoke-virtual {v9, v6}, Landroid/widget/TextView;->setMaxLines(I)V

    iget-object v9, v10, Lcom/jo0sef/flow/FilesScreen$H;->name:Landroid/widget/TextView;

    sget-object v11, Landroid/text/TextUtils$TruncateAt;->MIDDLE:Landroid/text/TextUtils$TruncateAt;

    invoke-virtual {v9, v11}, Landroid/widget/TextView;->setEllipsize(Landroid/text/TextUtils$TruncateAt;)V

    iget-object v9, v10, Lcom/jo0sef/flow/FilesScreen$H;->name:Landroid/widget/TextView;

    invoke-virtual {v2, v9}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 149
    new-instance v9, Landroid/widget/LinearLayout;

    iget-object v11, v0, Lcom/jo0sef/flow/FilesScreen;->a:Lcom/jo0sef/flow/MainActivity;

    invoke-direct {v9, v11}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    invoke-virtual {v9, v13}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 150
    iget-object v11, v0, Lcom/jo0sef/flow/FilesScreen;->a:Lcom/jo0sef/flow/MainActivity;

    const/high16 v12, 0x41200000    # 10.0f

    invoke-static {v11, v4, v12, v6, v5}, Lcom/jo0sef/flow/Ui;->tv(Landroid/content/Context;Ljava/lang/String;FZI)Landroid/widget/TextView;

    move-result-object v11

    iput-object v11, v10, Lcom/jo0sef/flow/FilesScreen$H;->badge:Landroid/widget/TextView;

    iget-object v11, v10, Lcom/jo0sef/flow/FilesScreen$H;->badge:Landroid/widget/TextView;

    const/high16 v12, 0x41000000    # 8.0f

    invoke-static {v12}, Lcom/jo0sef/flow/Ui;->dp(F)I

    move-result v13

    const/high16 v14, 0x40000000    # 2.0f

    invoke-static {v14}, Lcom/jo0sef/flow/Ui;->dp(F)I

    move-result v15

    invoke-static {v12}, Lcom/jo0sef/flow/Ui;->dp(F)I

    move-result v5

    invoke-static {v14}, Lcom/jo0sef/flow/Ui;->dp(F)I

    move-result v14

    invoke-virtual {v11, v13, v15, v5, v14}, Landroid/widget/TextView;->setPaddingRelative(IIII)V

    iget-object v5, v10, Lcom/jo0sef/flow/FilesScreen$H;->badge:Landroid/widget/TextView;

    const/4 v11, -0x2

    invoke-static {v11, v11}, Lcom/jo0sef/flow/Ui;->lp(II)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v13

    const/4 v11, 0x0

    invoke-static {v13, v11, v11, v12, v11}, Lcom/jo0sef/flow/Ui;->margins(Landroid/widget/LinearLayout$LayoutParams;FFFF)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v13

    invoke-virtual {v9, v5, v13}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 151
    iget-object v5, v0, Lcom/jo0sef/flow/FilesScreen;->a:Lcom/jo0sef/flow/MainActivity;

    invoke-static {}, Lcom/jo0sef/flow/S;->sub()I

    move-result v12

    invoke-static {v5, v4, v3, v7, v12}, Lcom/jo0sef/flow/Ui;->tv(Landroid/content/Context;Ljava/lang/String;FZI)Landroid/widget/TextView;

    move-result-object v5

    iput-object v5, v10, Lcom/jo0sef/flow/FilesScreen$H;->meta:Landroid/widget/TextView;

    iget-object v5, v10, Lcom/jo0sef/flow/FilesScreen$H;->meta:Landroid/widget/TextView;

    invoke-virtual {v5, v6}, Landroid/widget/TextView;->setMaxLines(I)V

    iget-object v5, v10, Lcom/jo0sef/flow/FilesScreen$H;->meta:Landroid/widget/TextView;

    invoke-virtual {v9, v5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    const/4 v5, -0x2

    invoke-static {v5, v5}, Lcom/jo0sef/flow/Ui;->lp(II)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v5

    const/high16 v12, 0x40a00000    # 5.0f

    invoke-static {v5, v11, v12, v11, v11}, Lcom/jo0sef/flow/Ui;->margins(Landroid/widget/LinearLayout$LayoutParams;FFFF)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v5

    invoke-virtual {v2, v9, v5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 152
    iget-object v5, v10, Lcom/jo0sef/flow/FilesScreen$H;->root:Landroid/widget/LinearLayout;

    const/high16 v9, 0x3f800000    # 1.0f

    invoke-static {v9}, Lcom/jo0sef/flow/Ui;->lpw(F)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v9

    invoke-virtual {v5, v2, v9}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 153
    iget-object v2, v0, Lcom/jo0sef/flow/FilesScreen;->a:Lcom/jo0sef/flow/MainActivity;

    const v18, 0x7f020015

    const/high16 v19, 0x42300000    # 44.0f

    const/high16 v20, 0x41b00000    # 22.0f

    invoke-static {}, Lcom/jo0sef/flow/S;->sub()I

    move-result v21

    const/16 v22, 0x0

    move-object/from16 v17, v2

    invoke-static/range {v17 .. v22}, Lcom/jo0sef/flow/Ui;->iconBtn(Landroid/content/Context;IFFILandroid/view/View$OnClickListener;)Landroid/widget/ImageView;

    move-result-object v2

    iput-object v2, v10, Lcom/jo0sef/flow/FilesScreen$H;->more:Landroid/widget/ImageView;

    iget-object v2, v10, Lcom/jo0sef/flow/FilesScreen$H;->root:Landroid/widget/LinearLayout;

    iget-object v5, v10, Lcom/jo0sef/flow/FilesScreen$H;->more:Landroid/widget/ImageView;

    invoke-virtual {v2, v5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 154
    iget-object v2, v0, Lcom/jo0sef/flow/FilesScreen;->a:Lcom/jo0sef/flow/MainActivity;

    const v5, 0x7f020003

    const/high16 v9, 0x41c00000    # 24.0f

    const/4 v11, -0x1

    invoke-static {v2, v5, v9, v11}, Lcom/jo0sef/flow/Ui;->icon(Landroid/content/Context;IFI)Landroid/widget/ImageView;

    move-result-object v2

    iput-object v2, v10, Lcom/jo0sef/flow/FilesScreen$H;->check:Landroid/widget/ImageView;

    iget-object v2, v10, Lcom/jo0sef/flow/FilesScreen$H;->root:Landroid/widget/LinearLayout;

    iget-object v5, v10, Lcom/jo0sef/flow/FilesScreen$H;->check:Landroid/widget/ImageView;

    invoke-virtual {v2, v5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 155
    iget-object v2, v10, Lcom/jo0sef/flow/FilesScreen$H;->root:Landroid/widget/LinearLayout;

    invoke-virtual {v8, v2}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;)V

    invoke-virtual {v8, v10}, Landroid/widget/FrameLayout;->setTag(Ljava/lang/Object;)V

    goto :goto_0

    :cond_0
    move v11, v5

    .line 156
    move-object/from16 v8, p3

    check-cast v8, Landroid/widget/FrameLayout;

    invoke-virtual {v8}, Landroid/widget/FrameLayout;->getTag()Ljava/lang/Object;

    move-result-object v2

    move-object v10, v2

    check-cast v10, Lcom/jo0sef/flow/FilesScreen$H;

    .line 157
    :goto_0
    invoke-static/range {p1 .. p1}, Lcom/jo0sef/flow/S;->kind(Ljava/io/File;)I

    move-result v2

    invoke-static {v2}, Lcom/jo0sef/flow/FilesScreen;->kindColor(I)I

    move-result v5

    .line 158
    iget-object v9, v10, Lcom/jo0sef/flow/FilesScreen$H;->tile:Landroid/widget/FrameLayout;

    const v12, 0x3e6147ae    # 0.22f

    invoke-static {v5, v12}, Lcom/jo0sef/flow/S;->alpha(IF)I

    move-result v12

    const/high16 v13, 0x41600000    # 14.0f

    invoke-static {v9, v12, v13}, Lcom/jo0sef/flow/Ui;->pill(Landroid/view/View;IF)V

    iget-object v9, v10, Lcom/jo0sef/flow/FilesScreen$H;->ic:Landroid/widget/ImageView;

    const/4 v12, 0x7

    new-array v12, v12, [I

    fill-array-data v12, :array_0

    aget v12, v12, v2

    invoke-virtual {v9, v12}, Landroid/widget/ImageView;->setImageResource(I)V

    iget-object v9, v10, Lcom/jo0sef/flow/FilesScreen$H;->ic:Landroid/widget/ImageView;

    invoke-virtual {v9, v5}, Landroid/widget/ImageView;->setColorFilter(I)V

    .line 159
    iget-object v9, v10, Lcom/jo0sef/flow/FilesScreen$H;->th:Landroid/widget/ImageView;

    const/4 v12, 0x0

    invoke-virtual {v9, v12}, Landroid/widget/ImageView;->setImageDrawable(Landroid/graphics/drawable/Drawable;)V

    iget-object v9, v10, Lcom/jo0sef/flow/FilesScreen$H;->th:Landroid/widget/ImageView;

    invoke-virtual {v9, v12}, Landroid/widget/ImageView;->setTag(Ljava/lang/Object;)V

    if-lt v2, v6, :cond_1

    const/4 v9, 0x3

    if-gt v2, v9, :cond_1

    .line 160
    iget-object v9, v10, Lcom/jo0sef/flow/FilesScreen$H;->th:Landroid/widget/ImageView;

    invoke-static {v9, v1, v2}, Lcom/jo0sef/flow/Thumbs;->into(Landroid/widget/ImageView;Ljava/io/File;I)V

    .line 161
    :cond_1
    invoke-static {}, Lcom/jo0sef/flow/FilesScreen;->pins()Ljava/util/Set;

    move-result-object v9

    invoke-static/range {p1 .. p1}, Lcom/jo0sef/flow/FilesScreen;->rel(Ljava/io/File;)Ljava/lang/String;

    move-result-object v12

    invoke-interface {v9, v12}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v9

    .line 162
    iget-object v12, v10, Lcom/jo0sef/flow/FilesScreen$H;->name:Landroid/widget/TextView;

    invoke-virtual/range {p1 .. p1}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v13

    invoke-static {v13}, Lcom/jo0sef/flow/S;->cleanTitle(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v13

    invoke-virtual {v12, v13}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    const-string v12, "Folder"

    .line 163
    invoke-static {v12}, Lcom/jo0sef/flow/S;->t(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v13

    const-string v12, "Image"

    invoke-static {v12}, Lcom/jo0sef/flow/S;->t(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v14

    const-string v12, "Video"

    invoke-static {v12}, Lcom/jo0sef/flow/S;->t(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v15

    const-string v12, "Audio"

    invoke-static {v12}, Lcom/jo0sef/flow/S;->t(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v16

    const-string v12, "Document"

    invoke-static {v12}, Lcom/jo0sef/flow/S;->t(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v17

    const-string v12, "Archive"

    const-string v7, "\u0623\u0631\u0634\u064a\u0641"

    invoke-static {v12, v7}, Lcom/jo0sef/flow/S;->l(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v18

    const-string v7, "File"

    invoke-static {v7}, Lcom/jo0sef/flow/S;->t(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v19

    filled-new-array/range {v13 .. v19}, [Ljava/lang/String;

    move-result-object v7

    .line 164
    iget-object v12, v10, Lcom/jo0sef/flow/FilesScreen$H;->badge:Landroid/widget/TextView;

    aget-object v7, v7, v2

    invoke-virtual {v12, v7}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    iget-object v7, v10, Lcom/jo0sef/flow/FilesScreen$H;->badge:Landroid/widget/TextView;

    const v12, 0x3f666666    # 0.9f

    invoke-static {v5, v12}, Lcom/jo0sef/flow/S;->alpha(IF)I

    move-result v5

    const/high16 v12, 0x41000000    # 8.0f

    invoke-static {v7, v5, v12}, Lcom/jo0sef/flow/Ui;->pill(Landroid/view/View;IF)V

    const-string v5, "\u0645\u062b\u0628\u0651\u062a"

    const-string v7, "Pinned"

    const-string v12, "  \u00b7  "

    if-nez v2, :cond_7

    .line 165
    invoke-virtual/range {p1 .. p1}, Ljava/io/File;->list()[Ljava/lang/String;

    move-result-object v2

    if-eqz v2, :cond_3

    array-length v13, v2

    const/4 v14, 0x0

    const/4 v15, 0x0

    :goto_1
    if-ge v14, v13, :cond_4

    aget-object v11, v2, v14

    const-string v3, "."

    invoke-virtual {v11, v3}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v3

    if-nez v3, :cond_2

    add-int/lit8 v15, v15, 0x1

    :cond_2
    add-int/lit8 v14, v14, 0x1

    const/high16 v3, 0x41400000    # 12.0f

    const/4 v11, -0x1

    goto :goto_1

    :cond_3
    const/4 v15, 0x0

    :cond_4
    iget-object v2, v10, Lcom/jo0sef/flow/FilesScreen$H;->meta:Landroid/widget/TextView;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3, v15}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v11, " "

    invoke-virtual {v3, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    if-ne v15, v6, :cond_5

    const-string v6, "item"

    goto :goto_2

    :cond_5
    const-string v6, "items"

    :goto_2
    const-string v11, "\u0639\u0646\u0635\u0631"

    invoke-static {v6, v11}, Lcom/jo0sef/flow/S;->l(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v3, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    if-eqz v9, :cond_6

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4, v12}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-static {v7, v5}, Lcom/jo0sef/flow/S;->l(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    :cond_6
    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    goto :goto_4

    .line 166
    :cond_7
    iget-object v2, v10, Lcom/jo0sef/flow/FilesScreen$H;->meta:Landroid/widget/TextView;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual/range {p1 .. p1}, Ljava/io/File;->length()J

    move-result-wide v13

    invoke-static {v13, v14}, Lcom/jo0sef/flow/S;->size(J)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v3, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {}, Lcom/jo0sef/flow/S;->isAr()Z

    move-result v6

    if-eqz v6, :cond_8

    new-instance v6, Ljava/util/Locale;

    const-string v11, "ar"

    const-string v13, "EG"

    invoke-direct {v6, v11, v13}, Ljava/util/Locale;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_3

    :cond_8
    sget-object v6, Ljava/util/Locale;->US:Ljava/util/Locale;

    :goto_3
    const/4 v11, 0x2

    invoke-static {v11, v6}, Ljava/text/DateFormat;->getDateInstance(ILjava/util/Locale;)Ljava/text/DateFormat;

    move-result-object v6

    new-instance v11, Ljava/util/Date;

    invoke-virtual/range {p1 .. p1}, Ljava/io/File;->lastModified()J

    move-result-wide v13

    invoke-direct {v11, v13, v14}, Ljava/util/Date;-><init>(J)V

    invoke-virtual {v6, v11}, Ljava/text/DateFormat;->format(Ljava/util/Date;)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v3, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    if-eqz v9, :cond_9

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4, v12}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-static {v7, v5}, Lcom/jo0sef/flow/S;->l(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    :cond_9
    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 167
    :goto_4
    iget-object v2, v0, Lcom/jo0sef/flow/FilesScreen;->sel:Ljava/util/Set;

    invoke-virtual/range {p1 .. p1}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v3

    invoke-interface {v2, v3}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v2

    .line 168
    iget-object v3, v10, Lcom/jo0sef/flow/FilesScreen$H;->more:Landroid/widget/ImageView;

    iget-boolean v4, v0, Lcom/jo0sef/flow/FilesScreen;->selecting:Z

    const/16 v5, 0x8

    if-eqz v4, :cond_a

    move v4, v5

    goto :goto_5

    :cond_a
    const/4 v4, 0x0

    :goto_5
    invoke-virtual {v3, v4}, Landroid/widget/ImageView;->setVisibility(I)V

    iget-object v3, v10, Lcom/jo0sef/flow/FilesScreen$H;->check:Landroid/widget/ImageView;

    iget-boolean v4, v0, Lcom/jo0sef/flow/FilesScreen;->selecting:Z

    if-eqz v4, :cond_b

    const/4 v5, 0x0

    :cond_b
    invoke-virtual {v3, v5}, Landroid/widget/ImageView;->setVisibility(I)V

    .line 169
    iget-object v3, v10, Lcom/jo0sef/flow/FilesScreen$H;->check:Landroid/widget/ImageView;

    if-eqz v2, :cond_c

    invoke-static {}, Lcom/jo0sef/flow/S;->accent()I

    move-result v4

    goto :goto_6

    :cond_c
    invoke-static {}, Lcom/jo0sef/flow/S;->text()I

    move-result v4

    const v5, 0x3e19999a    # 0.15f

    invoke-static {v4, v5}, Lcom/jo0sef/flow/S;->alpha(IF)I

    move-result v4

    :goto_6
    const/high16 v5, 0x41400000    # 12.0f

    invoke-static {v3, v4, v5}, Lcom/jo0sef/flow/Ui;->pill(Landroid/view/View;IF)V

    iget-object v3, v10, Lcom/jo0sef/flow/FilesScreen$H;->check:Landroid/widget/ImageView;

    if-eqz v2, :cond_d

    const/4 v5, -0x1

    goto :goto_7

    :cond_d
    const/4 v5, 0x0

    :goto_7
    invoke-virtual {v3, v5}, Landroid/widget/ImageView;->setColorFilter(I)V

    iget-object v2, v10, Lcom/jo0sef/flow/FilesScreen$H;->check:Landroid/widget/ImageView;

    const/high16 v3, 0x40400000    # 3.0f

    invoke-static {v3}, Lcom/jo0sef/flow/Ui;->dp(F)I

    move-result v4

    invoke-static {v3}, Lcom/jo0sef/flow/Ui;->dp(F)I

    move-result v5

    invoke-static {v3}, Lcom/jo0sef/flow/Ui;->dp(F)I

    move-result v6

    invoke-static {v3}, Lcom/jo0sef/flow/Ui;->dp(F)I

    move-result v3

    invoke-virtual {v2, v4, v5, v6, v3}, Landroid/widget/ImageView;->setPaddingRelative(IIII)V

    .line 170
    iget-object v2, v10, Lcom/jo0sef/flow/FilesScreen$H;->more:Landroid/widget/ImageView;

    new-instance v3, Lcom/jo0sef/flow/FilesScreen$$ExternalSyntheticLambda27;

    invoke-direct {v3, v0, v1}, Lcom/jo0sef/flow/FilesScreen$$ExternalSyntheticLambda27;-><init>(Lcom/jo0sef/flow/FilesScreen;Ljava/io/File;)V

    invoke-virtual {v2, v3}, Landroid/widget/ImageView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    iget-object v2, v10, Lcom/jo0sef/flow/FilesScreen$H;->root:Landroid/widget/LinearLayout;

    new-instance v3, Lcom/jo0sef/flow/FilesScreen$$ExternalSyntheticLambda28;

    invoke-direct {v3, v0, v1}, Lcom/jo0sef/flow/FilesScreen$$ExternalSyntheticLambda28;-><init>(Lcom/jo0sef/flow/FilesScreen;Ljava/io/File;)V

    invoke-virtual {v2, v3}, Landroid/widget/LinearLayout;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    iget-object v2, v10, Lcom/jo0sef/flow/FilesScreen$H;->root:Landroid/widget/LinearLayout;

    new-instance v3, Lcom/jo0sef/flow/FilesScreen$$ExternalSyntheticLambda29;

    invoke-direct {v3, v0, v1}, Lcom/jo0sef/flow/FilesScreen$$ExternalSyntheticLambda29;-><init>(Lcom/jo0sef/flow/FilesScreen;Ljava/io/File;)V

    invoke-virtual {v2, v3}, Landroid/widget/LinearLayout;->setOnLongClickListener(Landroid/view/View$OnLongClickListener;)V

    return-object v8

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

.method sortMenu()V
    .locals 11

    .line 249
    iget-object v0, p0, Lcom/jo0sef/flow/FilesScreen;->dir:Ljava/io/File;

    invoke-static {v0}, Lcom/jo0sef/flow/FilesScreen;->sortFor(Ljava/io/File;)I

    move-result v0

    const-string v1, "A to Z"

    .line 250
    invoke-static {v1}, Lcom/jo0sef/flow/S;->t(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    const-string v1, "Z to A"

    invoke-static {v1}, Lcom/jo0sef/flow/S;->t(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    const-string v1, "Newest first"

    invoke-static {v1}, Lcom/jo0sef/flow/S;->t(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    const-string v1, "Oldest first (newest at the end)"

    invoke-static {v1}, Lcom/jo0sef/flow/S;->t(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    const-string v1, "Largest first"

    invoke-static {v1}, Lcom/jo0sef/flow/S;->t(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    const-string v1, "Smallest first"

    invoke-static {v1}, Lcom/jo0sef/flow/S;->t(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    const-string v1, "Fetch missing covers"

    invoke-static {v1}, Lcom/jo0sef/flow/S;->t(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v8

    filled-new-array/range {v2 .. v8}, [Ljava/lang/String;

    move-result-object v1

    const/4 v2, 0x6

    new-array v3, v2, [I

    .line 251
    fill-array-data v3, :array_0

    const/4 v4, 0x7

    new-array v5, v4, [Ljava/lang/String;

    const/4 v6, 0x0

    :goto_0
    if-ge v6, v4, :cond_5

    .line 253
    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    const-string v8, ""

    if-ge v6, v2, :cond_0

    aget v9, v3, v6

    if-ne v9, v0, :cond_0

    const-string v9, "\u2713  "

    goto :goto_1

    :cond_0
    if-ge v6, v2, :cond_1

    const-string v9, "     "

    goto :goto_1

    :cond_1
    move-object v9, v8

    :goto_1
    invoke-virtual {v7, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/4 v9, 0x2

    const-string v10, ": "

    if-ge v6, v9, :cond_2

    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    const-string v9, "Name"

    :goto_2
    invoke-static {v9}, Lcom/jo0sef/flow/S;->t(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    goto :goto_3

    :cond_2
    const/4 v9, 0x4

    if-ge v6, v9, :cond_3

    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    const-string v9, "Date added"

    goto :goto_2

    :cond_3
    if-ge v6, v2, :cond_4

    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    const-string v9, "Size"

    goto :goto_2

    :cond_4
    :goto_3
    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    aget-object v8, v1, v6

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    aput-object v7, v5, v6

    add-int/lit8 v6, v6, 0x1

    goto :goto_0

    .line 254
    :cond_5
    iget-object v0, p0, Lcom/jo0sef/flow/FilesScreen;->a:Lcom/jo0sef/flow/MainActivity;

    const-string v1, "Sort by"

    invoke-static {v1}, Lcom/jo0sef/flow/S;->t(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    new-instance v2, Lcom/jo0sef/flow/FilesScreen$$ExternalSyntheticLambda2;

    invoke-direct {v2, p0, v3}, Lcom/jo0sef/flow/FilesScreen$$ExternalSyntheticLambda2;-><init>(Lcom/jo0sef/flow/FilesScreen;[I)V

    invoke-static {v0, v1, v5, v2}, Lcom/jo0sef/flow/Ui;->choose(Landroid/content/Context;Ljava/lang/String;[Ljava/lang/String;Lcom/jo0sef/flow/Ui$Pick;)V

    return-void

    nop

    :array_0
    .array-data 4
        0x0
        0x4
        0x1
        0x3
        0x2
        0x5
    .end array-data
.end method

.method tap(Ljava/io/File;)V
    .locals 1

    .line 174
    iget-boolean v0, p0, Lcom/jo0sef/flow/FilesScreen;->selecting:Z

    if-eqz v0, :cond_1

    invoke-virtual {p1}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object p1

    iget-object v0, p0, Lcom/jo0sef/flow/FilesScreen;->sel:Ljava/util/Set;

    invoke-interface {v0, p1}, Ljava/util/Set;->remove(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_0

    iget-object v0, p0, Lcom/jo0sef/flow/FilesScreen;->sel:Ljava/util/Set;

    invoke-interface {v0, p1}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    :cond_0
    invoke-virtual {p0}, Lcom/jo0sef/flow/FilesScreen;->updateBar()V

    iget-object p1, p0, Lcom/jo0sef/flow/FilesScreen;->ad:Lcom/jo0sef/flow/Adp;

    invoke-virtual {p1}, Lcom/jo0sef/flow/Adp;->notifyDataSetChanged()V

    return-void

    .line 175
    :cond_1
    invoke-virtual {p1}, Ljava/io/File;->isDirectory()Z

    move-result v0

    if-eqz v0, :cond_2

    invoke-virtual {p0, p1}, Lcom/jo0sef/flow/FilesScreen;->open(Ljava/io/File;)V

    goto :goto_0

    :cond_2
    iget-object v0, p0, Lcom/jo0sef/flow/FilesScreen;->a:Lcom/jo0sef/flow/MainActivity;

    invoke-static {v0, p1}, Lcom/jo0sef/flow/Actions;->open(Landroid/content/Context;Ljava/io/File;)V

    :goto_0
    return-void
.end method

.method tinted(I)Landroid/graphics/drawable/Drawable;
    .locals 3

    .line 68
    iget-object v0, p0, Lcom/jo0sef/flow/FilesScreen;->a:Lcom/jo0sef/flow/MainActivity;

    invoke-virtual {v0, p1}, Lcom/jo0sef/flow/MainActivity;->getDrawable(I)Landroid/graphics/drawable/Drawable;

    move-result-object p1

    invoke-virtual {p1}, Landroid/graphics/drawable/Drawable;->mutate()Landroid/graphics/drawable/Drawable;

    move-result-object p1

    invoke-static {}, Lcom/jo0sef/flow/S;->sub()I

    move-result v0

    invoke-virtual {p1, v0}, Landroid/graphics/drawable/Drawable;->setTint(I)V

    const/high16 v0, 0x41a00000    # 20.0f

    invoke-static {v0}, Lcom/jo0sef/flow/Ui;->dp(F)I

    move-result v1

    invoke-static {v0}, Lcom/jo0sef/flow/Ui;->dp(F)I

    move-result v0

    const/4 v2, 0x0

    invoke-virtual {p1, v2, v2, v1, v0}, Landroid/graphics/drawable/Drawable;->setBounds(IIII)V

    return-object p1
.end method

.method toggleSelect()V
    .locals 1

    .line 91
    iget-boolean v0, p0, Lcom/jo0sef/flow/FilesScreen;->selecting:Z

    xor-int/lit8 v0, v0, 0x1

    iput-boolean v0, p0, Lcom/jo0sef/flow/FilesScreen;->selecting:Z

    iget-object v0, p0, Lcom/jo0sef/flow/FilesScreen;->sel:Ljava/util/Set;

    invoke-interface {v0}, Ljava/util/Set;->clear()V

    invoke-virtual {p0}, Lcom/jo0sef/flow/FilesScreen;->updateBar()V

    iget-object v0, p0, Lcom/jo0sef/flow/FilesScreen;->ad:Lcom/jo0sef/flow/Adp;

    invoke-virtual {v0}, Lcom/jo0sef/flow/Adp;->notifyDataSetChanged()V

    return-void
.end method

.method updateBar()V
    .locals 4

    .line 85
    iget-object v0, p0, Lcom/jo0sef/flow/FilesScreen;->dir:Ljava/io/File;

    invoke-static {}, Lcom/jo0sef/flow/S;->docs()Ljava/io/File;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/io/File;->equals(Ljava/lang/Object;)Z

    move-result v0

    iget-object v1, p0, Lcom/jo0sef/flow/FilesScreen;->title:Landroid/widget/TextView;

    iget-boolean v2, p0, Lcom/jo0sef/flow/FilesScreen;->selecting:Z

    if-eqz v2, :cond_1

    iget-object v2, p0, Lcom/jo0sef/flow/FilesScreen;->sel:Ljava/util/Set;

    invoke-interface {v2}, Ljava/util/Set;->isEmpty()Z

    move-result v2

    if-eqz v2, :cond_0

    const-string v2, "Select"

    goto :goto_0

    :cond_0
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "Delete"

    invoke-static {v3}, Lcom/jo0sef/flow/S;->t(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v3, " ("

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v3, p0, Lcom/jo0sef/flow/FilesScreen;->sel:Ljava/util/Set;

    invoke-interface {v3}, Ljava/util/Set;->size()I

    move-result v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v3, ")"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    goto :goto_1

    :cond_1
    if-eqz v0, :cond_2

    const-string v2, "My Files"

    :goto_0
    invoke-static {v2}, Lcom/jo0sef/flow/S;->t(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    goto :goto_1

    :cond_2
    iget-object v2, p0, Lcom/jo0sef/flow/FilesScreen;->dir:Ljava/io/File;

    invoke-virtual {v2}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v2

    :goto_1
    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 86
    iget-object v1, p0, Lcom/jo0sef/flow/FilesScreen;->backBtn:Landroid/widget/ImageView;

    const/4 v2, 0x0

    const/16 v3, 0x8

    if-nez v0, :cond_4

    iget-boolean v0, p0, Lcom/jo0sef/flow/FilesScreen;->selecting:Z

    if-eqz v0, :cond_3

    goto :goto_2

    :cond_3
    move v0, v2

    goto :goto_3

    :cond_4
    :goto_2
    move v0, v3

    :goto_3
    invoke-virtual {v1, v0}, Landroid/widget/ImageView;->setVisibility(I)V

    .line 87
    iget-object v0, p0, Lcom/jo0sef/flow/FilesScreen;->selBtn:Landroid/widget/TextView;

    iget-boolean v1, p0, Lcom/jo0sef/flow/FilesScreen;->selecting:Z

    if-eqz v1, :cond_5

    const-string v1, "Done "

    invoke-static {v1}, Lcom/jo0sef/flow/S;->t(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    goto :goto_4

    :cond_5
    const-string v1, ""

    :goto_4
    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    iget-object v0, p0, Lcom/jo0sef/flow/FilesScreen;->selBtn:Landroid/widget/TextView;

    iget-boolean v1, p0, Lcom/jo0sef/flow/FilesScreen;->selecting:Z

    if-eqz v1, :cond_6

    move v1, v2

    goto :goto_5

    :cond_6
    move v1, v3

    :goto_5
    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setVisibility(I)V

    .line 88
    iget-object v0, p0, Lcom/jo0sef/flow/FilesScreen;->sortBtn:Landroid/widget/ImageView;

    iget-boolean v1, p0, Lcom/jo0sef/flow/FilesScreen;->selecting:Z

    if-eqz v1, :cond_7

    move v1, v3

    goto :goto_6

    :cond_7
    move v1, v2

    :goto_6
    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setVisibility(I)V

    iget-object v0, p0, Lcom/jo0sef/flow/FilesScreen;->trashBtn:Landroid/widget/ImageView;

    iget-boolean v1, p0, Lcom/jo0sef/flow/FilesScreen;->selecting:Z

    if-eqz v1, :cond_8

    move v2, v3

    :cond_8
    invoke-virtual {v0, v2}, Landroid/widget/ImageView;->setVisibility(I)V

    .line 89
    iget-object v0, p0, Lcom/jo0sef/flow/FilesScreen;->trashBtn:Landroid/widget/ImageView;

    invoke-static {}, Lcom/jo0sef/flow/Trash;->items()Ljava/util/List;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/List;->isEmpty()Z

    const v1, 0x7f020025

    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setImageResource(I)V

    invoke-static {p0}, Lcom/jo0sef/flow/SelectTools;->filesBar(Lcom/jo0sef/flow/FilesScreen;)V

    return-void
.end method

.method updateChips()V
    .locals 7

    .line 75
    iget-object v0, p0, Lcom/jo0sef/flow/FilesScreen;->chips:Landroid/widget/LinearLayout;

    invoke-virtual {v0}, Landroid/widget/LinearLayout;->removeAllViews()V

    const-string v0, "All"

    invoke-static {v0}, Lcom/jo0sef/flow/S;->t(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    const-string v0, "Folders"

    invoke-static {v0}, Lcom/jo0sef/flow/S;->t(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    const-string v0, "Images"

    invoke-static {v0}, Lcom/jo0sef/flow/S;->t(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    const-string v0, "Video"

    invoke-static {v0}, Lcom/jo0sef/flow/S;->t(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    const-string v0, "Audio"

    invoke-static {v0}, Lcom/jo0sef/flow/S;->t(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    const-string v0, "Documents"

    invoke-static {v0}, Lcom/jo0sef/flow/S;->t(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    filled-new-array/range {v1 .. v6}, [Ljava/lang/String;

    move-result-object v0

    const/4 v1, 0x0

    move v2, v1

    :goto_0
    const/4 v3, 0x6

    if-ge v2, v3, :cond_1

    .line 76
    iget-object v3, p0, Lcom/jo0sef/flow/FilesScreen;->a:Lcom/jo0sef/flow/MainActivity;

    aget-object v4, v0, v2

    iget v5, p0, Lcom/jo0sef/flow/FilesScreen;->filter:I

    if-ne v2, v5, :cond_0

    const/4 v5, 0x1

    goto :goto_1

    :cond_0
    move v5, v1

    :goto_1
    new-instance v6, Lcom/jo0sef/flow/FilesScreen$$ExternalSyntheticLambda5;

    invoke-direct {v6, p0, v2}, Lcom/jo0sef/flow/FilesScreen$$ExternalSyntheticLambda5;-><init>(Lcom/jo0sef/flow/FilesScreen;I)V

    invoke-static {v3, v4, v5, v6}, Lcom/jo0sef/flow/Ui;->chip(Landroid/content/Context;Ljava/lang/String;ZLandroid/view/View$OnClickListener;)Landroid/widget/TextView;

    move-result-object v3

    const/4 v4, -0x2

    invoke-static {v4, v4}, Lcom/jo0sef/flow/Ui;->lp(II)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v4

    const/high16 v5, 0x41000000    # 8.0f

    invoke-static {v5}, Lcom/jo0sef/flow/Ui;->dp(F)I

    move-result v5

    invoke-virtual {v4, v5}, Landroid/widget/LinearLayout$LayoutParams;->setMarginEnd(I)V

    iget-object v5, p0, Lcom/jo0sef/flow/FilesScreen;->chips:Landroid/widget/LinearLayout;

    invoke-virtual {v5, v3, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_1
    return-void
.end method
