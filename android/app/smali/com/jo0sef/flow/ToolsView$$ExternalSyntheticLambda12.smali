.class public final synthetic Lcom/jo0sef/flow/ToolsView$$ExternalSyntheticLambda12;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lcom/jo0sef/flow/ToolsView;

.field public final synthetic f$1:Landroid/app/AlertDialog;

.field public final synthetic f$2:Z

.field public final synthetic f$3:Ljava/io/File;


# direct methods
.method public synthetic constructor <init>(Lcom/jo0sef/flow/ToolsView;Landroid/app/AlertDialog;ZLjava/io/File;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/jo0sef/flow/ToolsView$$ExternalSyntheticLambda12;->f$0:Lcom/jo0sef/flow/ToolsView;

    iput-object p2, p0, Lcom/jo0sef/flow/ToolsView$$ExternalSyntheticLambda12;->f$1:Landroid/app/AlertDialog;

    iput-boolean p3, p0, Lcom/jo0sef/flow/ToolsView$$ExternalSyntheticLambda12;->f$2:Z

    iput-object p4, p0, Lcom/jo0sef/flow/ToolsView$$ExternalSyntheticLambda12;->f$3:Ljava/io/File;

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 4

    iget-object v0, p0, Lcom/jo0sef/flow/ToolsView$$ExternalSyntheticLambda12;->f$0:Lcom/jo0sef/flow/ToolsView;

    iget-object v1, p0, Lcom/jo0sef/flow/ToolsView$$ExternalSyntheticLambda12;->f$1:Landroid/app/AlertDialog;

    iget-boolean v2, p0, Lcom/jo0sef/flow/ToolsView$$ExternalSyntheticLambda12;->f$2:Z

    iget-object v3, p0, Lcom/jo0sef/flow/ToolsView$$ExternalSyntheticLambda12;->f$3:Ljava/io/File;

    invoke-virtual {v0, v1, v2, v3}, Lcom/jo0sef/flow/ToolsView;->lambda$extract$15$com-jo0sef-flow-ToolsView(Landroid/app/AlertDialog;ZLjava/io/File;)V

    return-void
.end method
