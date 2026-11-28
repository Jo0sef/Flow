.class public final synthetic Lcom/jo0sef/flow/Engine$$ExternalSyntheticLambda7;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lcom/jo0sef/flow/Engine$Done;


# direct methods
.method public synthetic constructor <init>(Lcom/jo0sef/flow/Engine$Done;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/jo0sef/flow/Engine$$ExternalSyntheticLambda7;->f$0:Lcom/jo0sef/flow/Engine$Done;

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 1

    iget-object v0, p0, Lcom/jo0sef/flow/Engine$$ExternalSyntheticLambda7;->f$0:Lcom/jo0sef/flow/Engine$Done;

    invoke-static {v0}, Lcom/jo0sef/flow/Engine;->lambda$updateInner$6(Lcom/jo0sef/flow/Engine$Done;)V

    return-void
.end method
