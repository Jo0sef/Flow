.class public final synthetic Lcom/jo0sef/flow/FilesScreen$$ExternalSyntheticLambda4;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lcom/jo0sef/flow/FilesScreen;

.field public final synthetic f$1:Landroid/app/AlertDialog;

.field public final synthetic f$2:Lcom/jo0sef/flow/Covers$Job;


# direct methods
.method public synthetic constructor <init>(Lcom/jo0sef/flow/FilesScreen;Landroid/app/AlertDialog;Lcom/jo0sef/flow/Covers$Job;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/jo0sef/flow/FilesScreen$$ExternalSyntheticLambda4;->f$0:Lcom/jo0sef/flow/FilesScreen;

    iput-object p2, p0, Lcom/jo0sef/flow/FilesScreen$$ExternalSyntheticLambda4;->f$1:Landroid/app/AlertDialog;

    iput-object p3, p0, Lcom/jo0sef/flow/FilesScreen$$ExternalSyntheticLambda4;->f$2:Lcom/jo0sef/flow/Covers$Job;

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 3

    iget-object v0, p0, Lcom/jo0sef/flow/FilesScreen$$ExternalSyntheticLambda4;->f$0:Lcom/jo0sef/flow/FilesScreen;

    iget-object v1, p0, Lcom/jo0sef/flow/FilesScreen$$ExternalSyntheticLambda4;->f$1:Landroid/app/AlertDialog;

    iget-object v2, p0, Lcom/jo0sef/flow/FilesScreen$$ExternalSyntheticLambda4;->f$2:Lcom/jo0sef/flow/Covers$Job;

    invoke-virtual {v0, v1, v2}, Lcom/jo0sef/flow/FilesScreen;->lambda$fetchCovers$39$com-jo0sef-flow-FilesScreen(Landroid/app/AlertDialog;Lcom/jo0sef/flow/Covers$Job;)V

    return-void
.end method
