.class Lfr/testudo/spacecorsair/mod/ModGameQueue$3;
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
.field final synthetic val$reply:Lfr/testudo/spacecorsair/mod/ModGameQueue$Reply;


# direct methods
.method constructor <init>(Lfr/testudo/spacecorsair/mod/ModGameQueue$Reply;)V
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .prologue
    .line 82
    iput-object p1, p0, Lfr/testudo/spacecorsair/mod/ModGameQueue$3;->val$reply:Lfr/testudo/spacecorsair/mod/ModGameQueue$Reply;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 3

    .prologue
    .line 82
    iget-object v0, p0, Lfr/testudo/spacecorsair/mod/ModGameQueue$3;->val$reply:Lfr/testudo/spacecorsair/mod/ModGameQueue$Reply;

    invoke-virtual {v0}, Lfr/testudo/spacecorsair/mod/ModGameQueue$Reply;->canDeliver()Z

    move-result v0

    if-eqz v0, :cond_e

    iget-object v0, p0, Lfr/testudo/spacecorsair/mod/ModGameQueue$3;->val$reply:Lfr/testudo/spacecorsair/mod/ModGameQueue$Reply;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Lfr/testudo/spacecorsair/mod/ModGameQueue$Reply;->notice(Z)V

    :cond_e
    return-void
.end method
