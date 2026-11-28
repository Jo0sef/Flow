.class public final synthetic Lcom/jo0sef/flow/Ui$$ExternalSyntheticLambda0;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Landroid/content/DialogInterface$OnClickListener;


# instance fields
.field public final synthetic f$0:Lcom/jo0sef/flow/Ui$Text;

.field public final synthetic f$1:Landroid/widget/EditText;


# direct methods
.method public synthetic constructor <init>(Lcom/jo0sef/flow/Ui$Text;Landroid/widget/EditText;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/jo0sef/flow/Ui$$ExternalSyntheticLambda0;->f$0:Lcom/jo0sef/flow/Ui$Text;

    iput-object p2, p0, Lcom/jo0sef/flow/Ui$$ExternalSyntheticLambda0;->f$1:Landroid/widget/EditText;

    return-void
.end method


# virtual methods
.method public final onClick(Landroid/content/DialogInterface;I)V
    .locals 2

    iget-object v0, p0, Lcom/jo0sef/flow/Ui$$ExternalSyntheticLambda0;->f$0:Lcom/jo0sef/flow/Ui$Text;

    iget-object v1, p0, Lcom/jo0sef/flow/Ui$$ExternalSyntheticLambda0;->f$1:Landroid/widget/EditText;

    invoke-static {v0, v1, p1, p2}, Lcom/jo0sef/flow/Ui;->lambda$input$1(Lcom/jo0sef/flow/Ui$Text;Landroid/widget/EditText;Landroid/content/DialogInterface;I)V

    return-void
.end method
