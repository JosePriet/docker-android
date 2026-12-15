.class final Lfr/testudo/spacecorsair/mod/ModGameQueue$Job;
.super Ljava/lang/Object;
.source "ModGameQueue.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lfr/testudo/spacecorsair/mod/ModGameQueue;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = "Job"
.end annotation


# instance fields
.field claimed:Z

.field final reply:Lfr/testudo/spacecorsair/mod/ModGameQueue$Reply;

.field final ui:Lfr/testudo/spacecorsair/mod/ModGameQueue$Dispatch;

.field final work:Ljava/util/concurrent/Callable;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/concurrent/Callable",
            "<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method constructor <init>(Ljava/util/concurrent/Callable;Lfr/testudo/spacecorsair/mod/ModGameQueue$Reply;Lfr/testudo/spacecorsair/mod/ModGameQueue$Dispatch;)V
    .registers 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/concurrent/Callable",
            "<",
            "Ljava/lang/String;",
            ">;",
            "Lfr/testudo/spacecorsair/mod/ModGameQueue$Reply;",
            "Lfr/testudo/spacecorsair/mod/ModGameQueue$Dispatch;",
            ")V"
        }
    .end annotation

    .prologue
    .line 42
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 43
    iput-object p1, p0, Lfr/testudo/spacecorsair/mod/ModGameQueue$Job;->work:Ljava/util/concurrent/Callable;

    iput-object p2, p0, Lfr/testudo/spacecorsair/mod/ModGameQueue$Job;->reply:Lfr/testudo/spacecorsair/mod/ModGameQueue$Reply;

    iput-object p3, p0, Lfr/testudo/spacecorsair/mod/ModGameQueue$Job;->ui:Lfr/testudo/spacecorsair/mod/ModGameQueue$Dispatch;

    .line 44
    return-void
.end method
