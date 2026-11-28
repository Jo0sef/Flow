.class Lcom/jo0sef/flow/Adp;
.super Landroid/widget/BaseAdapter;
.source "Common.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/jo0sef/flow/Adp$Fn;
    }
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "<T:",
        "Ljava/lang/Object;",
        ">",
        "Landroid/widget/BaseAdapter;"
    }
.end annotation


# instance fields
.field final fn:Lcom/jo0sef/flow/Adp$Fn;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/jo0sef/flow/Adp$Fn<",
            "TT;>;"
        }
    .end annotation
.end field

.field items:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "TT;>;"
        }
    .end annotation
.end field


# direct methods
.method constructor <init>(Lcom/jo0sef/flow/Adp$Fn;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/jo0sef/flow/Adp$Fn<",
            "TT;>;)V"
        }
    .end annotation

    .line 19
    invoke-direct {p0}, Landroid/widget/BaseAdapter;-><init>()V

    .line 18
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/jo0sef/flow/Adp;->items:Ljava/util/List;

    .line 19
    iput-object p1, p0, Lcom/jo0sef/flow/Adp;->fn:Lcom/jo0sef/flow/Adp$Fn;

    return-void
.end method


# virtual methods
.method public getCount()I
    .locals 1

    .line 20
    iget-object v0, p0, Lcom/jo0sef/flow/Adp;->items:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    return v0
.end method

.method public getItem(I)Ljava/lang/Object;
    .locals 1

    .line 21
    iget-object v0, p0, Lcom/jo0sef/flow/Adp;->items:Ljava/util/List;

    invoke-interface {v0, p1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method

.method public getItemId(I)J
    .locals 2

    int-to-long v0, p1

    return-wide v0
.end method

.method public getView(ILandroid/view/View;Landroid/view/ViewGroup;)Landroid/view/View;
    .locals 2

    .line 23
    iget-object v0, p0, Lcom/jo0sef/flow/Adp;->fn:Lcom/jo0sef/flow/Adp$Fn;

    iget-object v1, p0, Lcom/jo0sef/flow/Adp;->items:Ljava/util/List;

    invoke-interface {v1, p1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    invoke-interface {v0, v1, p1, p2, p3}, Lcom/jo0sef/flow/Adp$Fn;->get(Ljava/lang/Object;ILandroid/view/View;Landroid/view/ViewGroup;)Landroid/view/View;

    move-result-object p1

    return-object p1
.end method

.method set(Ljava/util/List;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "TT;>;)V"
        }
    .end annotation

    .line 24
    iput-object p1, p0, Lcom/jo0sef/flow/Adp;->items:Ljava/util/List;

    invoke-virtual {p0}, Lcom/jo0sef/flow/Adp;->notifyDataSetChanged()V

    return-void
.end method
