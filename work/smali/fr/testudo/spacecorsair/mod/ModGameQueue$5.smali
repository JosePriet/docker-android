.class Lfr/testudo/spacecorsair/mod/ModGameQueue$5;
.super Ljava/lang/Object;
.source "ModGameQueue.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lfr/testudo/spacecorsair/mod/ModGameQueue;->execute(Lfr/testudo/spacecorsair/mod/ModGameQueue$Job;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$j:Lfr/testudo/spacecorsair/mod/ModGameQueue$Job;

.field final synthetic val$message:Ljava/lang/String;


# direct methods
.method constructor <init>(Lfr/testudo/spacecorsair/mod/ModGameQueue$Job;Ljava/lang/String;)V
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .prologue
    .line 110
    iput-object p1, p0, Lfr/testudo/spacecorsair/mod/ModGameQueue$5;->val$j:Lfr/testudo/spacecorsair/mod/ModGameQueue$Job;

    iput-object p2, p0, Lfr/testudo/spacecorsair/mod/ModGameQueue$5;->val$message:Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 4

    .prologue
    .line 112
    const-class v1, Lfr/testudo/spacecorsair/mod/ModGameQueue;

    monitor-enter v1

    .line 113
    :try_start_3
    # getter for: Lfr/testudo/spacecorsair/mod/ModGameQueue;->active:Lfr/testudo/spacecorsair/mod/ModGameQueue$Job;
    invoke-static {}, Lfr/testudo/spacecorsair/mod/ModGameQueue;->access$100()Lfr/testudo/spacecorsair/mod/ModGameQueue$Job;

    move-result-object v0

    iget-object v2, p0, Lfr/testudo/spacecorsair/mod/ModGameQueue$5;->val$j:Lfr/testudo/spacecorsair/mod/ModGameQueue$Job;

    if-eq v0, v2, :cond_d

    monitor-exit v1

    .line 117
    :cond_c
    :goto_c
    return-void

    .line 114
    :cond_d
    const/4 v0, 0x0

    # setter for: Lfr/testudo/spacecorsair/mod/ModGameQueue;->active:Lfr/testudo/spacecorsair/mod/ModGameQueue$Job;
    invoke-static {v0}, Lfr/testudo/spacecorsair/mod/ModGameQueue;->access$102(Lfr/testudo/spacecorsair/mod/ModGameQueue$Job;)Lfr/testudo/spacecorsair/mod/ModGameQueue$Job;

    .line 115
    monitor-exit v1
    :try_end_12
    .catchall {:try_start_3 .. :try_end_12} :catchall_30

    .line 116
    iget-object v0, p0, Lfr/testudo/spacecorsair/mod/ModGameQueue$5;->val$j:Lfr/testudo/spacecorsair/mod/ModGameQueue$Job;

    iget-object v0, v0, Lfr/testudo/spacecorsair/mod/ModGameQueue$Job;->reply:Lfr/testudo/spacecorsair/mod/ModGameQueue$Reply;

    iget-object v0, v0, Lfr/testudo/spacecorsair/mod/ModGameQueue$Reply;->activity:Landroid/app/Activity;

    if-eqz v0, :cond_26

    iget-object v0, p0, Lfr/testudo/spacecorsair/mod/ModGameQueue$5;->val$j:Lfr/testudo/spacecorsair/mod/ModGameQueue$Job;

    iget-object v0, v0, Lfr/testudo/spacecorsair/mod/ModGameQueue$Job;->reply:Lfr/testudo/spacecorsair/mod/ModGameQueue$Reply;

    iget-object v0, v0, Lfr/testudo/spacecorsair/mod/ModGameQueue$Reply;->activity:Landroid/app/Activity;

    invoke-virtual {v0}, Landroid/app/Activity;->isFinishing()Z

    move-result v0

    if-nez v0, :cond_c

    :cond_26
    iget-object v0, p0, Lfr/testudo/spacecorsair/mod/ModGameQueue$5;->val$j:Lfr/testudo/spacecorsair/mod/ModGameQueue$Job;

    iget-object v0, v0, Lfr/testudo/spacecorsair/mod/ModGameQueue$Job;->reply:Lfr/testudo/spacecorsair/mod/ModGameQueue$Reply;

    iget-object v1, p0, Lfr/testudo/spacecorsair/mod/ModGameQueue$5;->val$message:Ljava/lang/String;

    invoke-virtual {v0, v1}, Lfr/testudo/spacecorsair/mod/ModGameQueue$Reply;->done(Ljava/lang/String;)V

    goto :goto_c

    .line 115
    :catchall_30
    move-exception v0

    :try_start_31
    monitor-exit v1
    :try_end_32
    .catchall {:try_start_31 .. :try_end_32} :catchall_30

    throw v0
.end method
