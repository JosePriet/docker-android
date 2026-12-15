.class Lfr/testudo/spacecorsair/mod/ModGameQueue$4;
.super Ljava/lang/Object;
.source "ModGameQueue.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lfr/testudo/spacecorsair/mod/ModGameQueue;->enqueue(Ljava/util/concurrent/Callable;Lfr/testudo/spacecorsair/mod/ModGameQueue$Reply;Lfr/testudo/spacecorsair/mod/ModGameQueue$Dispatch;)Lfr/testudo/spacecorsair/mod/ModGameQueue$Job;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$j:Lfr/testudo/spacecorsair/mod/ModGameQueue$Job;

.field final synthetic val$reply:Lfr/testudo/spacecorsair/mod/ModGameQueue$Reply;


# direct methods
.method constructor <init>(Lfr/testudo/spacecorsair/mod/ModGameQueue$Job;Lfr/testudo/spacecorsair/mod/ModGameQueue$Reply;)V
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .prologue
    .line 87
    iput-object p1, p0, Lfr/testudo/spacecorsair/mod/ModGameQueue$4;->val$j:Lfr/testudo/spacecorsair/mod/ModGameQueue$Job;

    iput-object p2, p0, Lfr/testudo/spacecorsair/mod/ModGameQueue$4;->val$reply:Lfr/testudo/spacecorsair/mod/ModGameQueue$Reply;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 4

    .prologue
    .line 90
    const-class v1, Lfr/testudo/spacecorsair/mod/ModGameQueue;

    monitor-enter v1

    .line 91
    :try_start_3
    # getter for: Lfr/testudo/spacecorsair/mod/ModGameQueue;->active:Lfr/testudo/spacecorsair/mod/ModGameQueue$Job;
    invoke-static {}, Lfr/testudo/spacecorsair/mod/ModGameQueue;->access$100()Lfr/testudo/spacecorsair/mod/ModGameQueue$Job;

    move-result-object v0

    iget-object v2, p0, Lfr/testudo/spacecorsair/mod/ModGameQueue$4;->val$j:Lfr/testudo/spacecorsair/mod/ModGameQueue$Job;

    if-eq v0, v2, :cond_d

    monitor-exit v1

    .line 98
    :cond_c
    :goto_c
    return-void

    .line 92
    :cond_d
    iget-object v0, p0, Lfr/testudo/spacecorsair/mod/ModGameQueue$4;->val$j:Lfr/testudo/spacecorsair/mod/ModGameQueue$Job;

    iget-boolean v0, v0, Lfr/testudo/spacecorsair/mod/ModGameQueue$Job;->claimed:Z

    .line 93
    if-nez v0, :cond_17

    const/4 v2, 0x0

    # setter for: Lfr/testudo/spacecorsair/mod/ModGameQueue;->active:Lfr/testudo/spacecorsair/mod/ModGameQueue$Job;
    invoke-static {v2}, Lfr/testudo/spacecorsair/mod/ModGameQueue;->access$102(Lfr/testudo/spacecorsair/mod/ModGameQueue$Job;)Lfr/testudo/spacecorsair/mod/ModGameQueue$Job;

    .line 94
    :cond_17
    monitor-exit v1
    :try_end_18
    .catchall {:try_start_3 .. :try_end_18} :catchall_26

    .line 97
    iget-object v1, p0, Lfr/testudo/spacecorsair/mod/ModGameQueue$4;->val$reply:Lfr/testudo/spacecorsair/mod/ModGameQueue$Reply;

    invoke-virtual {v1}, Lfr/testudo/spacecorsair/mod/ModGameQueue$Reply;->canDeliver()Z

    move-result v1

    if-eqz v1, :cond_c

    iget-object v1, p0, Lfr/testudo/spacecorsair/mod/ModGameQueue$4;->val$reply:Lfr/testudo/spacecorsair/mod/ModGameQueue$Reply;

    invoke-virtual {v1, v0}, Lfr/testudo/spacecorsair/mod/ModGameQueue$Reply;->notice(Z)V

    goto :goto_c

    .line 94
    :catchall_26
    move-exception v0

    :try_start_27
    monitor-exit v1
    :try_end_28
    .catchall {:try_start_27 .. :try_end_28} :catchall_26

    throw v0
.end method
