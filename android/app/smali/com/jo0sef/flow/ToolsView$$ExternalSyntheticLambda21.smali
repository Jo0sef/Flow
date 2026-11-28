.class public final synthetic Lcom/jo0sef/flow/ToolsView$$ExternalSyntheticLambda21;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lcom/jo0sef/flow/ToolsView;

.field public final synthetic f$1:Ljava/io/File;

.field public final synthetic f$2:Landroid/app/AlertDialog;


# direct methods
.method public synthetic constructor <init>(Lcom/jo0sef/flow/ToolsView;Ljava/io/File;Landroid/app/AlertDialog;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/jo0sef/flow/ToolsView$$ExternalSyntheticLambda21;->f$0:Lcom/jo0sef/flow/ToolsView;

    iput-object p2, p0, Lcom/jo0sef/flow/ToolsView$$ExternalSyntheticLambda21;->f$1:Ljava/io/File;

    iput-object p3, p0, Lcom/jo0sef/flow/ToolsView$$ExternalSyntheticLambda21;->f$2:Landroid/app/AlertDialog;

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 3

    iget-object v0, p0, Lcom/jo0sef/flow/ToolsView$$ExternalSyntheticLambda21;->f$0:Lcom/jo0sef/flow/ToolsView;

    iget-object v1, p0, Lcom/jo0sef/flow/ToolsView$$ExternalSyntheticLambda21;->f$1:Ljava/io/File;

    iget-object v2, p0, Lcom/jo0sef/flow/ToolsView$$ExternalSyntheticLambda21;->f$2:Landroid/app/AlertDialog;

    invoke-virtual {v0, v1, v2}, Lcom/jo0sef/flow/ToolsView;->lambda$removeBg$14$com-jo0sef-flow-ToolsView(Ljava/io/File;Landroid/app/AlertDialog;)V

    return-void
.end method
