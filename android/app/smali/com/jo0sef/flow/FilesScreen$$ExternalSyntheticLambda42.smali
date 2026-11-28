.class public final synthetic Lcom/jo0sef/flow/FilesScreen$$ExternalSyntheticLambda42;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lcom/jo0sef/flow/FilesScreen;

.field public final synthetic f$1:Landroid/net/Uri;

.field public final synthetic f$2:Ljava/io/File;

.field public final synthetic f$3:Landroid/app/AlertDialog;


# direct methods
.method public synthetic constructor <init>(Lcom/jo0sef/flow/FilesScreen;Landroid/net/Uri;Ljava/io/File;Landroid/app/AlertDialog;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/jo0sef/flow/FilesScreen$$ExternalSyntheticLambda42;->f$0:Lcom/jo0sef/flow/FilesScreen;

    iput-object p2, p0, Lcom/jo0sef/flow/FilesScreen$$ExternalSyntheticLambda42;->f$1:Landroid/net/Uri;

    iput-object p3, p0, Lcom/jo0sef/flow/FilesScreen$$ExternalSyntheticLambda42;->f$2:Ljava/io/File;

    iput-object p4, p0, Lcom/jo0sef/flow/FilesScreen$$ExternalSyntheticLambda42;->f$3:Landroid/app/AlertDialog;

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 4

    iget-object v0, p0, Lcom/jo0sef/flow/FilesScreen$$ExternalSyntheticLambda42;->f$0:Lcom/jo0sef/flow/FilesScreen;

    iget-object v1, p0, Lcom/jo0sef/flow/FilesScreen$$ExternalSyntheticLambda42;->f$1:Landroid/net/Uri;

    iget-object v2, p0, Lcom/jo0sef/flow/FilesScreen$$ExternalSyntheticLambda42;->f$2:Ljava/io/File;

    iget-object v3, p0, Lcom/jo0sef/flow/FilesScreen$$ExternalSyntheticLambda42;->f$3:Landroid/app/AlertDialog;

    invoke-virtual {v0, v1, v2, v3}, Lcom/jo0sef/flow/FilesScreen;->lambda$importFolder$34$com-jo0sef-flow-FilesScreen(Landroid/net/Uri;Ljava/io/File;Landroid/app/AlertDialog;)V

    return-void
.end method
