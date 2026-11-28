.class public final synthetic Lcom/jo0sef/flow/Mgr$$ExternalSyntheticLambda7;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lcom/jo0sef/flow/Job;

.field public final synthetic f$1:Ljava/util/concurrent/atomic/AtomicInteger;

.field public final synthetic f$2:Ljava/util/concurrent/atomic/AtomicLong;

.field public final synthetic f$3:J

.field public final synthetic f$4:J

.field public final synthetic f$5:Ljava/nio/channels/FileChannel;

.field public final synthetic f$6:Ljava/lang/Object;

.field public final synthetic f$7:[Ljava/lang/Exception;

.field public final synthetic f$8:Ljava/util/concurrent/atomic/AtomicInteger;


# direct methods
.method public synthetic constructor <init>(Lcom/jo0sef/flow/Job;Ljava/util/concurrent/atomic/AtomicInteger;Ljava/util/concurrent/atomic/AtomicLong;JJLjava/nio/channels/FileChannel;Ljava/lang/Object;[Ljava/lang/Exception;Ljava/util/concurrent/atomic/AtomicInteger;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/jo0sef/flow/Mgr$$ExternalSyntheticLambda7;->f$0:Lcom/jo0sef/flow/Job;

    iput-object p2, p0, Lcom/jo0sef/flow/Mgr$$ExternalSyntheticLambda7;->f$1:Ljava/util/concurrent/atomic/AtomicInteger;

    iput-object p3, p0, Lcom/jo0sef/flow/Mgr$$ExternalSyntheticLambda7;->f$2:Ljava/util/concurrent/atomic/AtomicLong;

    iput-wide p4, p0, Lcom/jo0sef/flow/Mgr$$ExternalSyntheticLambda7;->f$3:J

    iput-wide p6, p0, Lcom/jo0sef/flow/Mgr$$ExternalSyntheticLambda7;->f$4:J

    iput-object p8, p0, Lcom/jo0sef/flow/Mgr$$ExternalSyntheticLambda7;->f$5:Ljava/nio/channels/FileChannel;

    iput-object p9, p0, Lcom/jo0sef/flow/Mgr$$ExternalSyntheticLambda7;->f$6:Ljava/lang/Object;

    iput-object p10, p0, Lcom/jo0sef/flow/Mgr$$ExternalSyntheticLambda7;->f$7:[Ljava/lang/Exception;

    iput-object p11, p0, Lcom/jo0sef/flow/Mgr$$ExternalSyntheticLambda7;->f$8:Ljava/util/concurrent/atomic/AtomicInteger;

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 11

    iget-object v0, p0, Lcom/jo0sef/flow/Mgr$$ExternalSyntheticLambda7;->f$0:Lcom/jo0sef/flow/Job;

    iget-object v1, p0, Lcom/jo0sef/flow/Mgr$$ExternalSyntheticLambda7;->f$1:Ljava/util/concurrent/atomic/AtomicInteger;

    iget-object v2, p0, Lcom/jo0sef/flow/Mgr$$ExternalSyntheticLambda7;->f$2:Ljava/util/concurrent/atomic/AtomicLong;

    iget-wide v3, p0, Lcom/jo0sef/flow/Mgr$$ExternalSyntheticLambda7;->f$3:J

    iget-wide v5, p0, Lcom/jo0sef/flow/Mgr$$ExternalSyntheticLambda7;->f$4:J

    iget-object v7, p0, Lcom/jo0sef/flow/Mgr$$ExternalSyntheticLambda7;->f$5:Ljava/nio/channels/FileChannel;

    iget-object v8, p0, Lcom/jo0sef/flow/Mgr$$ExternalSyntheticLambda7;->f$6:Ljava/lang/Object;

    iget-object v9, p0, Lcom/jo0sef/flow/Mgr$$ExternalSyntheticLambda7;->f$7:[Ljava/lang/Exception;

    iget-object v10, p0, Lcom/jo0sef/flow/Mgr$$ExternalSyntheticLambda7;->f$8:Ljava/util/concurrent/atomic/AtomicInteger;

    invoke-static/range {v0 .. v10}, Lcom/jo0sef/flow/Mgr;->lambda$transfer$9(Lcom/jo0sef/flow/Job;Ljava/util/concurrent/atomic/AtomicInteger;Ljava/util/concurrent/atomic/AtomicLong;JJLjava/nio/channels/FileChannel;Ljava/lang/Object;[Ljava/lang/Exception;Ljava/util/concurrent/atomic/AtomicInteger;)V

    return-void
.end method
