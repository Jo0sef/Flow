.class Lcom/jo0sef/flow/DownloadsScreen$1;
.super Landroid/view/ViewOutlineProvider;
.source "Screens.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/jo0sef/flow/DownloadsScreen;->row(Lcom/jo0sef/flow/Job;ILandroid/view/View;Landroid/view/ViewGroup;)Landroid/view/View;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/jo0sef/flow/DownloadsScreen;


# direct methods
.method constructor <init>(Lcom/jo0sef/flow/DownloadsScreen;)V
    .locals 0

    .line 184
    iput-object p1, p0, Lcom/jo0sef/flow/DownloadsScreen$1;->this$0:Lcom/jo0sef/flow/DownloadsScreen;

    invoke-direct {p0}, Landroid/view/ViewOutlineProvider;-><init>()V

    return-void
.end method


# virtual methods
.method public getOutline(Landroid/view/View;Landroid/graphics/Outline;)V
    .locals 6

    const/4 v1, 0x0

    const/4 v2, 0x0

    .line 184
    invoke-virtual {p1}, Landroid/view/View;->getWidth()I

    move-result v3

    invoke-virtual {p1}, Landroid/view/View;->getHeight()I

    move-result v4

    const/high16 p1, 0x41600000    # 14.0f

    invoke-static {p1}, Lcom/jo0sef/flow/Ui;->dp(F)I

    move-result p1

    int-to-float v5, p1

    move-object v0, p2

    invoke-virtual/range {v0 .. v5}, Landroid/graphics/Outline;->setRoundRect(IIIIF)V

    return-void
.end method
