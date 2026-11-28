.class public final synthetic Lcom/jo0sef/flow/Engine$$ExternalSyntheticLambda3;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Landroid/webkit/ValueCallback;


# instance fields
.field public final synthetic f$0:Lcom/jo0sef/flow/Engine$Done;

.field public final synthetic f$1:Ljava/lang/String;

.field public final synthetic f$2:I


# direct methods
.method public synthetic constructor <init>(Lcom/jo0sef/flow/Engine$Done;Ljava/lang/String;I)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/jo0sef/flow/Engine$$ExternalSyntheticLambda3;->f$0:Lcom/jo0sef/flow/Engine$Done;

    iput-object p2, p0, Lcom/jo0sef/flow/Engine$$ExternalSyntheticLambda3;->f$1:Ljava/lang/String;

    iput p3, p0, Lcom/jo0sef/flow/Engine$$ExternalSyntheticLambda3;->f$2:I

    return-void
.end method


# virtual methods
.method public final onReceiveValue(Ljava/lang/Object;)V
    .locals 3

    iget-object v0, p0, Lcom/jo0sef/flow/Engine$$ExternalSyntheticLambda3;->f$0:Lcom/jo0sef/flow/Engine$Done;

    iget-object v1, p0, Lcom/jo0sef/flow/Engine$$ExternalSyntheticLambda3;->f$1:Ljava/lang/String;

    iget v2, p0, Lcom/jo0sef/flow/Engine$$ExternalSyntheticLambda3;->f$2:I

    check-cast p1, Ljava/lang/Boolean;

    invoke-static {v0, v1, v2, p1}, Lcom/jo0sef/flow/Engine;->lambda$updateInner$4(Lcom/jo0sef/flow/Engine$Done;Ljava/lang/String;ILjava/lang/Boolean;)V

    return-void
.end method
