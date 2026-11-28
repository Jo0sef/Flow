.class public final synthetic Lcom/jo0sef/flow/AddScreen$$ExternalSyntheticLambda1;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Landroid/widget/TextView$OnEditorActionListener;


# instance fields
.field public final synthetic f$0:Lcom/jo0sef/flow/AddScreen;


# direct methods
.method public synthetic constructor <init>(Lcom/jo0sef/flow/AddScreen;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/jo0sef/flow/AddScreen$$ExternalSyntheticLambda1;->f$0:Lcom/jo0sef/flow/AddScreen;

    return-void
.end method


# virtual methods
.method public final onEditorAction(Landroid/widget/TextView;ILandroid/view/KeyEvent;)Z
    .locals 1

    iget-object v0, p0, Lcom/jo0sef/flow/AddScreen$$ExternalSyntheticLambda1;->f$0:Lcom/jo0sef/flow/AddScreen;

    invoke-virtual {v0, p1, p2, p3}, Lcom/jo0sef/flow/AddScreen;->lambda$build$0$com-jo0sef-flow-AddScreen(Landroid/widget/TextView;ILandroid/view/KeyEvent;)Z

    move-result p1

    return p1
.end method
