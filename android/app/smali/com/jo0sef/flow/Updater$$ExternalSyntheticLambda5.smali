.class public final synthetic Lcom/jo0sef/flow/Updater$$ExternalSyntheticLambda5;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Landroid/app/AlertDialog;

.field public final synthetic f$1:Ljava/lang/String;

.field public final synthetic f$2:Landroid/app/Activity;

.field public final synthetic f$3:Ljava/io/File;


# direct methods
.method public synthetic constructor <init>(Landroid/app/AlertDialog;Ljava/lang/String;Landroid/app/Activity;Ljava/io/File;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/jo0sef/flow/Updater$$ExternalSyntheticLambda5;->f$0:Landroid/app/AlertDialog;

    iput-object p2, p0, Lcom/jo0sef/flow/Updater$$ExternalSyntheticLambda5;->f$1:Ljava/lang/String;

    iput-object p3, p0, Lcom/jo0sef/flow/Updater$$ExternalSyntheticLambda5;->f$2:Landroid/app/Activity;

    iput-object p4, p0, Lcom/jo0sef/flow/Updater$$ExternalSyntheticLambda5;->f$3:Ljava/io/File;

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 4

    iget-object v0, p0, Lcom/jo0sef/flow/Updater$$ExternalSyntheticLambda5;->f$0:Landroid/app/AlertDialog;

    iget-object v1, p0, Lcom/jo0sef/flow/Updater$$ExternalSyntheticLambda5;->f$1:Ljava/lang/String;

    iget-object v2, p0, Lcom/jo0sef/flow/Updater$$ExternalSyntheticLambda5;->f$2:Landroid/app/Activity;

    iget-object v3, p0, Lcom/jo0sef/flow/Updater$$ExternalSyntheticLambda5;->f$3:Ljava/io/File;

    invoke-static {v0, v1, v2, v3}, Lcom/jo0sef/flow/Updater;->lambda$download$4(Landroid/app/AlertDialog;Ljava/lang/String;Landroid/app/Activity;Ljava/io/File;)V

    return-void
.end method
