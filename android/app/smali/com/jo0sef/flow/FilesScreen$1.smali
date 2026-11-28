.class Lcom/jo0sef/flow/FilesScreen$1;
.super Ljava/lang/Object;
.source "FilesScreen.java"

# interfaces
.implements Landroid/text/TextWatcher;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/jo0sef/flow/FilesScreen;->build()Landroid/view/View;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/jo0sef/flow/FilesScreen;


# direct methods
.method constructor <init>(Lcom/jo0sef/flow/FilesScreen;)V
    .locals 0

    .line 57
    iput-object p1, p0, Lcom/jo0sef/flow/FilesScreen$1;->this$0:Lcom/jo0sef/flow/FilesScreen;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public afterTextChanged(Landroid/text/Editable;)V
    .locals 1

    .line 57
    iget-object v0, p0, Lcom/jo0sef/flow/FilesScreen$1;->this$0:Lcom/jo0sef/flow/FilesScreen;

    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p1

    iput-object p1, v0, Lcom/jo0sef/flow/FilesScreen;->query:Ljava/lang/String;

    iget-object p1, p0, Lcom/jo0sef/flow/FilesScreen$1;->this$0:Lcom/jo0sef/flow/FilesScreen;

    invoke-virtual {p1}, Lcom/jo0sef/flow/FilesScreen;->reload()V

    return-void
.end method

.method public beforeTextChanged(Ljava/lang/CharSequence;III)V
    .locals 0

    return-void
.end method

.method public onTextChanged(Ljava/lang/CharSequence;III)V
    .locals 0

    return-void
.end method
