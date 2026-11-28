.class Lcom/jo0sef/flow/MainActivity$2;
.super Landroid/view/ScaleGestureDetector$SimpleOnScaleGestureListener;
.source "MainActivity.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/jo0sef/flow/MainActivity;->showImage(Ljava/io/File;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field s:F

.field final synthetic this$0:Lcom/jo0sef/flow/MainActivity;

.field final synthetic val$iv:Landroid/widget/ImageView;


# direct methods
.method constructor <init>(Lcom/jo0sef/flow/MainActivity;Landroid/widget/ImageView;)V
    .locals 0

    .line 111
    iput-object p1, p0, Lcom/jo0sef/flow/MainActivity$2;->this$0:Lcom/jo0sef/flow/MainActivity;

    iput-object p2, p0, Lcom/jo0sef/flow/MainActivity$2;->val$iv:Landroid/widget/ImageView;

    invoke-direct {p0}, Landroid/view/ScaleGestureDetector$SimpleOnScaleGestureListener;-><init>()V

    const/high16 p1, 0x3f800000    # 1.0f

    iput p1, p0, Lcom/jo0sef/flow/MainActivity$2;->s:F

    return-void
.end method


# virtual methods
.method public onScale(Landroid/view/ScaleGestureDetector;)Z
    .locals 1

    .line 111
    iget v0, p0, Lcom/jo0sef/flow/MainActivity$2;->s:F

    invoke-virtual {p1}, Landroid/view/ScaleGestureDetector;->getScaleFactor()F

    move-result p1

    mul-float/2addr v0, p1

    const/high16 p1, 0x40a00000    # 5.0f

    invoke-static {p1, v0}, Ljava/lang/Math;->min(FF)F

    move-result p1

    const/high16 v0, 0x3f800000    # 1.0f

    invoke-static {v0, p1}, Ljava/lang/Math;->max(FF)F

    move-result p1

    iput p1, p0, Lcom/jo0sef/flow/MainActivity$2;->s:F

    iget-object v0, p0, Lcom/jo0sef/flow/MainActivity$2;->val$iv:Landroid/widget/ImageView;

    invoke-virtual {v0, p1}, Landroid/widget/ImageView;->setScaleX(F)V

    iget-object p1, p0, Lcom/jo0sef/flow/MainActivity$2;->val$iv:Landroid/widget/ImageView;

    iget v0, p0, Lcom/jo0sef/flow/MainActivity$2;->s:F

    invoke-virtual {p1, v0}, Landroid/widget/ImageView;->setScaleY(F)V

    const/4 p1, 0x1

    return p1
.end method
