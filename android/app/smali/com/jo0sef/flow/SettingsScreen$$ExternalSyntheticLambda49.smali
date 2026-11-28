.class public final synthetic Lcom/jo0sef/flow/SettingsScreen$$ExternalSyntheticLambda49;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lcom/jo0sef/flow/SettingsScreen;

.field public final synthetic f$1:I


# direct methods
.method public synthetic constructor <init>(Lcom/jo0sef/flow/SettingsScreen;I)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/jo0sef/flow/SettingsScreen$$ExternalSyntheticLambda49;->f$0:Lcom/jo0sef/flow/SettingsScreen;

    iput p2, p0, Lcom/jo0sef/flow/SettingsScreen$$ExternalSyntheticLambda49;->f$1:I

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 2

    iget-object v0, p0, Lcom/jo0sef/flow/SettingsScreen$$ExternalSyntheticLambda49;->f$0:Lcom/jo0sef/flow/SettingsScreen;

    iget v1, p0, Lcom/jo0sef/flow/SettingsScreen$$ExternalSyntheticLambda49;->f$1:I

    invoke-virtual {v0, v1}, Lcom/jo0sef/flow/SettingsScreen;->lambda$fileSettings$49$com-jo0sef-flow-SettingsScreen(I)V

    return-void
.end method
