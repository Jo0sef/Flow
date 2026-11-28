.class public final synthetic Lcom/jo0sef/flow/DownloadsScreen$$ExternalSyntheticLambda0;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Lcom/jo0sef/flow/Ui$Pick;


# instance fields
.field public final synthetic f$0:Lcom/jo0sef/flow/DownloadsScreen;

.field public final synthetic f$1:Ljava/io/File;

.field public final synthetic f$2:Lcom/jo0sef/flow/Job;


# direct methods
.method public synthetic constructor <init>(Lcom/jo0sef/flow/DownloadsScreen;Ljava/io/File;Lcom/jo0sef/flow/Job;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/jo0sef/flow/DownloadsScreen$$ExternalSyntheticLambda0;->f$0:Lcom/jo0sef/flow/DownloadsScreen;

    iput-object p2, p0, Lcom/jo0sef/flow/DownloadsScreen$$ExternalSyntheticLambda0;->f$1:Ljava/io/File;

    iput-object p3, p0, Lcom/jo0sef/flow/DownloadsScreen$$ExternalSyntheticLambda0;->f$2:Lcom/jo0sef/flow/Job;

    return-void
.end method


# virtual methods
.method public final on(I)V
    .locals 3

    iget-object v0, p0, Lcom/jo0sef/flow/DownloadsScreen$$ExternalSyntheticLambda0;->f$0:Lcom/jo0sef/flow/DownloadsScreen;

    iget-object v1, p0, Lcom/jo0sef/flow/DownloadsScreen$$ExternalSyntheticLambda0;->f$1:Ljava/io/File;

    iget-object v2, p0, Lcom/jo0sef/flow/DownloadsScreen$$ExternalSyntheticLambda0;->f$2:Lcom/jo0sef/flow/Job;

    invoke-virtual {v0, v1, v2, p1}, Lcom/jo0sef/flow/DownloadsScreen;->lambda$menu$7$com-jo0sef-flow-DownloadsScreen(Ljava/io/File;Lcom/jo0sef/flow/Job;I)V

    return-void
.end method
