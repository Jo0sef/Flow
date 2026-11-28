.class public final synthetic Lcom/jo0sef/flow/MainActivity$$ExternalSyntheticLambda19;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Lcom/jo0sef/flow/Engine$Result;


# instance fields
.field public final synthetic f$0:Lcom/jo0sef/flow/MainActivity;

.field public final synthetic f$1:Landroid/app/AlertDialog;

.field public final synthetic f$2:Ljava/lang/String;

.field public final synthetic f$3:Ljava/lang/String;


# direct methods
.method public synthetic constructor <init>(Lcom/jo0sef/flow/MainActivity;Landroid/app/AlertDialog;Ljava/lang/String;Ljava/lang/String;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/jo0sef/flow/MainActivity$$ExternalSyntheticLambda19;->f$0:Lcom/jo0sef/flow/MainActivity;

    iput-object p2, p0, Lcom/jo0sef/flow/MainActivity$$ExternalSyntheticLambda19;->f$1:Landroid/app/AlertDialog;

    iput-object p3, p0, Lcom/jo0sef/flow/MainActivity$$ExternalSyntheticLambda19;->f$2:Ljava/lang/String;

    iput-object p4, p0, Lcom/jo0sef/flow/MainActivity$$ExternalSyntheticLambda19;->f$3:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public final on(Lorg/json/JSONObject;Ljava/lang/String;)V
    .locals 6

    iget-object v0, p0, Lcom/jo0sef/flow/MainActivity$$ExternalSyntheticLambda19;->f$0:Lcom/jo0sef/flow/MainActivity;

    iget-object v1, p0, Lcom/jo0sef/flow/MainActivity$$ExternalSyntheticLambda19;->f$1:Landroid/app/AlertDialog;

    iget-object v2, p0, Lcom/jo0sef/flow/MainActivity$$ExternalSyntheticLambda19;->f$2:Ljava/lang/String;

    iget-object v3, p0, Lcom/jo0sef/flow/MainActivity$$ExternalSyntheticLambda19;->f$3:Ljava/lang/String;

    move-object v4, p1

    move-object v5, p2

    invoke-virtual/range {v0 .. v5}, Lcom/jo0sef/flow/MainActivity;->lambda$startLinkEx$20$com-jo0sef-flow-MainActivity(Landroid/app/AlertDialog;Ljava/lang/String;Ljava/lang/String;Lorg/json/JSONObject;Ljava/lang/String;)V

    return-void
.end method
