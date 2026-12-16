.class Lfr/testudo/spacecorsair/mod/ModNet$Turn$2;
.super Ljava/lang/Object;
.source "ModNet.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lfr/testudo/spacecorsair/mod/ModNet$Turn;->onData([BI)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lfr/testudo/spacecorsair/mod/ModNet$Turn;

.field final synthetic val$peer:Ljava/net/InetSocketAddress;


# direct methods
.method constructor <init>(Lfr/testudo/spacecorsair/mod/ModNet$Turn;Ljava/net/InetSocketAddress;)V
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .prologue
    .line 370
    iput-object p1, p0, Lfr/testudo/spacecorsair/mod/ModNet$Turn$2;->this$0:Lfr/testudo/spacecorsair/mod/ModNet$Turn;

    iput-object p2, p0, Lfr/testudo/spacecorsair/mod/ModNet$Turn$2;->val$peer:Ljava/net/InetSocketAddress;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 5

    .prologue
    .line 372
    :try_start_0
    iget-object v0, p0, Lfr/testudo/spacecorsair/mod/ModNet$Turn$2;->this$0:Lfr/testudo/spacecorsair/mod/ModNet$Turn;

    iget-object v1, p0, Lfr/testudo/spacecorsair/mod/ModNet$Turn$2;->val$peer:Ljava/net/InetSocketAddress;

    invoke-virtual {v0, v1}, Lfr/testudo/spacecorsair/mod/ModNet$Turn;->bind(Ljava/net/InetSocketAddress;)V
    :try_end_7
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_7} :catch_1e
    .catchall {:try_start_0 .. :try_end_7} :catchall_3b

    .line 373
    iget-object v1, p0, Lfr/testudo/spacecorsair/mod/ModNet$Turn$2;->this$0:Lfr/testudo/spacecorsair/mod/ModNet$Turn;

    monitor-enter v1

    :try_start_a
    iget-object v0, p0, Lfr/testudo/spacecorsair/mod/ModNet$Turn$2;->this$0:Lfr/testudo/spacecorsair/mod/ModNet$Turn;

    # getter for: Lfr/testudo/spacecorsair/mod/ModNet$Turn;->binding:Ljava/util/HashSet;
    invoke-static {v0}, Lfr/testudo/spacecorsair/mod/ModNet$Turn;->access$700(Lfr/testudo/spacecorsair/mod/ModNet$Turn;)Ljava/util/HashSet;

    move-result-object v0

    iget-object v2, p0, Lfr/testudo/spacecorsair/mod/ModNet$Turn$2;->val$peer:Ljava/net/InetSocketAddress;

    invoke-static {v2}, Lfr/testudo/spacecorsair/mod/ModNet;->show(Ljava/net/InetSocketAddress;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/util/HashSet;->remove(Ljava/lang/Object;)Z

    monitor-exit v1

    .line 374
    :goto_1a
    return-void

    .line 373
    :catchall_1b
    move-exception v0

    monitor-exit v1
    :try_end_1d
    .catchall {:try_start_a .. :try_end_1d} :catchall_1b

    throw v0

    .line 372
    :catch_1e
    move-exception v0

    :try_start_1f
    const-string v1, "ModNet.turn.bind"

    invoke-static {v1, v0}, Lfr/testudo/spacecorsair/mod/ModFault;->log(Ljava/lang/String;Ljava/lang/Throwable;)V
    :try_end_24
    .catchall {:try_start_1f .. :try_end_24} :catchall_3b

    .line 373
    iget-object v1, p0, Lfr/testudo/spacecorsair/mod/ModNet$Turn$2;->this$0:Lfr/testudo/spacecorsair/mod/ModNet$Turn;

    monitor-enter v1

    :try_start_27
    iget-object v0, p0, Lfr/testudo/spacecorsair/mod/ModNet$Turn$2;->this$0:Lfr/testudo/spacecorsair/mod/ModNet$Turn;

    # getter for: Lfr/testudo/spacecorsair/mod/ModNet$Turn;->binding:Ljava/util/HashSet;
    invoke-static {v0}, Lfr/testudo/spacecorsair/mod/ModNet$Turn;->access$700(Lfr/testudo/spacecorsair/mod/ModNet$Turn;)Ljava/util/HashSet;

    move-result-object v0

    iget-object v2, p0, Lfr/testudo/spacecorsair/mod/ModNet$Turn$2;->val$peer:Ljava/net/InetSocketAddress;

    invoke-static {v2}, Lfr/testudo/spacecorsair/mod/ModNet;->show(Ljava/net/InetSocketAddress;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/util/HashSet;->remove(Ljava/lang/Object;)Z

    monitor-exit v1

    goto :goto_1a

    :catchall_38
    move-exception v0

    monitor-exit v1
    :try_end_3a
    .catchall {:try_start_27 .. :try_end_3a} :catchall_38

    throw v0

    :catchall_3b
    move-exception v0

    iget-object v1, p0, Lfr/testudo/spacecorsair/mod/ModNet$Turn$2;->this$0:Lfr/testudo/spacecorsair/mod/ModNet$Turn;

    monitor-enter v1

    :try_start_3f
    iget-object v2, p0, Lfr/testudo/spacecorsair/mod/ModNet$Turn$2;->this$0:Lfr/testudo/spacecorsair/mod/ModNet$Turn;

    # getter for: Lfr/testudo/spacecorsair/mod/ModNet$Turn;->binding:Ljava/util/HashSet;
    invoke-static {v2}, Lfr/testudo/spacecorsair/mod/ModNet$Turn;->access$700(Lfr/testudo/spacecorsair/mod/ModNet$Turn;)Ljava/util/HashSet;

    move-result-object v2

    iget-object v3, p0, Lfr/testudo/spacecorsair/mod/ModNet$Turn$2;->val$peer:Ljava/net/InetSocketAddress;

    invoke-static {v3}, Lfr/testudo/spacecorsair/mod/ModNet;->show(Ljava/net/InetSocketAddress;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/util/HashSet;->remove(Ljava/lang/Object;)Z

    monitor-exit v1
    :try_end_4f
    .catchall {:try_start_3f .. :try_end_4f} :catchall_50

    throw v0

    :catchall_50
    move-exception v0

    :try_start_51
    monitor-exit v1
    :try_end_52
    .catchall {:try_start_51 .. :try_end_52} :catchall_50

    throw v0
.end method
