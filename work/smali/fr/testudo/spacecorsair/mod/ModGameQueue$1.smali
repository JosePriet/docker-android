.class Lfr/testudo/spacecorsair/mod/ModGameQueue$1;
.super Ljava/lang/Object;
.source "ModGameQueue.java"

# interfaces
.implements Lfr/testudo/spacecorsair/mod/ModGameQueue$Dispatch;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lfr/testudo/spacecorsair/mod/ModGameQueue;->submit(Ljava/util/concurrent/Callable;Lfr/testudo/spacecorsair/mod/ModGameQueue$Reply;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$main:Landroid/os/Handler;


# direct methods
.method constructor <init>(Landroid/os/Handler;)V
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .prologue
    .line 41
    iput-object p1, p0, Lfr/testudo/spacecorsair/mod/ModGameQueue$1;->val$main:Landroid/os/Handler;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public post(Ljava/lang/Runnable;J)V
    .registers 6

    .prologue
    .line 42
    iget-object v0, p0, Lfr/testudo/spacecorsair/mod/ModGameQueue$1;->val$main:Landroid/os/Handler;

    invoke-virtual {v0, p1, p2, p3}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    return-void
.end method
