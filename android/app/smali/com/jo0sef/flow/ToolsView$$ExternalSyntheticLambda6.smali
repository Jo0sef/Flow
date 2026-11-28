.class public final synthetic Lcom/jo0sef/flow/ToolsView$$ExternalSyntheticLambda6;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lcom/jo0sef/flow/ToolsView;

.field public final synthetic f$1:Ljava/io/File;

.field public final synthetic f$2:I

.field public final synthetic f$3:Landroid/app/AlertDialog;


# direct methods
.method public synthetic constructor <init>(Lcom/jo0sef/flow/ToolsView;Ljava/io/File;ILandroid/app/AlertDialog;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/jo0sef/flow/ToolsView$$ExternalSyntheticLambda6;->f$0:Lcom/jo0sef/flow/ToolsView;

    iput-object p2, p0, Lcom/jo0sef/flow/ToolsView$$ExternalSyntheticLambda6;->f$1:Ljava/io/File;

    iput p3, p0, Lcom/jo0sef/flow/ToolsView$$ExternalSyntheticLambda6;->f$2:I

    iput-object p4, p0, Lcom/jo0sef/flow/ToolsView$$ExternalSyntheticLambda6;->f$3:Landroid/app/AlertDialog;

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 4

    iget-object v0, p0, Lcom/jo0sef/flow/ToolsView$$ExternalSyntheticLambda6;->f$0:Lcom/jo0sef/flow/ToolsView;

    iget-object v1, p0, Lcom/jo0sef/flow/ToolsView$$ExternalSyntheticLambda6;->f$1:Ljava/io/File;

    iget v2, p0, Lcom/jo0sef/flow/ToolsView$$ExternalSyntheticLambda6;->f$2:I

    iget-object v3, p0, Lcom/jo0sef/flow/ToolsView$$ExternalSyntheticLambda6;->f$3:Landroid/app/AlertDialog;

    invoke-virtual {v0, v1, v2, v3}, Lcom/jo0sef/flow/ToolsView;->lambda$ringtone$20$com-jo0sef-flow-ToolsView(Ljava/io/File;ILandroid/app/AlertDialog;)V

    return-void
.end method
