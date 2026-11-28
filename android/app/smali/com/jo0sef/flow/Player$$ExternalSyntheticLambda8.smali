.class public final synthetic Lcom/jo0sef/flow/Player$$ExternalSyntheticLambda8;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:I

.field public final synthetic f$1:Ljava/io/File;


# direct methods
.method public synthetic constructor <init>(ILjava/io/File;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput p1, p0, Lcom/jo0sef/flow/Player$$ExternalSyntheticLambda8;->f$0:I

    iput-object p2, p0, Lcom/jo0sef/flow/Player$$ExternalSyntheticLambda8;->f$1:Ljava/io/File;

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 2

    iget v0, p0, Lcom/jo0sef/flow/Player$$ExternalSyntheticLambda8;->f$0:I

    iget-object v1, p0, Lcom/jo0sef/flow/Player$$ExternalSyntheticLambda8;->f$1:Ljava/io/File;

    invoke-static {v0, v1}, Lcom/jo0sef/flow/Player;->lambda$start$2(ILjava/io/File;)V

    return-void
.end method
