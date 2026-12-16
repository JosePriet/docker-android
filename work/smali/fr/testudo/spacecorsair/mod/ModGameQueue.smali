.class final Lfr/testudo/spacecorsair/mod/ModGameQueue;
.super Ljava/lang/Object;
.source "ModGameQueue.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lfr/testudo/spacecorsair/mod/ModGameQueue$Job;,
        Lfr/testudo/spacecorsair/mod/ModGameQueue$Reply;,
        Lfr/testudo/spacecorsair/mod/ModGameQueue$Dispatch;
    }
.end annotation


# static fields
.field private static active:Lfr/testudo/spacecorsair/mod/ModGameQueue$Job;


# direct methods
.method private constructor <init>()V
    .registers 1

    .prologue
    .line 13
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static synthetic access$000(Lfr/testudo/spacecorsair/mod/ModGameQueue$Job;)V
    .registers 1

    .prologue
    .line 12
    invoke-static {p0}, Lfr/testudo/spacecorsair/mod/ModGameQueue;->execute(Lfr/testudo/spacecorsair/mod/ModGameQueue$Job;)V

    return-void
.end method

.method static synthetic access$100()Lfr/testudo/spacecorsair/mod/ModGameQueue$Job;
    .registers 1

    .prologue
    .line 12
    sget-object v0, Lfr/testudo/spacecorsair/mod/ModGameQueue;->active:Lfr/testudo/spacecorsair/mod/ModGameQueue$Job;

    return-object v0
.end method

.method static synthetic access$102(Lfr/testudo/spacecorsair/mod/ModGameQueue$Job;)Lfr/testudo/spacecorsair/mod/ModGameQueue$Job;
    .registers 1

    .prologue
    .line 12
    sput-object p0, Lfr/testudo/spacecorsair/mod/ModGameQueue;->active:Lfr/testudo/spacecorsair/mod/ModGameQueue$Job;

    return-object p0
.end method

.method static drain()V
    .registers 2

    .prologue
    .line 105
    const-class v1, Lfr/testudo/spacecorsair/mod/ModGameQueue;

    monitor-enter v1

    :try_start_3
    sget-object v0, Lfr/testudo/spacecorsair/mod/ModGameQueue;->active:Lfr/testudo/spacecorsair/mod/ModGameQueue$Job;

    monitor-exit v1
    :try_end_6
    .catchall {:try_start_3 .. :try_end_6} :catchall_c

    .line 106
    if-eqz v0, :cond_b

    invoke-static {v0}, Lfr/testudo/spacecorsair/mod/ModGameQueue;->execute(Lfr/testudo/spacecorsair/mod/ModGameQueue$Job;)V

    .line 107
    :cond_b
    return-void

    .line 105
    :catchall_c
    move-exception v0

    :try_start_d
    monitor-exit v1
    :try_end_e
    .catchall {:try_start_d .. :try_end_e} :catchall_c

    throw v0
.end method

.method static enqueue(Ljava/util/concurrent/Callable;Lfr/testudo/spacecorsair/mod/ModGameQueue$Reply;Lfr/testudo/spacecorsair/mod/ModGameQueue$Dispatch;)Lfr/testudo/spacecorsair/mod/ModGameQueue$Job;
    .registers 7
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/concurrent/Callable",
            "<",
            "Ljava/lang/String;",
            ">;",
            "Lfr/testudo/spacecorsair/mod/ModGameQueue$Reply;",
            "Lfr/testudo/spacecorsair/mod/ModGameQueue$Dispatch;",
            ")",
            "Lfr/testudo/spacecorsair/mod/ModGameQueue$Job;"
        }
    .end annotation

    .prologue
    .line 79
    new-instance v0, Lfr/testudo/spacecorsair/mod/ModGameQueue$Job;

    invoke-direct {v0, p0, p1, p2}, Lfr/testudo/spacecorsair/mod/ModGameQueue$Job;-><init>(Ljava/util/concurrent/Callable;Lfr/testudo/spacecorsair/mod/ModGameQueue$Reply;Lfr/testudo/spacecorsair/mod/ModGameQueue$Dispatch;)V

    .line 80
    const-class v1, Lfr/testudo/spacecorsair/mod/ModGameQueue;

    monitor-enter v1

    .line 81
    :try_start_8
    sget-object v2, Lfr/testudo/spacecorsair/mod/ModGameQueue;->active:Lfr/testudo/spacecorsair/mod/ModGameQueue$Job;

    if-eqz v2, :cond_19

    .line 82
    new-instance v0, Lfr/testudo/spacecorsair/mod/ModGameQueue$3;

    invoke-direct {v0, p1}, Lfr/testudo/spacecorsair/mod/ModGameQueue$3;-><init>(Lfr/testudo/spacecorsair/mod/ModGameQueue$Reply;)V

    const-wide/16 v2, 0x0

    invoke-interface {p2, v0, v2, v3}, Lfr/testudo/spacecorsair/mod/ModGameQueue$Dispatch;->post(Ljava/lang/Runnable;J)V

    .line 83
    const/4 v0, 0x0

    monitor-exit v1

    .line 100
    :goto_18
    return-object v0

    .line 85
    :cond_19
    sput-object v0, Lfr/testudo/spacecorsair/mod/ModGameQueue;->active:Lfr/testudo/spacecorsair/mod/ModGameQueue$Job;

    .line 86
    monitor-exit v1
    :try_end_1c
    .catchall {:try_start_8 .. :try_end_1c} :catchall_27

    .line 87
    new-instance v1, Lfr/testudo/spacecorsair/mod/ModGameQueue$4;

    invoke-direct {v1, v0, p1}, Lfr/testudo/spacecorsair/mod/ModGameQueue$4;-><init>(Lfr/testudo/spacecorsair/mod/ModGameQueue$Job;Lfr/testudo/spacecorsair/mod/ModGameQueue$Reply;)V

    const-wide/16 v2, 0x7d0

    invoke-interface {p2, v1, v2, v3}, Lfr/testudo/spacecorsair/mod/ModGameQueue$Dispatch;->post(Ljava/lang/Runnable;J)V

    goto :goto_18

    .line 86
    :catchall_27
    move-exception v0

    :try_start_28
    monitor-exit v1
    :try_end_29
    .catchall {:try_start_28 .. :try_end_29} :catchall_27

    throw v0
