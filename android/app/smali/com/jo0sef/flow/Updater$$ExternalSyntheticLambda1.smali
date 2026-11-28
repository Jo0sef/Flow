.class public final synthetic Lcom/jo0sef/flow/Updater$$ExternalSyntheticLambda1;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lcom/jo0sef/flow/Updater$CB;


# direct methods
.method public synthetic constructor <init>(Lcom/jo0sef/flow/Updater$CB;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/jo0sef/flow/Updater$$ExternalSyntheticLambda1;->f$0:Lcom/jo0sef/flow/Updater$CB;

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 1

    iget-object v0, p0, Lcom/jo0sef/flow/Updater$$ExternalSyntheticLambda1;->f$0:Lcom/jo0sef/flow/Updater$CB;

    invoke-static {v0}, Lcom/jo0sef/flow/Updater;->lambda$check$1(Lcom/jo0sef/flow/Updater$CB;)V

    return-void
.end method
