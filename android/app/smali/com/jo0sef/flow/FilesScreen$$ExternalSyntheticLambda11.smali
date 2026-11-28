.class public final synthetic Lcom/jo0sef/flow/FilesScreen$$ExternalSyntheticLambda11;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/util/Comparator;


# instance fields
.field public final synthetic f$0:Ljava/util/Set;

.field public final synthetic f$1:Z

.field public final synthetic f$2:I

.field public final synthetic f$3:Ljava/util/Map;


# direct methods
.method public synthetic constructor <init>(Ljava/util/Set;ZILjava/util/Map;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/jo0sef/flow/FilesScreen$$ExternalSyntheticLambda11;->f$0:Ljava/util/Set;

    iput-boolean p2, p0, Lcom/jo0sef/flow/FilesScreen$$ExternalSyntheticLambda11;->f$1:Z

    iput p3, p0, Lcom/jo0sef/flow/FilesScreen$$ExternalSyntheticLambda11;->f$2:I

    iput-object p4, p0, Lcom/jo0sef/flow/FilesScreen$$ExternalSyntheticLambda11;->f$3:Ljava/util/Map;

    return-void
.end method


# virtual methods
.method public final compare(Ljava/lang/Object;Ljava/lang/Object;)I
    .locals 6

    iget-object v0, p0, Lcom/jo0sef/flow/FilesScreen$$ExternalSyntheticLambda11;->f$0:Ljava/util/Set;

    iget-boolean v1, p0, Lcom/jo0sef/flow/FilesScreen$$ExternalSyntheticLambda11;->f$1:Z

    iget v2, p0, Lcom/jo0sef/flow/FilesScreen$$ExternalSyntheticLambda11;->f$2:I

    iget-object v3, p0, Lcom/jo0sef/flow/FilesScreen$$ExternalSyntheticLambda11;->f$3:Ljava/util/Map;

    move-object v4, p1

    check-cast v4, Ljava/io/File;

    move-object v5, p2

    check-cast v5, Ljava/io/File;

    invoke-static/range {v0 .. v5}, Lcom/jo0sef/flow/FilesScreen;->lambda$reload$12(Ljava/util/Set;ZILjava/util/Map;Ljava/io/File;Ljava/io/File;)I

    move-result p1

    return p1
.end method
