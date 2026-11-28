.class Lcom/jo0sef/flow/SettingsScreen$1;
.super Landroid/view/ViewOutlineProvider;
.source "SettingsScreen.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/jo0sef/flow/SettingsScreen;->brand(Landroid/widget/LinearLayout;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/jo0sef/flow/SettingsScreen;


# direct methods
.method constructor <init>(Lcom/jo0sef/flow/SettingsScreen;)V
    .locals 0

    .line 133
    iput-object p1, p0, Lcom/jo0sef/flow/SettingsScreen$1;->this$0:Lcom/jo0sef/flow/SettingsScreen;

    invoke-direct {p0}, Landroid/view/ViewOutlineProvider;-><init>()V

    return-void
.end method


# virtual methods
.method public getOutline(Landroid/view/View;Landroid/graphics/Outline;)V
    .locals 6

    const/4 v1, 0x0

    const/4 v2, 0x0

    .line 133
    invoke-virtual {p1}, Landroid/view/View;->getWidth()I

    move-result v3

    invoke-virtual {p1}, Landroid/view/View;->getHeight()I

    move-result v4

    const/high16 p1, 0x41900000    # 18.0f

    invoke-static {p1}, Lcom/jo0sef/flow/Ui;->dp(F)I

    move-result p1

    int-to-float v5, p1

    move-object v0, p2

    invoke-virtual/range {v0 .. v5}, Landroid/graphics/Outline;->setRoundRect(IIIIF)V

    return-void
.end method
