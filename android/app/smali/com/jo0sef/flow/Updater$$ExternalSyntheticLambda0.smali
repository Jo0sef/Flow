.class public final synthetic Lcom/jo0sef/flow/Updater$$ExternalSyntheticLambda0;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Lcom/jo0sef/flow/Updater$CB;


# instance fields
.field public final synthetic f$0:Landroid/app/AlertDialog;

.field public final synthetic f$1:Landroid/app/Activity;


# direct methods
.method public synthetic constructor <init>(Landroid/app/AlertDialog;Landroid/app/Activity;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/jo0sef/flow/Updater$$ExternalSyntheticLambda0;->f$0:Landroid/app/AlertDialog;

    iput-object p2, p0, Lcom/jo0sef/flow/Updater$$ExternalSyntheticLambda0;->f$1:Landroid/app/Activity;

    return-void
.end method


# virtual methods
.method public final on(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .locals 6

    iget-object v0, p0, Lcom/jo0sef/flow/Updater$$ExternalSyntheticLambda0;->f$0:Landroid/app/AlertDialog;

    iget-object v1, p0, Lcom/jo0sef/flow/Updater$$ExternalSyntheticLambda0;->f$1:Landroid/app/Activity;

    move-object v2, p1

    move-object v3, p2

    move-object v4, p3

    move-object v5, p4

    invoke-static/range {v0 .. v5}, Lcom/jo0sef/flow/Updater;->lambda$manual$6(Landroid/app/AlertDialog;Landroid/app/Activity;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method