.end method

.method private static execute(Lfr/testudo/spacecorsair/mod/ModGameQueue$Job;)V
    .registers 7

    .prologue
    .line 110
    const-class v1, Lfr/testudo/spacecorsair/mod/ModGameQueue;

    monitor-enter v1

    .line 111
    :try_start_3
    sget-object v0, Lfr/testudo/spacecorsair/mod/ModGameQueue;->active:Lfr/testudo/spacecorsair/mod/ModGameQueue$Job;

    if-ne v0, p0, :cond_b

    iget-boolean v0, p0, Lfr/testudo/spacecorsair/mod/ModGameQueue$Job;->claimed:Z

    if-eqz v0, :cond_d

    :cond_b
    monitor-exit v1

    .line 127
    :goto_c
    return-void

    .line 112
    :cond_d
    const/4 v0, 0x1

    iput-boolean v0, p0, Lfr/testudo/spacecorsair/mod/ModGameQueue$Job;->claimed:Z

    .line 113
    monitor-exit v1
    :try_end_11
    .catchall {:try_start_3 .. :try_end_11} :catchall_26

    .line 115
    :try_start_11
    iget-object v0, p0, Lfr/testudo/spacecorsair/mod/ModGameQueue$Job;->work:Ljava/util/concurrent/Callable;

    invoke-interface {v0}, Ljava/util/concurrent/Callable;->call()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;
    :try_end_19
    .catch Ljava/lang/Throwable; {:try_start_11 .. :try_end_19} :catch_29

    .line 118
    :goto_19
    iget-object v1, p0, Lfr/testudo/spacecorsair/mod/ModGameQueue$Job;->ui:Lfr/testudo/spacecorsair/mod/ModGameQueue$Dispatch;

    new-instance v2, Lfr/testudo/spacecorsair/mod/ModGameQueue$5;

    invoke-direct {v2, p0, v0}, Lfr/testudo/spacecorsair/mod/ModGameQueue$5;-><init>(Lfr/testudo/spacecorsair/mod/ModGameQueue$Job;Ljava/lang/String;)V

    const-wide/16 v4, 0x0

    invoke-interface {v1, v2, v4, v5}, Lfr/testudo/spacecorsair/mod/ModGameQueue$Dispatch;->post(Ljava/lang/Runnable;J)V

    goto :goto_c

    .line 113
    :catchall_26
    move-exception v0

    :try_start_27
    monitor-exit v1
    :try_end_28
    .catchall {:try_start_27 .. :try_end_28} :catchall_26

    throw v0

    .line 116
    :catch_29
    move-exception v0

    const-string v1, "ModGameQueue.execute"

    invoke-static {v1, v0}, Lfr/testudo/spacecorsair/mod/ModFault;->log(Ljava/lang/String;Ljava/lang/Throwable;)V

    const/4 v0, 0x0

    goto :goto_19
.end method

.method static submit(Ljava/util/concurrent/Callable;Lfr/testudo/spacecorsair/mod/ModGameQueue$Reply;)V
    .registers 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/concurrent/Callable",
            "<",
            "Ljava/lang/String;",
            ">;",
            "Lfr/testudo/spacecorsair/mod/ModGameQueue$Reply;",
            ")V"
        }
    .end annotation

    .prologue
    .line 48
    new-instance v0, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    .line 49
    new-instance v1, Lfr/testudo/spacecorsair/mod/ModGameQueue$1;

    invoke-direct {v1, v0}, Lfr/testudo/spacecorsair/mod/ModGameQueue$1;-><init>(Landroid/os/Handler;)V

    invoke-static {p0, p1, v1}, Lfr/testudo/spacecorsair/mod/ModGameQueue;->enqueue(Ljava/util/concurrent/Callable;Lfr/testudo/spacecorsair/mod/ModGameQueue$Reply;Lfr/testudo/spacecorsair/mod/ModGameQueue$Dispatch;)Lfr/testudo/spacecorsair/mod/ModGameQueue$Job;

    move-result-object v0

    .line 52
    if-nez v0, :cond_15

    .line 76
    :goto_14
    return-void

    .line 55
    :cond_15
    new-instance v1, Ljava/lang/Thread;

    new-instance v2, Lfr/testudo/spacecorsair/mod/ModGameQueue$2;

    invoke-direct {v2, v0}, Lfr/testudo/spacecorsair/mod/ModGameQueue$2;-><init>(Lfr/testudo/spacecorsair/mod/ModGameQueue$Job;)V

    const-string v0, "station-pause"

    invoke-direct {v1, v2, v0}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;Ljava/lang/String;)V

    .line 75
    invoke-virtual {v1}, Ljava/lang/Thread;->start()V

    goto :goto_14
.end method
