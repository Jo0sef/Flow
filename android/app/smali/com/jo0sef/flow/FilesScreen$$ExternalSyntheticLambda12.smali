.class public final synthetic Lcom/jo0sef/flow/FilesScreen$$ExternalSyntheticLambda12;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lcom/jo0sef/flow/FilesScreen;

.field public final synthetic f$1:Ljava/io/File;

.field public final synthetic f$2:Ljava/util/List;

.field public final synthetic f$3:Ljava/lang/String;

.field public final synthetic f$4:I


# direct methods
.method public synthetic constructor <init>(Lcom/jo0sef/flow/FilesScreen;Ljava/io/File;Ljava/util/List;Ljava/lang/String;I)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/jo0sef/flow/FilesScreen$$ExternalSyntheticLambda12;->f$0:Lcom/jo0sef/flow/FilesScreen;

    iput-object p2, p0, Lcom/jo0sef/flow/FilesScreen$$ExternalSyntheticLambda12;->f$1:Ljava/io/File;

    iput-object p3, p0, Lcom/jo0sef/flow/FilesScreen$$ExternalSyntheticLambda12;->f$2:Ljava/util/List;

    iput-object p4, p0, Lcom/jo0sef/flow/FilesScreen$$ExternalSyntheticLambda12;->f$3:Ljava/lang/String;

    iput p5, p0, Lcom/jo0sef/flow/FilesScreen$$ExternalSyntheticLambda12;->f$4:I

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 5

    iget-object v0, p0, Lcom/jo0sef/flow/FilesScreen$$ExternalSyntheticLambda12;->f$0:Lcom/jo0sef/flow/FilesScreen;

    iget-object v1, p0, Lcom/jo0sef/flow/FilesScreen$$ExternalSyntheticLambda12;->f$1:Ljava/io/File;

    iget-object v2, p0, Lcom/jo0sef/flow/FilesScreen$$ExternalSyntheticLambda12;->f$2:Ljava/util/List;

    iget-object v3, p0, Lcom/jo0sef/flow/FilesScreen$$ExternalSyntheticLambda12;->f$3:Ljava/lang/String;

    iget v4, p0, Lcom/jo0sef/flow/FilesScreen$$ExternalSyntheticLambda12;->f$4:I

    invoke-virtual {v0, v1, v2, v3, v4}, Lcom/jo0sef/flow/FilesScreen;->lambda$reload$13$com-jo0sef-flow-FilesScreen(Ljava/io/File;Ljava/util/List;Ljava/lang/String;I)V

    return-void
.end method
