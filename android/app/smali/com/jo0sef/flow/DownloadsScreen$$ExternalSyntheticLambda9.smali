.class public final synthetic Lcom/jo0sef/flow/DownloadsScreen$$ExternalSyntheticLambda9;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Lcom/jo0sef/flow/Adp$Fn;


# instance fields
.field public final synthetic f$0:Lcom/jo0sef/flow/DownloadsScreen;


# direct methods
.method public synthetic constructor <init>(Lcom/jo0sef/flow/DownloadsScreen;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/jo0sef/flow/DownloadsScreen$$ExternalSyntheticLambda9;->f$0:Lcom/jo0sef/flow/DownloadsScreen;

    return-void
.end method


# virtual methods
.method public final get(Ljava/lang/Object;ILandroid/view/View;Landroid/view/ViewGroup;)Landroid/view/View;
    .locals 1

    iget-object v0, p0, Lcom/jo0sef/flow/DownloadsScreen$$ExternalSyntheticLambda9;->f$0:Lcom/jo0sef/flow/DownloadsScreen;

    check-cast p1, Lcom/jo0sef/flow/Job;

    invoke-virtual {v0, p1, p2, p3, p4}, Lcom/jo0sef/flow/DownloadsScreen;->row(Lcom/jo0sef/flow/Job;ILandroid/view/View;Landroid/view/ViewGroup;)Landroid/view/View;

    move-result-object p1

    return-object p1
.end method
