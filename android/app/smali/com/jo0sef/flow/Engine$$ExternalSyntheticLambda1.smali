.class public final synthetic Lcom/jo0sef/flow/Engine$$ExternalSyntheticLambda1;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Ljava/lang/String;

.field public final synthetic f$1:Lcom/jo0sef/flow/Engine$Done;


# direct methods
.method public synthetic constructor <init>(Ljava/lang/String;Lcom/jo0sef/flow/Engine$Done;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/jo0sef/flow/Engine$$ExternalSyntheticLambda1;->f$0:Ljava/lang/String;

    iput-object p2, p0, Lcom/jo0sef/flow/Engine$$ExternalSyntheticLambda1;->f$1:Lcom/jo0sef/flow/Engine$Done;

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 2

    iget-object v0, p0, Lcom/jo0sef/flow/Engine$$ExternalSyntheticLambda1;->f$0:Ljava/lang/String;

    iget-object v1, p0, Lcom/jo0sef/flow/Engine$$ExternalSyntheticLambda1;->f$1:Lcom/jo0sef/flow/Engine$Done;

    invoke-static {v0, v1}, Lcom/jo0sef/flow/Engine;->lambda$updateInner$5(Ljava/lang/String;Lcom/jo0sef/flow/Engine$Done;)V

    return-void
.end method
