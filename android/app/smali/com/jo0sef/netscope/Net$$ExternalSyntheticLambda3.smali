.class public final synthetic Lcom/jo0sef/netscope/Net$$ExternalSyntheticLambda3;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lcom/jo0sef/netscope/Net$Listener;

.field public final synthetic f$1:Landroid/content/Context;

.field public final synthetic f$2:Lcom/jo0sef/netscope/Net$Bonjour;


# direct methods
.method public synthetic constructor <init>(Lcom/jo0sef/netscope/Net$Listener;Landroid/content/Context;Lcom/jo0sef/netscope/Net$Bonjour;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/jo0sef/netscope/Net$$ExternalSyntheticLambda3;->f$0:Lcom/jo0sef/netscope/Net$Listener;

    iput-object p2, p0, Lcom/jo0sef/netscope/Net$$ExternalSyntheticLambda3;->f$1:Landroid/content/Context;

    iput-object p3, p0, Lcom/jo0sef/netscope/Net$$ExternalSyntheticLambda3;->f$2:Lcom/jo0sef/netscope/Net$Bonjour;

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 3

    iget-object v0, p0, Lcom/jo0sef/netscope/Net$$ExternalSyntheticLambda3;->f$0:Lcom/jo0sef/netscope/Net$Listener;

    iget-object v1, p0, Lcom/jo0sef/netscope/Net$$ExternalSyntheticLambda3;->f$1:Landroid/content/Context;

    iget-object v2, p0, Lcom/jo0sef/netscope/Net$$ExternalSyntheticLambda3;->f$2:Lcom/jo0sef/netscope/Net$Bonjour;

    invoke-static {v0, v1, v2}, Lcom/jo0sef/netscope/Net;->lambda$scan$5(Lcom/jo0sef/netscope/Net$Listener;Landroid/content/Context;Lcom/jo0sef/netscope/Net$Bonjour;)V

    return-void
.end method
