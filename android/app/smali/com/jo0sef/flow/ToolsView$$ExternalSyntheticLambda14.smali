.class public final synthetic Lcom/jo0sef/flow/ToolsView$$ExternalSyntheticLambda14;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Lcom/jo0sef/flow/Ui$Pick;


# instance fields
.field public final synthetic f$0:Lcom/jo0sef/flow/ToolsView;

.field public final synthetic f$1:Ljava/io/File;


# direct methods
.method public synthetic constructor <init>(Lcom/jo0sef/flow/ToolsView;Ljava/io/File;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/jo0sef/flow/ToolsView$$ExternalSyntheticLambda14;->f$0:Lcom/jo0sef/flow/ToolsView;

    iput-object p2, p0, Lcom/jo0sef/flow/ToolsView$$ExternalSyntheticLambda14;->f$1:Ljava/io/File;

    return-void
.end method


# virtual methods
.method public final on(I)V
    .locals 2

    iget-object v0, p0, Lcom/jo0sef/flow/ToolsView$$ExternalSyntheticLambda14;->f$0:Lcom/jo0sef/flow/ToolsView;

    iget-object v1, p0, Lcom/jo0sef/flow/ToolsView$$ExternalSyntheticLambda14;->f$1:Ljava/io/File;

    invoke-virtual {v0, v1, p1}, Lcom/jo0sef/flow/ToolsView;->lambda$pickConvert$7$com-jo0sef-flow-ToolsView(Ljava/io/File;I)V

    return-void
.end method
