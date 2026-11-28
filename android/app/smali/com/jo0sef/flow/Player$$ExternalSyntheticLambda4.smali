.class public final synthetic Lcom/jo0sef/flow/Player$$ExternalSyntheticLambda4;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Landroid/media/MediaPlayer$OnErrorListener;


# instance fields
.field public final synthetic f$0:I


# direct methods
.method public synthetic constructor <init>(I)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput p1, p0, Lcom/jo0sef/flow/Player$$ExternalSyntheticLambda4;->f$0:I

    return-void
.end method


# virtual methods
.method public final onError(Landroid/media/MediaPlayer;II)Z
    .locals 1

    iget v0, p0, Lcom/jo0sef/flow/Player$$ExternalSyntheticLambda4;->f$0:I

    invoke-static {v0, p1, p2, p3}, Lcom/jo0sef/flow/Player;->lambda$start$4(ILandroid/media/MediaPlayer;II)Z

    move-result p1

    return p1
.end method
