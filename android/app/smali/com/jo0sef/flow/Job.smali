.class final Lcom/jo0sef/flow/Job;
.super Ljava/lang/Object;
.source "Dl.java"


# instance fields
.field a:Lcom/jo0sef/flow/Job;

.field volatile cancel:Z

.field chunk:J

.field date:J

.field err:Ljava/lang/String;

.field extractAudio:Z

.field fmt:Lorg/json/JSONObject;

.field volatile got:J

.field headers:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field hidden:Z

.field id:Ljava/lang/String;

.field knownSize:J

.field lastGot:J

.field name:Ljava/lang/String;

.field note:Ljava/lang/String;

.field parent:Lcom/jo0sef/flow/Job;

.field path:Ljava/lang/String;

.field volatile speed:D

.field volatile state:I

.field thumb:Ljava/lang/String;

.field title:Ljava/lang/String;

.field total:J

.field url:Ljava/lang/String;

.field v:Lcom/jo0sef/flow/Job;


# direct methods
.method constructor <init>()V
    .locals 1

    .line 36
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 37
    invoke-static {}, Ljava/util/UUID;->randomUUID()Ljava/util/UUID;

    move-result-object v0

    invoke-virtual {v0}, Ljava/util/UUID;->toString()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/jo0sef/flow/Job;->id:Ljava/lang/String;

    .line 39
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iput-object v0, p0, Lcom/jo0sef/flow/Job;->headers:Ljava/util/Map;

    return-void
.end method


# virtual methods
.method progress()J
    .locals 4

    .line 45
    iget-object v0, p0, Lcom/jo0sef/flow/Job;->v:Lcom/jo0sef/flow/Job;

    if-eqz v0, :cond_0

    iget-wide v0, v0, Lcom/jo0sef/flow/Job;->got:J

    iget-object v2, p0, Lcom/jo0sef/flow/Job;->a:Lcom/jo0sef/flow/Job;

    iget-wide v2, v2, Lcom/jo0sef/flow/Job;->got:J

    add-long/2addr v0, v2

    goto :goto_0

    :cond_0
    iget-wide v0, p0, Lcom/jo0sef/flow/Job;->got:J

    :goto_0
    return-wide v0
.end method

.method size()J
    .locals 7

    .line 46
    iget-object v0, p0, Lcom/jo0sef/flow/Job;->v:Lcom/jo0sef/flow/Job;

    const-wide/16 v1, 0x0

    if-eqz v0, :cond_2

    iget-wide v3, v0, Lcom/jo0sef/flow/Job;->total:J

    cmp-long v5, v3, v1

    if-lez v5, :cond_0

    goto :goto_0

    :cond_0
    iget-wide v3, v0, Lcom/jo0sef/flow/Job;->knownSize:J

    :goto_0
    iget-object v0, p0, Lcom/jo0sef/flow/Job;->a:Lcom/jo0sef/flow/Job;

    iget-wide v5, v0, Lcom/jo0sef/flow/Job;->total:J

    cmp-long v1, v5, v1

    if-lez v1, :cond_1

    goto :goto_1

    :cond_1
    iget-wide v5, v0, Lcom/jo0sef/flow/Job;->knownSize:J

    :goto_1
    add-long/2addr v3, v5

    goto :goto_2

    :cond_2
    iget-wide v3, p0, Lcom/jo0sef/flow/Job;->total:J

    cmp-long v0, v3, v1

    if-lez v0, :cond_3

    goto :goto_2

    :cond_3
    iget-wide v3, p0, Lcom/jo0sef/flow/Job;->knownSize:J

    :goto_2
    return-wide v3
.end method
