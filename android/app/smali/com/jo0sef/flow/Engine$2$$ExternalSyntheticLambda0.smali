.class public final synthetic Lcom/jo0sef/flow/Engine$2$$ExternalSyntheticLambda0;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Landroid/webkit/ValueCallback;


# instance fields
.field public final synthetic f$0:Ljava/lang/String;

.field public final synthetic f$1:Landroid/webkit/WebView;

.field public final synthetic f$2:Landroid/webkit/ValueCallback;


# direct methods
.method public synthetic constructor <init>(Ljava/lang/String;Landroid/webkit/WebView;Landroid/webkit/ValueCallback;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/jo0sef/flow/Engine$2$$ExternalSyntheticLambda0;->f$0:Ljava/lang/String;

    iput-object p2, p0, Lcom/jo0sef/flow/Engine$2$$ExternalSyntheticLambda0;->f$1:Landroid/webkit/WebView;

    iput-object p3, p0, Lcom/jo0sef/flow/Engine$2$$ExternalSyntheticLambda0;->f$2:Landroid/webkit/ValueCallback;

    return-void
.end method


# virtual methods
.method public final onReceiveValue(Ljava/lang/Object;)V
    .locals 3

    iget-object v0, p0, Lcom/jo0sef/flow/Engine$2$$ExternalSyntheticLambda0;->f$0:Ljava/lang/String;

    iget-object v1, p0, Lcom/jo0sef/flow/Engine$2$$ExternalSyntheticLambda0;->f$1:Landroid/webkit/WebView;

    iget-object v2, p0, Lcom/jo0sef/flow/Engine$2$$ExternalSyntheticLambda0;->f$2:Landroid/webkit/ValueCallback;

    check-cast p1, Ljava/lang/String;

    invoke-static {v0, v1, v2, p1}, Lcom/jo0sef/flow/Engine$2;->lambda$onPageFinished$1(Ljava/lang/String;Landroid/webkit/WebView;Landroid/webkit/ValueCallback;Ljava/lang/String;)V

    return-void
.end method
