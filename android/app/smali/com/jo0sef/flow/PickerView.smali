.class Lcom/jo0sef/flow/PickerView;
.super Landroid/widget/FrameLayout;
.source "Screens.java"


# instance fields
.field final a:Lcom/jo0sef/flow/MainActivity;

.field final cards:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Landroid/widget/LinearLayout;",
            ">;"
        }
    .end annotation
.end field

.field final fmts:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lorg/json/JSONObject;",
            ">;"
        }
    .end annotation
.end field

.field final info:Lorg/json/JSONObject;

.field sel:I


# direct methods
.method constructor <init>(Lcom/jo0sef/flow/MainActivity;Lorg/json/JSONObject;)V
    .locals 19

    move-object/from16 v0, p0

    move-object/from16 v7, p1

    move-object/from16 v1, p2

    .line 100
    invoke-direct/range {p0 .. p1}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;)V

    .line 98
    new-instance v2, Ljava/util/ArrayList;

    invoke-direct {v2}, Ljava/util/ArrayList;-><init>()V

    iput-object v2, v0, Lcom/jo0sef/flow/PickerView;->fmts:Ljava/util/List;

    const/4 v8, 0x0

    iput v8, v0, Lcom/jo0sef/flow/PickerView;->sel:I

    new-instance v2, Ljava/util/ArrayList;

    invoke-direct {v2}, Ljava/util/ArrayList;-><init>()V

    iput-object v2, v0, Lcom/jo0sef/flow/PickerView;->cards:Ljava/util/List;

    .line 100
    iput-object v7, v0, Lcom/jo0sef/flow/PickerView;->a:Lcom/jo0sef/flow/MainActivity;

    iput-object v1, v0, Lcom/jo0sef/flow/PickerView;->info:Lorg/json/JSONObject;

    invoke-static {}, Lcom/jo0sef/flow/S;->bg()I

    move-result v2

    invoke-virtual {v0, v2}, Lcom/jo0sef/flow/PickerView;->setBackgroundColor(I)V

    const/4 v2, 0x1

    invoke-virtual {v0, v2}, Lcom/jo0sef/flow/PickerView;->setClickable(Z)V

    .line 101
    new-instance v3, Ljava/util/ArrayList;

    invoke-direct {v3}, Ljava/util/ArrayList;-><init>()V

    new-instance v4, Ljava/util/ArrayList;

    invoke-direct {v4}, Ljava/util/ArrayList;-><init>()V

    const-string v5, "formats"

    invoke-virtual {v1, v5}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v5

    move v6, v8

    :goto_0
    const-string v9, "audio"

    const-string v10, "kind"

    if-eqz v5, :cond_2

    .line 102
    invoke-virtual {v5}, Lorg/json/JSONArray;->length()I

    move-result v11

    if-ge v6, v11, :cond_2

    invoke-virtual {v5, v6}, Lorg/json/JSONArray;->optJSONObject(I)Lorg/json/JSONObject;

    move-result-object v11

    if-nez v11, :cond_0

    goto :goto_1

    :cond_0
    invoke-virtual {v11, v10}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v10

    invoke-virtual {v9, v10}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v9

    if-eqz v9, :cond_1

    invoke-interface {v4, v11}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_1

    :cond_1
    invoke-interface {v3, v11}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :goto_1
    add-int/lit8 v6, v6, 0x1

    goto :goto_0

    .line 103
    :cond_2
    new-instance v5, Lcom/jo0sef/flow/PickerView$$ExternalSyntheticLambda1;

    invoke-direct {v5}, Lcom/jo0sef/flow/PickerView$$ExternalSyntheticLambda1;-><init>()V

    invoke-static {v3, v5}, Ljava/util/Collections;->sort(Ljava/util/List;Ljava/util/Comparator;)V

    .line 104
    iget-object v5, v0, Lcom/jo0sef/flow/PickerView;->fmts:Ljava/util/List;

    invoke-interface {v5, v3}, Ljava/util/List;->addAll(Ljava/util/Collection;)Z

    iget-object v3, v0, Lcom/jo0sef/flow/PickerView;->fmts:Ljava/util/List;

    invoke-interface {v3, v4}, Ljava/util/List;->addAll(Ljava/util/Collection;)Z

    .line 105
    new-instance v3, Landroid/widget/ScrollView;

    invoke-direct {v3, v7}, Landroid/widget/ScrollView;-><init>(Landroid/content/Context;)V

    new-instance v4, Landroid/widget/LinearLayout;

    invoke-direct {v4, v7}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    invoke-virtual {v4, v2}, Landroid/widget/LinearLayout;->setOrientation(I)V

    const/high16 v11, 0x41900000    # 18.0f

    invoke-static {v11}, Lcom/jo0sef/flow/Ui;->dp(F)I

    move-result v5

    iget v6, v7, Lcom/jo0sef/flow/MainActivity;->topInset:I

    const/high16 v12, 0x42600000    # 56.0f

    invoke-static {v12}, Lcom/jo0sef/flow/Ui;->dp(F)I

    move-result v12

    add-int/2addr v6, v12

    invoke-static {v11}, Lcom/jo0sef/flow/Ui;->dp(F)I

    move-result v12

    iget v13, v7, Lcom/jo0sef/flow/MainActivity;->bottomInset:I

    const/high16 v14, 0x42dc0000    # 110.0f

    invoke-static {v14}, Lcom/jo0sef/flow/Ui;->dp(F)I

    move-result v14

    add-int/2addr v13, v14

    invoke-virtual {v4, v5, v6, v12, v13}, Landroid/widget/LinearLayout;->setPaddingRelative(IIII)V

    invoke-virtual {v3, v4}, Landroid/widget/ScrollView;->addView(Landroid/view/View;)V

    .line 106
    new-instance v5, Landroid/widget/ImageView;

    invoke-direct {v5, v7}, Landroid/widget/ImageView;-><init>(Landroid/content/Context;)V

    sget-object v6, Landroid/widget/ImageView$ScaleType;->CENTER_CROP:Landroid/widget/ImageView$ScaleType;

    invoke-virtual {v5, v6}, Landroid/widget/ImageView;->setScaleType(Landroid/widget/ImageView$ScaleType;)V

    const v6, 0x40808080

    const/high16 v12, 0x41a00000    # 20.0f

    invoke-static {v6, v12}, Lcom/jo0sef/flow/Ui;->rect(IF)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v6

    invoke-virtual {v5, v6}, Landroid/widget/ImageView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    invoke-virtual {v5, v2}, Landroid/widget/ImageView;->setClipToOutline(Z)V

    .line 107
    new-instance v6, Lcom/jo0sef/flow/PickerView$1;

    invoke-direct {v6, v0}, Lcom/jo0sef/flow/PickerView$1;-><init>(Lcom/jo0sef/flow/PickerView;)V

    invoke-virtual {v5, v6}, Landroid/widget/ImageView;->setOutlineProvider(Landroid/view/ViewOutlineProvider;)V

    .line 108
    new-instance v6, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v12, 0x43480000    # 200.0f

    invoke-static {v12}, Lcom/jo0sef/flow/Ui;->dp(F)I

    move-result v12

    const/4 v13, -0x1

    invoke-direct {v6, v13, v12}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v4, v5, v6}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    const-string v6, "thumb"

    .line 109
    invoke-virtual {v1, v6}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    invoke-static {v6, v5}, Lcom/jo0sef/flow/PickerView;->loadImage(Ljava/lang/String;Landroid/widget/ImageView;)V

    const-string v5, "title"

    .line 110
    invoke-virtual {v1, v5}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    invoke-static {v7, v5, v11, v2}, Lcom/jo0sef/flow/Ui;->tv(Landroid/content/Context;Ljava/lang/String;FZ)Landroid/widget/TextView;

    move-result-object v5

    const/4 v6, 0x2

    invoke-virtual {v5, v6}, Landroid/widget/TextView;->setMaxLines(I)V

    sget-object v6, Landroid/text/TextUtils$TruncateAt;->END:Landroid/text/TextUtils$TruncateAt;

    invoke-virtual {v5, v6}, Landroid/widget/TextView;->setEllipsize(Landroid/text/TextUtils$TruncateAt;)V

    const/4 v12, -0x2

    invoke-static {v13, v12}, Lcom/jo0sef/flow/Ui;->lp(II)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v6

    const/4 v14, 0x0

    const/high16 v15, 0x41600000    # 14.0f

    invoke-static {v6, v14, v15, v14, v14}, Lcom/jo0sef/flow/Ui;->margins(Landroid/widget/LinearLayout$LayoutParams;FFFF)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v6

    invoke-virtual {v4, v5, v6}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    const-string v5, "uploader"

    .line 111
    invoke-virtual {v1, v5}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    const-string v6, "duration"

    move-object/from16 v16, v3

    const-wide/16 v2, 0x0

    invoke-virtual {v1, v6, v2, v3}, Lorg/json/JSONObject;->optDouble(Ljava/lang/String;D)D

    move-result-wide v2

    invoke-static {v2, v3}, Lcom/jo0sef/flow/S;->dur(D)Ljava/lang/String;

    move-result-object v2

    .line 112
    invoke-virtual {v5}, Ljava/lang/String;->isEmpty()Z

    move-result v3

    if-nez v3, :cond_4

    invoke-virtual {v2}, Ljava/lang/String;->isEmpty()Z

    move-result v3

    if-eqz v3, :cond_3

    goto :goto_2

    :cond_3
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v5, "  \u00b7  "

    goto :goto_3

    :cond_4
    :goto_2
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    :goto_3
    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    const/high16 v3, 0x41500000    # 13.0f

    invoke-static {}, Lcom/jo0sef/flow/S;->sub()I

    move-result v5

    invoke-static {v7, v2, v3, v8, v5}, Lcom/jo0sef/flow/Ui;->tv(Landroid/content/Context;Ljava/lang/String;FZI)Landroid/widget/TextView;

    move-result-object v2

    invoke-static {v13, v12}, Lcom/jo0sef/flow/Ui;->lp(II)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v3

    const/high16 v5, 0x40800000    # 4.0f

    invoke-static {v3, v14, v5, v14, v14}, Lcom/jo0sef/flow/Ui;->margins(Landroid/widget/LinearLayout$LayoutParams;FFFF)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v3

    invoke-virtual {v4, v2, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    const-string v2, "Choose quality"

    .line 113
    invoke-static {v2}, Lcom/jo0sef/flow/S;->t(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-static {}, Lcom/jo0sef/flow/S;->sub()I

    move-result v3

    const/4 v6, 0x1

    invoke-static {v7, v2, v15, v6, v3}, Lcom/jo0sef/flow/Ui;->tv(Landroid/content/Context;Ljava/lang/String;FZI)Landroid/widget/TextView;

    move-result-object v2

    invoke-static {v13, v12}, Lcom/jo0sef/flow/Ui;->lp(II)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v3

    const/high16 v6, 0x41800000    # 16.0f

    const/high16 v11, 0x41000000    # 8.0f

    invoke-static {v3, v14, v6, v14, v11}, Lcom/jo0sef/flow/Ui;->margins(Landroid/widget/LinearLayout$LayoutParams;FFFF)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v3

    invoke-virtual {v4, v2, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    move v2, v8

    .line 114
    :goto_4
    iget-object v3, v0, Lcom/jo0sef/flow/PickerView;->fmts:Ljava/util/List;

    invoke-interface {v3}, Ljava/util/List;->size()I

    move-result v3

    const/high16 v14, 0x41400000    # 12.0f

    if-ge v2, v3, :cond_c

    .line 115
    iget-object v3, v0, Lcom/jo0sef/flow/PickerView;->fmts:Ljava/util/List;

    invoke-interface {v3, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lorg/json/JSONObject;

    invoke-virtual {v3, v10}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v12

    invoke-virtual {v9, v12}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v12

    .line 116
    new-instance v11, Landroid/widget/LinearLayout;

    invoke-direct {v11, v7}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/16 v5, 0x10

    invoke-virtual {v11, v5}, Landroid/widget/LinearLayout;->setGravity(I)V

    invoke-static {v15}, Lcom/jo0sef/flow/Ui;->dp(F)I

    move-result v5

    invoke-static {v14}, Lcom/jo0sef/flow/Ui;->dp(F)I

    move-result v13

    invoke-static {v6}, Lcom/jo0sef/flow/Ui;->dp(F)I

    move-result v15

    invoke-static {v14}, Lcom/jo0sef/flow/Ui;->dp(F)I

    move-result v6

    invoke-virtual {v11, v5, v13, v15, v6}, Landroid/widget/LinearLayout;->setPaddingRelative(IIII)V

    if-eqz v12, :cond_5

    const v5, 0x7f020017

    goto :goto_5

    :cond_5
    const v5, 0x7f020016

    :goto_5
    if-eqz v12, :cond_6

    const/16 v6, -0x60f6

    goto :goto_6

    .line 117
    :cond_6
    invoke-static {}, Lcom/jo0sef/flow/S;->accent()I

    move-result v6

    :goto_6
    const/high16 v13, 0x41d00000    # 26.0f

    invoke-static {v7, v5, v13, v6}, Lcom/jo0sef/flow/Ui;->icon(Landroid/content/Context;IFI)Landroid/widget/ImageView;

    move-result-object v5

    invoke-virtual {v11, v5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 118
    new-instance v5, Landroid/widget/LinearLayout;

    invoke-direct {v5, v7}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/4 v6, 0x1

    invoke-virtual {v5, v6}, Landroid/widget/LinearLayout;->setOrientation(I)V

    invoke-static {v14}, Lcom/jo0sef/flow/Ui;->dp(F)I

    move-result v13

    invoke-virtual {v5, v13, v8, v8, v8}, Landroid/widget/LinearLayout;->setPaddingRelative(IIII)V

    const-string v13, "label"

    .line 119
    invoke-virtual {v3, v13}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v13

    const/high16 v15, 0x41980000    # 19.0f

    invoke-static {v7, v13, v15, v6}, Lcom/jo0sef/flow/Ui;->tv(Landroid/content/Context;Ljava/lang/String;FZ)Landroid/widget/TextView;

    move-result-object v13

    invoke-virtual {v5, v13}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    const-string v6, "detail"

    invoke-virtual {v3, v6}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    invoke-static {}, Lcom/jo0sef/flow/S;->sub()I

    move-result v13

    invoke-static {v7, v6, v14, v8, v13}, Lcom/jo0sef/flow/Ui;->tv(Landroid/content/Context;Ljava/lang/String;FZI)Landroid/widget/TextView;

    move-result-object v6

    invoke-virtual {v5, v6}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    const/high16 v6, 0x3f800000    # 1.0f

    .line 120
    invoke-static {v6}, Lcom/jo0sef/flow/Ui;->lpw(F)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v6

    invoke-virtual {v11, v5, v6}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 121
    new-instance v5, Landroid/widget/LinearLayout;

    invoke-direct {v5, v7}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/4 v6, 0x1

    invoke-virtual {v5, v6}, Landroid/widget/LinearLayout;->setOrientation(I)V

    const v6, 0x800005

    invoke-virtual {v5, v6}, Landroid/widget/LinearLayout;->setGravity(I)V

    const-string v6, "size"

    .line 122
    invoke-virtual {v3, v6}, Lorg/json/JSONObject;->optLong(Ljava/lang/String;)J

    move-result-wide v13

    const-wide/16 v17, 0x0

    cmp-long v6, v13, v17

    if-lez v6, :cond_7

    new-instance v6, Ljava/lang/StringBuilder;

    const-string v15, "~"

    invoke-direct {v6, v15}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-static {v13, v14}, Lcom/jo0sef/flow/S;->size(J)Ljava/lang/String;

    move-result-object v13

    invoke-virtual {v6, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    goto :goto_7

    :cond_7
    const-string v6, "Size unknown"

    const-string v13, "\u0627\u0644\u062d\u062c\u0645 \u0645\u062c\u0647\u0648\u0644"

    invoke-static {v6, v13}, Lcom/jo0sef/flow/S;->l(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    :goto_7
    invoke-static {v3, v6}, Lcom/jo0sef/flow/PlaylistFlow;->rowSize(Lorg/json/JSONObject;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    const/high16 v13, 0x41600000    # 14.0f

    const/4 v14, 0x1

    invoke-static {v7, v6, v13, v14}, Lcom/jo0sef/flow/Ui;->tv(Landroid/content/Context;Ljava/lang/String;FZ)Landroid/widget/TextView;

    move-result-object v6

    invoke-virtual {v5, v6}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    if-eqz v12, :cond_8

    const-string v3, "Audio only"

    const-string v6, "\u0635\u0648\u062a \u0628\u0633"

    .line 123
    :goto_8
    invoke-static {v3, v6}, Lcom/jo0sef/flow/S;->l(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    goto :goto_9

    :cond_8
    const-string v6, "video"

    invoke-virtual {v3, v10}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v12

    invoke-virtual {v6, v12}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_9

    const-string v3, "+ Audio"

    const-string v6, "+ \u0635\u0648\u062a"

    goto :goto_8

    :cond_9
    const-string v6, "height"

    invoke-virtual {v3, v6}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;)I

    move-result v3

    const/16 v6, 0x438

    if-lt v3, v6, :cond_a

    const-string v3, "HD"

    goto :goto_9

    :cond_a
    const-string v3, ""

    .line 124
    :goto_9
    invoke-virtual {v3}, Ljava/lang/String;->isEmpty()Z

    move-result v6

    if-nez v6, :cond_b

    const/high16 v6, 0x41200000    # 10.0f

    const/4 v12, -0x1

    const/4 v15, 0x1

    invoke-static {v7, v3, v6, v15, v12}, Lcom/jo0sef/flow/Ui;->tv(Landroid/content/Context;Ljava/lang/String;FZI)Landroid/widget/TextView;

    move-result-object v3

    const/high16 v6, 0x41000000    # 8.0f

    invoke-static {v6}, Lcom/jo0sef/flow/Ui;->dp(F)I

    move-result v12

    const/high16 v14, 0x40000000    # 2.0f

    invoke-static {v14}, Lcom/jo0sef/flow/Ui;->dp(F)I

    move-result v13

    invoke-static {v6}, Lcom/jo0sef/flow/Ui;->dp(F)I

    move-result v15

    invoke-static {v14}, Lcom/jo0sef/flow/Ui;->dp(F)I

    move-result v14

    invoke-virtual {v3, v12, v13, v15, v14}, Landroid/widget/TextView;->setPaddingRelative(IIII)V

    invoke-static {}, Lcom/jo0sef/flow/S;->accent()I

    move-result v12

    const v13, 0x3f666666    # 0.9f

    invoke-static {v12, v13}, Lcom/jo0sef/flow/S;->alpha(IF)I

    move-result v12

    invoke-static {v3, v12, v6}, Lcom/jo0sef/flow/Ui;->pill(Landroid/view/View;IF)V

    const/4 v6, -0x2

    invoke-static {v6, v6}, Lcom/jo0sef/flow/Ui;->lp(II)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v12

    const/high16 v13, 0x40800000    # 4.0f

    const/4 v15, 0x0

    invoke-static {v12, v15, v13, v15, v15}, Lcom/jo0sef/flow/Ui;->margins(Landroid/widget/LinearLayout$LayoutParams;FFFF)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v12

    invoke-virtual {v5, v3, v12}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    goto :goto_a

    :cond_b
    const/4 v6, -0x2

    const/high16 v13, 0x40800000    # 4.0f

    const/4 v15, 0x0

    .line 125
    :goto_a
    invoke-virtual {v11, v5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    new-instance v3, Lcom/jo0sef/flow/PickerView$$ExternalSyntheticLambda2;

    invoke-direct {v3, v0, v2}, Lcom/jo0sef/flow/PickerView$$ExternalSyntheticLambda2;-><init>(Lcom/jo0sef/flow/PickerView;I)V

    invoke-virtual {v11, v3}, Landroid/widget/LinearLayout;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 126
    iget-object v3, v0, Lcom/jo0sef/flow/PickerView;->cards:Ljava/util/List;

    invoke-interface {v3, v11}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    const/4 v3, -0x1

    invoke-static {v3, v6}, Lcom/jo0sef/flow/Ui;->lp(II)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v5

    const/high16 v6, 0x41200000    # 10.0f

    invoke-static {v5, v15, v15, v15, v6}, Lcom/jo0sef/flow/Ui;->margins(Landroid/widget/LinearLayout$LayoutParams;FFFF)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v3

    invoke-virtual {v4, v11, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    add-int/lit8 v2, v2, 0x1

    move v5, v13

    move v14, v15

    const/high16 v6, 0x41800000    # 16.0f

    const/high16 v11, 0x41000000    # 8.0f

    const/4 v12, -0x2

    const/4 v13, -0x1

    const/high16 v15, 0x41600000    # 14.0f

    goto/16 :goto_4

    :cond_c
    const/high16 v6, 0x41200000    # 10.0f

    const-string v2, "note"

    .line 128
    invoke-virtual {v1, v2}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/String;->isEmpty()Z

    move-result v2

    if-nez v2, :cond_d

    invoke-static {}, Lcom/jo0sef/flow/S;->sub()I

    move-result v2

    invoke-static {v7, v1, v14, v8, v2}, Lcom/jo0sef/flow/Ui;->tv(Landroid/content/Context;Ljava/lang/String;FZI)Landroid/widget/TextView;

    move-result-object v1

    invoke-virtual {v4, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 129
    :cond_d
    new-instance v1, Landroid/widget/FrameLayout$LayoutParams;

    const/4 v2, -0x1

    invoke-direct {v1, v2, v2}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    move-object/from16 v2, v16

    invoke-virtual {v0, v2, v1}, Lcom/jo0sef/flow/PickerView;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    const v2, 0x7f020007

    const/high16 v3, 0x42300000    # 44.0f

    const/high16 v4, 0x41b00000    # 22.0f

    .line 130
    invoke-static {}, Lcom/jo0sef/flow/S;->sub()I

    move-result v5

    new-instance v9, Lcom/jo0sef/flow/PickerView$$ExternalSyntheticLambda3;

    invoke-direct {v9, v0, v7}, Lcom/jo0sef/flow/PickerView$$ExternalSyntheticLambda3;-><init>(Lcom/jo0sef/flow/PickerView;Lcom/jo0sef/flow/MainActivity;)V

    move-object/from16 v1, p1

    move v10, v6

    move-object v6, v9

    invoke-static/range {v1 .. v6}, Lcom/jo0sef/flow/Ui;->iconBtn(Landroid/content/Context;IFFILandroid/view/View$OnClickListener;)Landroid/widget/ImageView;

    move-result-object v1

    new-instance v2, Landroid/widget/FrameLayout$LayoutParams;

    invoke-static {v3}, Lcom/jo0sef/flow/Ui;->dp(F)I

    move-result v4

    invoke-static {v3}, Lcom/jo0sef/flow/Ui;->dp(F)I

    move-result v3

    const v5, 0x800035

    invoke-direct {v2, v4, v3, v5}, Landroid/widget/FrameLayout$LayoutParams;-><init>(III)V

    iget v3, v7, Lcom/jo0sef/flow/MainActivity;->topInset:I

    const/high16 v4, 0x41000000    # 8.0f

    invoke-static {v4}, Lcom/jo0sef/flow/Ui;->dp(F)I

    move-result v4

    add-int/2addr v3, v4

    iput v3, v2, Landroid/widget/FrameLayout$LayoutParams;->topMargin:I

    invoke-static {v14}, Lcom/jo0sef/flow/Ui;->dp(F)I

    move-result v3

    iput v3, v2, Landroid/widget/FrameLayout$LayoutParams;->rightMargin:I

    invoke-virtual {v0, v1, v2}, Lcom/jo0sef/flow/PickerView;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 131
    new-instance v1, Landroid/widget/LinearLayout;

    invoke-direct {v1, v7}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    invoke-static {v14}, Lcom/jo0sef/flow/Ui;->dp(F)I

    move-result v2

    invoke-static {v10}, Lcom/jo0sef/flow/Ui;->dp(F)I

    move-result v3

    invoke-static {v14}, Lcom/jo0sef/flow/Ui;->dp(F)I

    move-result v4

    invoke-static {v10}, Lcom/jo0sef/flow/Ui;->dp(F)I

    move-result v5

    invoke-virtual {v1, v2, v3, v4, v5}, Landroid/widget/LinearLayout;->setPaddingRelative(IIII)V

    const/high16 v2, 0x41f00000    # 30.0f

    invoke-static {v1, v2}, Lcom/jo0sef/flow/Ui;->glass(Landroid/view/View;F)V

    const-string v2, "Download"

    .line 132
    invoke-static {v2}, Lcom/jo0sef/flow/S;->t(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    new-instance v3, Lcom/jo0sef/flow/PickerView$$ExternalSyntheticLambda4;

    invoke-direct {v3, v0}, Lcom/jo0sef/flow/PickerView$$ExternalSyntheticLambda4;-><init>(Lcom/jo0sef/flow/PickerView;)V

    invoke-static {v7, v2, v3}, Lcom/jo0sef/flow/Ui;->button(Landroid/content/Context;Ljava/lang/String;Landroid/view/View$OnClickListener;)Landroid/widget/TextView;

    move-result-object v2

    const/high16 v3, 0x42500000    # 52.0f

    invoke-static {v3}, Lcom/jo0sef/flow/Ui;->dp(F)I

    move-result v3

    const/4 v4, -0x1

    invoke-static {v4, v3}, Lcom/jo0sef/flow/Ui;->lp(II)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v3

    invoke-virtual {v1, v2, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 133
    new-instance v2, Landroid/widget/FrameLayout$LayoutParams;

    const/16 v3, 0x50

    const/4 v5, -0x2

    invoke-direct {v2, v4, v5, v3}, Landroid/widget/FrameLayout$LayoutParams;-><init>(III)V

    const/high16 v3, 0x41900000    # 18.0f

    invoke-static {v3}, Lcom/jo0sef/flow/Ui;->dp(F)I

    move-result v4

    invoke-static {v3}, Lcom/jo0sef/flow/Ui;->dp(F)I

    move-result v3

    iget v5, v7, Lcom/jo0sef/flow/MainActivity;->bottomInset:I

    invoke-static {v14}, Lcom/jo0sef/flow/Ui;->dp(F)I

    move-result v6

    add-int/2addr v5, v6

    invoke-virtual {v2, v4, v8, v3, v5}, Landroid/widget/FrameLayout$LayoutParams;->setMargins(IIII)V

    invoke-virtual {v0, v1, v2}, Lcom/jo0sef/flow/PickerView;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 134
    invoke-virtual/range {p0 .. p0}, Lcom/jo0sef/flow/PickerView;->refresh()V

    return-void
.end method

.method static synthetic lambda$loadImage$4(Landroid/widget/ImageView;Landroid/graphics/Bitmap;)V
    .locals 0

    .line 143
    invoke-virtual {p0, p1}, Landroid/widget/ImageView;->setImageBitmap(Landroid/graphics/Bitmap;)V

    return-void
.end method

.method static synthetic lambda$loadImage$5(Ljava/lang/String;Landroid/widget/ImageView;)V
    .locals 1

    const/4 v0, 0x0

    .line 143
    invoke-static {p0, v0}, Lcom/jo0sef/flow/Covers;->get(Ljava/lang/String;[I)[B

    move-result-object p0

    const/16 v0, 0x320

    invoke-static {p0, v0}, Lcom/jo0sef/flow/Covers;->decode([BI)Landroid/graphics/Bitmap;

    move-result-object p0

    if-eqz p0, :cond_0

    new-instance v0, Lcom/jo0sef/flow/PickerView$$ExternalSyntheticLambda0;

    invoke-direct {v0, p1, p0}, Lcom/jo0sef/flow/PickerView$$ExternalSyntheticLambda0;-><init>(Landroid/widget/ImageView;Landroid/graphics/Bitmap;)V

    invoke-virtual {p1, v0}, Landroid/widget/ImageView;->post(Ljava/lang/Runnable;)Z

    :cond_0
    return-void
.end method

.method static synthetic lambda$new$0(Lorg/json/JSONObject;Lorg/json/JSONObject;)I
    .locals 1

    const-string v0, "height"

    .line 103
    invoke-virtual {p1, v0}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;)I

    move-result p1

    invoke-virtual {p0, v0}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;)I

    move-result p0

    invoke-static {p1, p0}, Ljava/lang/Integer;->compare(II)I

    move-result p0

    return p0
.end method

.method static loadImage(Ljava/lang/String;Landroid/widget/ImageView;)V
    .locals 2

    if-eqz p0, :cond_1

    .line 142
    invoke-virtual {p0}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_0

    .line 143
    :cond_0
    sget-object v0, Lcom/jo0sef/flow/Mgr;->pool:Ljava/util/concurrent/ExecutorService;

    new-instance v1, Lcom/jo0sef/flow/PickerView$$ExternalSyntheticLambda5;

    invoke-direct {v1, p0, p1}, Lcom/jo0sef/flow/PickerView$$ExternalSyntheticLambda5;-><init>(Ljava/lang/String;Landroid/widget/ImageView;)V

    invoke-interface {v0, v1}, Ljava/util/concurrent/ExecutorService;->execute(Ljava/lang/Runnable;)V

    :cond_1
    :goto_0
    return-void
.end method


# virtual methods
.method go()V
    .locals 4

    .line 138
    iget-object v0, p0, Lcom/jo0sef/flow/PickerView;->fmts:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_0

    return-void

    :cond_0
    iget-object v0, p0, Lcom/jo0sef/flow/PickerView;->fmts:Ljava/util/List;

    iget v1, p0, Lcom/jo0sef/flow/PickerView;->sel:I

    invoke-interface {v0, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lorg/json/JSONObject;

    iget-object v1, p0, Lcom/jo0sef/flow/PickerView;->a:Lcom/jo0sef/flow/MainActivity;

    iget-object v2, p0, Lcom/jo0sef/flow/PickerView;->info:Lorg/json/JSONObject;

    invoke-static {v1, v0, v2, p0}, Lcom/jo0sef/flow/PlaylistFlow;->goPlaylist(Lcom/jo0sef/flow/MainActivity;Lorg/json/JSONObject;Lorg/json/JSONObject;Landroid/view/View;)Z

    move-result v1

    if-eqz v1, :cond_notpl

    return-void

    :cond_notpl
    .line 139
    iget-object v1, p0, Lcom/jo0sef/flow/PickerView;->info:Lorg/json/JSONObject;

    const-string v2, "title"

    invoke-virtual {v1, v2}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    iget-object v2, p0, Lcom/jo0sef/flow/PickerView;->info:Lorg/json/JSONObject;

    const-string v3, "thumb"

    invoke-virtual {v2, v3}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-static {v0, v1, v2}, Lcom/jo0sef/flow/Mgr;->addFormat(Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/String;)Lcom/jo0sef/flow/Job;

    iget-object v0, p0, Lcom/jo0sef/flow/PickerView;->a:Lcom/jo0sef/flow/MainActivity;

    invoke-virtual {v0, p0}, Lcom/jo0sef/flow/MainActivity;->closeOverlay(Landroid/view/View;)V

    iget-object v0, p0, Lcom/jo0sef/flow/PickerView;->a:Lcom/jo0sef/flow/MainActivity;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Lcom/jo0sef/flow/MainActivity;->selectTab(I)V

    return-void
.end method

.method synthetic lambda$new$1$com-jo0sef-flow-PickerView(ILandroid/view/View;)V
    .locals 0

    .line 125
    iput p1, p0, Lcom/jo0sef/flow/PickerView;->sel:I

    invoke-virtual {p0}, Lcom/jo0sef/flow/PickerView;->refresh()V

    return-void
.end method

.method synthetic lambda$new$2$com-jo0sef-flow-PickerView(Lcom/jo0sef/flow/MainActivity;Landroid/view/View;)V
    .locals 0

    .line 130
    invoke-virtual {p1, p0}, Lcom/jo0sef/flow/MainActivity;->closeOverlay(Landroid/view/View;)V

    return-void
.end method

.method synthetic lambda$new$3$com-jo0sef-flow-PickerView(Landroid/view/View;)V
    .locals 0

    .line 132
    invoke-virtual {p0}, Lcom/jo0sef/flow/PickerView;->go()V

    return-void
.end method

.method refresh()V
    .locals 5

    const/4 v0, 0x0

    .line 136
    :goto_0
    iget-object v1, p0, Lcom/jo0sef/flow/PickerView;->cards:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v1

    if-ge v0, v1, :cond_2

    iget-object v1, p0, Lcom/jo0sef/flow/PickerView;->cards:Ljava/util/List;

    invoke-interface {v1, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/widget/LinearLayout;

    invoke-static {}, Lcom/jo0sef/flow/S;->glassFill()I

    move-result v2

    const/high16 v3, 0x41a00000    # 20.0f

    invoke-static {v2, v3}, Lcom/jo0sef/flow/Ui;->rect(IF)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v2

    iget v3, p0, Lcom/jo0sef/flow/PickerView;->sel:I

    if-ne v0, v3, :cond_0

    const/high16 v3, 0x40000000    # 2.0f

    goto :goto_1

    :cond_0
    const/high16 v3, 0x3f800000    # 1.0f

    :goto_1
    invoke-static {v3}, Lcom/jo0sef/flow/Ui;->dp(F)I

    move-result v3

    iget v4, p0, Lcom/jo0sef/flow/PickerView;->sel:I

    if-ne v0, v4, :cond_1

    invoke-static {}, Lcom/jo0sef/flow/S;->accent()I

    move-result v4

    goto :goto_2

    :cond_1
    invoke-static {}, Lcom/jo0sef/flow/S;->glassStroke()I

    move-result v4

    :goto_2
    invoke-virtual {v2, v3, v4}, Landroid/graphics/drawable/GradientDrawable;->setStroke(II)V

    invoke-virtual {v1, v2}, Landroid/widget/LinearLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    :cond_2
    return-void
.end method
