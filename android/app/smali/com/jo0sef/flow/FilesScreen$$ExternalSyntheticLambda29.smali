.class public final synthetic Lcom/jo0sef/flow/FilesScreen$$ExternalSyntheticLambda29;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Landroid/view/View$OnLongClickListener;


# instance fields
.field public final synthetic f$0:Lcom/jo0sef/flow/FilesScreen;

.field public final synthetic f$1:Ljava/io/File;


# direct methods
.method public synthetic constructor <init>(Lcom/jo0sef/flow/FilesScreen;Ljava/io/File;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/jo0sef/flow/FilesScreen$$ExternalSyntheticLambda29;->f$0:Lcom/jo0sef/flow/FilesScreen;

    iput-object p2, p0, Lcom/jo0sef/flow/FilesScreen$$ExternalSyntheticLambda29;->f$1:Ljava/io/File;

    return-void
.end method


# virtual methods
.method public final onLongClick(Landroid/view/View;)Z
    .locals 2

    iget-object v0, p0, Lcom/jo0sef/flow/FilesScreen$$ExternalSyntheticLambda29;->f$0:Lcom/jo0sef/flow/FilesScreen;

    iget-object v1, p0, Lcom/jo0sef/flow/FilesScreen$$ExternalSyntheticLambda29;->f$1:Ljava/io/File;

    invoke-virtual {v0, v1, p1}, Lcom/jo0sef/flow/FilesScreen;->lambda$row$17$com-jo0sef-flow-FilesScreen(Ljava/io/File;Landroid/view/View;)Z

    move-result p1

    return p1
.end method
