.class public final synthetic Lcom/jo0sef/flow/TrashView$$ExternalSyntheticLambda0;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lcom/jo0sef/flow/TrashView;

.field public final synthetic f$1:Lcom/jo0sef/flow/Trash$Item;


# direct methods
.method public synthetic constructor <init>(Lcom/jo0sef/flow/TrashView;Lcom/jo0sef/flow/Trash$Item;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/jo0sef/flow/TrashView$$ExternalSyntheticLambda0;->f$0:Lcom/jo0sef/flow/TrashView;

    iput-object p2, p0, Lcom/jo0sef/flow/TrashView$$ExternalSyntheticLambda0;->f$1:Lcom/jo0sef/flow/Trash$Item;

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 2

    iget-object v0, p0, Lcom/jo0sef/flow/TrashView$$ExternalSyntheticLambda0;->f$0:Lcom/jo0sef/flow/TrashView;

    iget-object v1, p0, Lcom/jo0sef/flow/TrashView$$ExternalSyntheticLambda0;->f$1:Lcom/jo0sef/flow/Trash$Item;

    invoke-virtual {v0, v1}, Lcom/jo0sef/flow/TrashView;->lambda$menu$5$com-jo0sef-flow-TrashView(Lcom/jo0sef/flow/Trash$Item;)V

    return-void
.end method
