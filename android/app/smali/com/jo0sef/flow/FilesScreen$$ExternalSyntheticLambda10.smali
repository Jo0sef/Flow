.class public final synthetic Lcom/jo0sef/flow/FilesScreen$$ExternalSyntheticLambda10;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lcom/jo0sef/flow/FilesScreen;

.field public final synthetic f$1:Ljava/io/File;

.field public final synthetic f$2:I

.field public final synthetic f$3:Ljava/lang/String;

.field public final synthetic f$4:Ljava/util/Set;

.field public final synthetic f$5:Z

.field public final synthetic f$6:I


# direct methods
.method public synthetic constructor <init>(Lcom/jo0sef/flow/FilesScreen;Ljava/io/File;ILjava/lang/String;Ljava/util/Set;ZI)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/jo0sef/flow/FilesScreen$$ExternalSyntheticLambda10;->f$0:Lcom/jo0sef/flow/FilesScreen;

    iput-object p2, p0, Lcom/jo0sef/flow/FilesScreen$$ExternalSyntheticLambda10;->f$1:Ljava/io/File;

    iput p3, p0, Lcom/jo0sef/flow/FilesScreen$$ExternalSyntheticLambda10;->f$2:I

    iput-object p4, p0, Lcom/jo0sef/flow/FilesScreen$$ExternalSyntheticLambda10;->f$3:Ljava/lang/String;

    iput-object p5, p0, Lcom/jo0sef/flow/FilesScreen$$ExternalSyntheticLambda10;->f$4:Ljava/util/Set;

    iput-boolean p6, p0, Lcom/jo0sef/flow/FilesScreen$$ExternalSyntheticLambda10;->f$5:Z

    iput p7, p0, Lcom/jo0sef/flow/FilesScreen$$ExternalSyntheticLambda10;->f$6:I

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 7

    iget-object v0, p0, Lcom/jo0sef/flow/FilesScreen$$ExternalSyntheticLambda10;->f$0:Lcom/jo0sef/flow/FilesScreen;

    iget-object v1, p0, Lcom/jo0sef/flow/FilesScreen$$ExternalSyntheticLambda10;->f$1:Ljava/io/File;

    iget v2, p0, Lcom/jo0sef/flow/FilesScreen$$ExternalSyntheticLambda10;->f$2:I

    iget-object v3, p0, Lcom/jo0sef/flow/FilesScreen$$ExternalSyntheticLambda10;->f$3:Ljava/lang/String;

    iget-object v4, p0, Lcom/jo0sef/flow/FilesScreen$$ExternalSyntheticLambda10;->f$4:Ljava/util/Set;

    iget-boolean v5, p0, Lcom/jo0sef/flow/FilesScreen$$ExternalSyntheticLambda10;->f$5:Z

    iget v6, p0, Lcom/jo0sef/flow/FilesScreen$$ExternalSyntheticLambda10;->f$6:I

    invoke-virtual/range {v0 .. v6}, Lcom/jo0sef/flow/FilesScreen;->lambda$reload$14$com-jo0sef-flow-FilesScreen(Ljava/io/File;ILjava/lang/String;Ljava/util/Set;ZI)V

    return-void
.end method
