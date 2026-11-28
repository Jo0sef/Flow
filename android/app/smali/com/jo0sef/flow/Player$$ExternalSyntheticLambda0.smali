.class public final synthetic Lcom/jo0sef/flow/Player$$ExternalSyntheticLambda0;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:I

.field public final synthetic f$1:Landroid/graphics/Bitmap;


# direct methods
.method public synthetic constructor <init>(ILandroid/graphics/Bitmap;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput p1, p0, Lcom/jo0sef/flow/Player$$ExternalSyntheticLambda0;->f$0:I

    iput-object p2, p0, Lcom/jo0sef/flow/Player$$ExternalSyntheticLambda0;->f$1:Landroid/graphics/Bitmap;

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 2

    iget v0, p0, Lcom/jo0sef/flow/Player$$ExternalSyntheticLambda0;->f$0:I

    iget-object v1, p0, Lcom/jo0sef/flow/Player$$ExternalSyntheticLambda0;->f$1:Landroid/graphics/Bitmap;

    invoke-static {v0, v1}, Lcom/jo0sef/flow/Player;->lambda$start$5(ILandroid/graphics/Bitmap;)V

    return-void
.end method
