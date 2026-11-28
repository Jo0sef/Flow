.class Lcom/jo0sef/flow/PlayService$1;
.super Landroid/media/session/MediaSession$Callback;
.source "PlayService.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/jo0sef/flow/PlayService;->onStartCommand(Landroid/content/Intent;II)I
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/jo0sef/flow/PlayService;


# direct methods
.method constructor <init>(Lcom/jo0sef/flow/PlayService;)V
    .locals 0

    .line 37
    iput-object p1, p0, Lcom/jo0sef/flow/PlayService$1;->this$0:Lcom/jo0sef/flow/PlayService;

    invoke-direct {p0}, Landroid/media/session/MediaSession$Callback;-><init>()V

    return-void
.end method


# virtual methods
.method public onFastForward()V
    .locals 1

    const/16 v0, 0x2710

    .line 42
    invoke-static {v0}, Lcom/jo0sef/flow/Player;->skip(I)V

    return-void
.end method

.method public onPause()V
    .locals 1

    .line 39
    invoke-static {}, Lcom/jo0sef/flow/Player;->playing()Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-static {}, Lcom/jo0sef/flow/Player;->toggle()V

    :cond_0
    return-void
.end method

.method public onPlay()V
    .locals 1

    .line 38
    invoke-static {}, Lcom/jo0sef/flow/Player;->playing()Z

    move-result v0

    if-nez v0, :cond_0

    invoke-static {}, Lcom/jo0sef/flow/Player;->toggle()V

    :cond_0
    return-void
.end method

.method public onRewind()V
    .locals 1

    const/16 v0, -0x2710

    .line 43
    invoke-static {v0}, Lcom/jo0sef/flow/Player;->skip(I)V

    return-void
.end method

.method public onSeekTo(J)V
    .locals 0

    long-to-int p1, p1

    .line 40
    invoke-static {p1}, Lcom/jo0sef/flow/Player;->seek(I)V

    return-void
.end method

.method public onStop()V
    .locals 0

    .line 41
    invoke-static {}, Lcom/jo0sef/flow/Player;->stop()V

    return-void
.end method
