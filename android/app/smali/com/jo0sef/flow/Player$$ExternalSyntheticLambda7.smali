.class public final synthetic Lcom/jo0sef/flow/Player$$ExternalSyntheticLambda7;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/util/Comparator;


# instance fields
.field public final synthetic f$0:Ljava/util/Set;

.field public final synthetic f$1:I

.field public final synthetic f$2:Ljava/util/Map;


# direct methods
.method public synthetic constructor <init>(Ljava/util/Set;ILjava/util/Map;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/jo0sef/flow/Player$$ExternalSyntheticLambda7;->f$0:Ljava/util/Set;

    iput p2, p0, Lcom/jo0sef/flow/Player$$ExternalSyntheticLambda7;->f$1:I

    iput-object p3, p0, Lcom/jo0sef/flow/Player$$ExternalSyntheticLambda7;->f$2:Ljava/util/Map;

    return-void
.end method


# virtual methods
.method public final compare(Ljava/lang/Object;Ljava/lang/Object;)I
    .locals 3

    iget-object v0, p0, Lcom/jo0sef/flow/Player$$ExternalSyntheticLambda7;->f$0:Ljava/util/Set;

    iget v1, p0, Lcom/jo0sef/flow/Player$$ExternalSyntheticLambda7;->f$1:I

    iget-object v2, p0, Lcom/jo0sef/flow/Player$$ExternalSyntheticLambda7;->f$2:Ljava/util/Map;

    check-cast p1, Ljava/io/File;

    check-cast p2, Ljava/io/File;

    invoke-static {v0, v1, v2, p1, p2}, Lcom/jo0sef/flow/Player;->lambda$nextOf$9(Ljava/util/Set;ILjava/util/Map;Ljava/io/File;Ljava/io/File;)I

    move-result p1

    return p1
.end method
