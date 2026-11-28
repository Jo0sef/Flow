.class public final synthetic Lcom/jo0sef/flow/Engine$2$$ExternalSyntheticLambda1;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Landroid/webkit/ValueCallback;


# instance fields
.field public final synthetic f$0:Landroid/webkit/ValueCallback;

.field public final synthetic f$1:Landroid/webkit/WebView;


# direct methods
.method public synthetic constructor <init>(Landroid/webkit/ValueCallback;Landroid/webkit/WebView;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/jo0sef/flow/Engine$2$$ExternalSyntheticLambda1;->f$0:Landroid/webkit/ValueCallback;

    iput-object p2, p0, Lcom/jo0sef/flow/Engine$2$$ExternalSyntheticLambda1;->f$1:Landroid/webkit/WebView;

    return-void
.end method


# virtual methods
.method public final onReceiveValue(Ljava/lang/Object;)V
    .locals 2

    iget-object v0, p0, Lcom/jo0sef/flow/Engine$2$$ExternalSyntheticLambda1;->f$0:Landroid/webkit/ValueCallback;

    iget-object v1, p0, Lcom/jo0sef/flow/Engine$2$$ExternalSyntheticLambda1;->f$1:Landroid/webkit/WebView;

    check-cast p1, Ljava/lang/String;

    invoke-static {v0, v1, p1}, Lcom/jo0sef/flow/Engine$2;->lambda$onPageFinished$0(Landroid/webkit/ValueCallback;Landroid/webkit/WebView;Ljava/lang/String;)V

    return-void
.end method
