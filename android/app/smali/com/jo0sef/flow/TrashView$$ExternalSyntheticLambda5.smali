.class public final synthetic Lcom/jo0sef/flow/TrashView$$ExternalSyntheticLambda5;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Lcom/jo0sef/flow/Adp$Fn;


# instance fields
.field public final synthetic f$0:Lcom/jo0sef/flow/TrashView;


# direct methods
.method public synthetic constructor <init>(Lcom/jo0sef/flow/TrashView;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/jo0sef/flow/TrashView$$ExternalSyntheticLambda5;->f$0:Lcom/jo0sef/flow/TrashView;

    return-void
.end method


# virtual methods
.method public final get(Ljava/lang/Object;ILandroid/view/View;Landroid/view/ViewGroup;)Landroid/view/View;
    .locals 1

    iget-object v0, p0, Lcom/jo0sef/flow/TrashView$$ExternalSyntheticLambda5;->f$0:Lcom/jo0sef/flow/TrashView;

    check-cast p1, Lcom/jo0sef/flow/Trash$Item;

    invoke-virtual {v0, p1, p2, p3, p4}, Lcom/jo0sef/flow/TrashView;->row(Lcom/jo0sef/flow/Trash$Item;ILandroid/view/View;Landroid/view/ViewGroup;)Landroid/view/View;

    move-result-object p1

    return-object p1
.end method
