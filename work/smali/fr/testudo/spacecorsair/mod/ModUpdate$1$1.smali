.class Lfr/testudo/spacecorsair/mod/ModUpdate$1$1;
.super Ljava/lang/Object;
.source "ModUpdate.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lfr/testudo/spacecorsair/mod/ModUpdate$1;->run()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lfr/testudo/spacecorsair/mod/ModUpdate$1;

.field final synthetic val$m:Lfr/testudo/spacecorsair/mod/ModUpdate$Plan;


# direct methods
.method constructor <init>(Lfr/testudo/spacecorsair/mod/ModUpdate$1;Lfr/testudo/spacecorsair/mod/ModUpdate$Plan;)V
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .prologue
    .line 379
    iput-object p1, p0, Lfr/testudo/spacecorsair/mod/ModUpdate$1$1;->this$0:Lfr/testudo/spacecorsair/mod/ModUpdate$1;

    iput-object p2, p0, Lfr/testudo/spacecorsair/mod/ModUpdate$1$1;->val$m:Lfr/testudo/spacecorsair/mod/ModUpdate$Plan;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 3

    .prologue
    .line 380
    const-wide/16 v0, 0x0

    # setter for: Lfr/testudo/spacecorsair/mod/ModUpdate;->waitUntil:J
    invoke-static {v0, v1}, Lfr/testudo/spacecorsair/mod/ModUpdate;->access$102(J)J

    .line 381
    iget-object v0, p0, Lfr/testudo/spacecorsair/mod/ModUpdate$1$1;->val$m:Lfr/testudo/spacecorsair/mod/ModUpdate$Plan;

    if-eqz v0, :cond_11

    iget-object v0, p0, Lfr/testudo/spacecorsair/mod/ModUpdate$1$1;->val$m:Lfr/testudo/spacecorsair/mod/ModUpdate$Plan;

    invoke-virtual {v0}, Lfr/testudo/spacecorsair/mod/ModUpdate$Plan;->available()Z

    move-result v0

    if-nez v0, :cond_12

    .line 384
    :cond_11
    :goto_11
    return-void

    .line 382
    :cond_12
    invoke-static {}, Lfr/testudo/spacecorsair/mod/ModUpdate;->refreshLabel()V

    .line 383
    invoke-static {}, Lfr/testudo/spacecorsair/mod/ModPrologue;->ownsScreen()Z

    move-result v0

    if-nez v0, :cond_11

    iget-object v0, p0, Lfr/testudo/spacecorsair/mod/ModUpdate$1$1;->val$m:Lfr/testudo/spacecorsair/mod/ModUpdate$Plan;

    # invokes: Lfr/testudo/spacecorsair/mod/ModUpdate;->prompt(Lfr/testudo/spacecorsair/mod/ModUpdate$Plan;)V
    invoke-static {v0}, Lfr/testudo/spacecorsair/mod/ModUpdate;->access$200(Lfr/testudo/spacecorsair/mod/ModUpdate$Plan;)V

    goto :goto_11
.end method
