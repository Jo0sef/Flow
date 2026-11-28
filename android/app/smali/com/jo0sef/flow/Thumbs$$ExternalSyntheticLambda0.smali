.class public final synthetic Lcom/jo0sef/flow/Thumbs$$ExternalSyntheticLambda0;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:I

.field public final synthetic f$1:Ljava/io/File;

.field public final synthetic f$2:Ljava/lang/String;

.field public final synthetic f$3:Ljava/lang/String;

.field public final synthetic f$4:Landroid/widget/ImageView;


# direct methods
.method public synthetic constructor <init>(ILjava/io/File;Ljava/lang/String;Ljava/lang/String;Landroid/widget/ImageView;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput p1, p0, Lcom/jo0sef/flow/Thumbs$$ExternalSyntheticLambda0;->f$0:I

    iput-object p2, p0, Lcom/jo0sef/flow/Thumbs$$ExternalSyntheticLambda0;->f$1:Ljava/io/File;

    iput-object p3, p0, Lcom/jo0sef/flow/Thumbs$$ExternalSyntheticLambda0;->f$2:Ljava/lang/String;

    iput-object p4, p0, Lcom/jo0sef/flow/Thumbs$$ExternalSyntheticLambda0;->f$3:Ljava/lang/String;

    iput-object p5, p0, Lcom/jo0sef/flow/Thumbs$$ExternalSyntheticLambda0;->f$4:Landroid/widget/ImageView;

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 5

    iget v0, p0, Lcom/jo0sef/flow/Thumbs$$ExternalSyntheticLambda0;->f$0:I

    iget-object v1, p0, Lcom/jo0sef/flow/Thumbs$$ExternalSyntheticLambda0;->f$1:Ljava/io/File;

    iget-object v2, p0, Lcom/jo0sef/flow/Thumbs$$ExternalSyntheticLambda0;->f$2:Ljava/lang/String;

    iget-object v3, p0, Lcom/jo0sef/flow/Thumbs$$ExternalSyntheticLambda0;->f$3:Ljava/lang/String;

    iget-object v4, p0, Lcom/jo0sef/flow/Thumbs$$ExternalSyntheticLambda0;->f$4:Landroid/widget/ImageView;

    invoke-static {v0, v1, v2, v3, v4}, Lcom/jo0sef/flow/Thumbs;->lambda$into$1(ILjava/io/File;Ljava/lang/String;Ljava/lang/String;Landroid/widget/ImageView;)V

    return-void
.end method
