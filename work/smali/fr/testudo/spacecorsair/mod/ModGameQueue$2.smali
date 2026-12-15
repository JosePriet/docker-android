.class Lfr/testudo/spacecorsair/mod/ModGameQueue$2;
.super Ljava/lang/Object;
.source "ModGameQueue.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lfr/testudo/spacecorsair/mod/ModGameQueue;->submit(Ljava/util/concurrent/Callable;Lfr/testudo/spacecorsair/mod/ModGameQueue$Reply;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$j:Lfr/testudo/spacecorsair/mod/ModGameQueue$Job;


# direct methods
.method constructor <init>(Lfr/testudo/spacecorsair/mod/ModGameQueue$Job;)V
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .prologue
    .line 47
    iput-object p1, p0, Lfr/testudo/spacecorsair/mod/ModGameQueue$2;->val$j:Lfr/testudo/spacecorsair/mod/ModGameQueue$Job;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 8

    .prologue
    .line 50
    :try_start_0
    sget-object v0, Lfr/testudo/spacecorsair/engine/ObjectRegistry;->INSTANCE:Lfr/testudo/spacecorsair/engine/ObjectRegistry;

    iget-object v0, v0, Lfr/testudo/spacecorsair/engine/ObjectRegistry;->game:Lfr/testudo/spacecorsair/game/Game;

    iget-object v0, v0, Lfr/testudo/spacecorsair/game/Game;->gameThread:Lfr/testudo/spacecorsair/engine/GameThread;

    .line 51
    if-eqz v0, :cond_c

    iget-boolean v1, v0, Lfr/testudo/spacecorsair/engine/GameThread;->paused:Z

    if-nez v1, :cond_d

    .line 66
    :cond_c
    :goto_c
    return-void

    .line 52
    :cond_d
    const-class v1, Lfr/testudo/spacecorsair/engine/GameThread;

    const-string v2, "mPauseLock"

    invoke-virtual {v1, v2}, Ljava/lang/Class;->getDeclaredField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v1

    .line 53
    const/4 v2, 0x1

    invoke-virtual {v1, v2}, Ljava/lang/reflect/Field;->setAccessible(Z)V

    .line 54
    invoke-virtual {v1, v0}, Ljava/lang/reflect/Field;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    monitor-enter v1
    :try_end_1e
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_1e} :catch_37

    .line 55
    :try_start_1e
    sget-object v2, Lfr/testudo/spacecorsair/engine/ObjectRegistry;->INSTANCE:Lfr/testudo/spacecorsair/engine/ObjectRegistry;

    iget-object v2, v2, Lfr/testudo/spacecorsair/engine/ObjectRegistry;->game:Lfr/testudo/spacecorsair/game/Game;

    iget-object v2, v2, Lfr/testudo/spacecorsair/game/Game;->gameThread:Lfr/testudo/spacecorsair/engine/GameThread;

    if-ne v0, v2, :cond_32

    iget-boolean v2, v0, Lfr/testudo/spacecorsair/engine/GameThread;->paused:Z

    if-eqz v2, :cond_32

    .line 56
    invoke-virtual {v0}, Lfr/testudo/spacecorsair/engine/GameThread;->getState()Ljava/lang/Thread$State;

    move-result-object v2

    sget-object v3, Ljava/lang/Thread$State;->WAITING:Ljava/lang/Thread$State;

    if-eq v2, v3, :cond_3e

    :cond_32
    monitor-exit v1

    goto :goto_c

    .line 64
    :catchall_34
    move-exception v0

    monitor-exit v1
    :try_end_36
    .catchall {:try_start_1e .. :try_end_36} :catchall_34

    :try_start_36
    throw v0
    :try_end_37
    .catch Ljava/lang/Exception; {:try_start_36 .. :try_end_37} :catch_37

    .line 65
    :catch_37
    move-exception v0

    const-string v1, "ModGameQueue.run"

    invoke-static {v1, v0}, Lfr/testudo/spacecorsair/mod/ModFault;->log(Ljava/lang/String;Ljava/lang/Throwable;)V

    goto :goto_c

    .line 58
    :cond_3e
    :try_start_3e
    invoke-virtual {v0}, Lfr/testudo/spacecorsair/engine/GameThread;->getStackTrace()[Ljava/lang/StackTraceElement;

    move-result-object v2

    array-length v3, v2

    const/4 v0, 0x0

    :goto_44
    if-ge v0, v3, :cond_78

    aget-object v4, v2, v0

    .line 59
    const-string v5, "java.lang.Object"

    invoke-virtual {v4}, Ljava/lang/StackTraceElement;->getClassName()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v5, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_57

    .line 58
    add-int/lit8 v0, v0, 0x1

    goto :goto_44

    .line 60
    :cond_57
    const-class v0, Lfr/testudo/spacecorsair/engine/GameThread;

    invoke-virtual {v0}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v4}, Ljava/lang/StackTraceElement;->getClassName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_78

    const-string v0, "run"

    .line 61
    invoke-virtual {v4}, Ljava/lang/StackTraceElement;->getMethodName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_78

    iget-object v0, p0, Lfr/testudo/spacecorsair/mod/ModGameQueue$2;->val$j:Lfr/testudo/spacecorsair/mod/ModGameQueue$Job;

    # invokes: Lfr/testudo/spacecorsair/mod/ModGameQueue;->execute(Lfr/testudo/spacecorsair/mod/ModGameQueue$Job;)V
    invoke-static {v0}, Lfr/testudo/spacecorsair/mod/ModGameQueue;->access$000(Lfr/testudo/spacecorsair/mod/ModGameQueue$Job;)V

    .line 64
    :cond_78
    monitor-exit v1
    :try_end_79
    .catchall {:try_start_3e .. :try_end_79} :catchall_34

    goto :goto_c
.end method
