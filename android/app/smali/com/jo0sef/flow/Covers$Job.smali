.class Lcom/jo0sef/flow/Covers$Job;
.super Ljava/lang/Object;
.source "Covers.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/jo0sef/flow/Covers;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x8
    name = "Job"
.end annotation


# instance fields
.field volatile cancel:Z

.field volatile current:Ljava/lang/String;

.field volatile done:I

.field volatile found:I

.field volatile total:I


# direct methods
.method constructor <init>()V
    .locals 1

    .line 67
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const-string v0, ""

    iput-object v0, p0, Lcom/jo0sef/flow/Covers$Job;->current:Ljava/lang/String;

    return-void
.end method
