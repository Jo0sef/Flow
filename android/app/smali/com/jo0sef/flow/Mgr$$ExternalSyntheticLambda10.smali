.class public final synthetic Lcom/jo0sef/flow/Mgr$$ExternalSyntheticLambda10;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lcom/jo0sef/flow/Job;


# direct methods
.method public synthetic constructor <init>(Lcom/jo0sef/flow/Job;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/jo0sef/flow/Mgr$$ExternalSyntheticLambda10;->f$0:Lcom/jo0sef/flow/Job;

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 1

    iget-object v0, p0, Lcom/jo0sef/flow/Mgr$$ExternalSyntheticLambda10;->f$0:Lcom/jo0sef/flow/Job;

    invoke-static {v0}, Lcom/jo0sef/flow/Mgr;->lambda$resumePending$1(Lcom/jo0sef/flow/Job;)V

    return-void
.end method
