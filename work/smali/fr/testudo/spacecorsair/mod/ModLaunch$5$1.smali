.class Lfr/testudo/spacecorsair/mod/ModLaunch$5$1;
.super Ljava/lang/Object;
.source "ModLaunch.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lfr/testudo/spacecorsair/mod/ModLaunch$5;->run()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lfr/testudo/spacecorsair/mod/ModLaunch$5;

.field final synthetic val$found:Lfr/testudo/spacecorsair/mod/ModUpdate$Plan;


# direct methods
.method constructor <init>(Lfr/testudo/spacecorsair/mod/ModLaunch$5;Lfr/testudo/spacecorsair/mod/ModUpdate$Plan;)V
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .prologue
    .line 188
    iput-object p1, p0, Lfr/testudo/spacecorsair/mod/ModLaunch$5$1;->this$1:Lfr/testudo/spacecorsair/mod/ModLaunch$5;

    iput-object p2, p0, Lfr/testudo/spacecorsair/mod/ModLaunch$5$1;->val$found:Lfr/testudo/spacecorsair/mod/ModUpdate$Plan;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 3

    .prologue
    .line 190
    iget-object v0, p0, Lfr/testudo/spacecorsair/mod/ModLaunch$5$1;->this$1:Lfr/testudo/spacecorsair/mod/ModLaunch$5;

    iget-object v0, v0, Lfr/testudo/spacecorsair/mod/ModLaunch$5;->this$0:Lfr/testudo/spacecorsair/mod/ModLaunch;

    iget-object v1, p0, Lfr/testudo/spacecorsair/mod/ModLaunch$5$1;->this$1:Lfr/testudo/spacecorsair/mod/ModLaunch$5;

    iget v1, v1, Lfr/testudo/spacecorsair/mod/ModLaunch$5;->val$id:I

    invoke-virtual {v0, v1}, Lfr/testudo/spacecorsair/mod/ModLaunch;->live(I)Z

    move-result v0

    if-nez v0, :cond_f

    .line 199
    :goto_e
    return-void

    .line 191
    :cond_f
    iget-object v0, p0, Lfr/testudo/spacecorsair/mod/ModLaunch$5$1;->val$found:Lfr/testudo/spacecorsair/mod/ModUpdate$Plan;

    if-nez v0, :cond_2d

    .line 192
    iget-object v0, p0, Lfr/testudo/spacecorsair/mod/ModLaunch$5$1;->this$1:Lfr/testudo/spacecorsair/mod/ModLaunch$5;

    iget-object v0, v0, Lfr/testudo/spacecorsair/mod/ModLaunch$5;->this$0:Lfr/testudo/spacecorsair/mod/ModLaunch;

    # getter for: Lfr/testudo/spacecorsair/mod/ModLaunch;->required:Z
    invoke-static {v0}, Lfr/testudo/spacecorsair/mod/ModLaunch;->access$200(Lfr/testudo/spacecorsair/mod/ModLaunch;)Z

    move-result v0

    if-eqz v0, :cond_25

    iget-object v0, p0, Lfr/testudo/spacecorsair/mod/ModLaunch$5$1;->this$1:Lfr/testudo/spacecorsair/mod/ModLaunch$5;

    iget-object v0, v0, Lfr/testudo/spacecorsair/mod/ModLaunch$5;->this$0:Lfr/testudo/spacecorsair/mod/ModLaunch;

    invoke-virtual {v0}, Lfr/testudo/spacecorsair/mod/ModLaunch;->retry()V

    goto :goto_e

    .line 193
    :cond_25
    iget-object v0, p0, Lfr/testudo/spacecorsair/mod/ModLaunch$5$1;->this$1:Lfr/testudo/spacecorsair/mod/ModLaunch$5;

    iget-object v0, v0, Lfr/testudo/spacecorsair/mod/ModLaunch$5;->this$0:Lfr/testudo/spacecorsair/mod/ModLaunch;

    invoke-virtual {v0}, Lfr/testudo/spacecorsair/mod/ModLaunch;->preload()V

    goto :goto_e

    .line 195
    :cond_2d
    iget-object v0, p0, Lfr/testudo/spacecorsair/mod/ModLaunch$5$1;->this$1:Lfr/testudo/spacecorsair/mod/ModLaunch$5;

    iget-object v0, v0, Lfr/testudo/spacecorsair/mod/ModLaunch$5;->this$0:Lfr/testudo/spacecorsair/mod/ModLaunch;

    iget-object v1, p0, Lfr/testudo/spacecorsair/mod/ModLaunch$5$1;->val$found:Lfr/testudo/spacecorsair/mod/ModUpdate$Plan;

    # setter for: Lfr/testudo/spacecorsair/mod/ModLaunch;->plan:Lfr/testudo/spacecorsair/mod/ModUpdate$Plan;
    invoke-static {v0, v1}, Lfr/testudo/spacecorsair/mod/ModLaunch;->access$302(Lfr/testudo/spacecorsair/mod/ModLaunch;Lfr/testudo/spacecorsair/mod/ModUpdate$Plan;)Lfr/testudo/spacecorsair/mod/ModUpdate$Plan;

    .line 196
    iget-object v0, p0, Lfr/testudo/spacecorsair/mod/ModLaunch$5$1;->this$1:Lfr/testudo/spacecorsair/mod/ModLaunch$5;

    iget-object v0, v0, Lfr/testudo/spacecorsair/mod/ModLaunch$5;->this$0:Lfr/testudo/spacecorsair/mod/ModLaunch;

    # getter for: Lfr/testudo/spacecorsair/mod/ModLaunch;->plan:Lfr/testudo/spacecorsair/mod/ModUpdate$Plan;
    invoke-static {v0}, Lfr/testudo/spacecorsair/mod/ModLaunch;->access$300(Lfr/testudo/spacecorsair/mod/ModLaunch;)Lfr/testudo/spacecorsair/mod/ModUpdate$Plan;

    move-result-object v0

    iget-boolean v0, v0, Lfr/testudo/spacecorsair/mod/ModUpdate$Plan;->game:Z

    if-eqz v0, :cond_54

    # getter for: Lfr/testudo/spacecorsair/mod/ModLaunch;->offered:Z
    invoke-static {}, Lfr/testudo/spacecorsair/mod/ModLaunch;->access$400()Z

    move-result v0

    if-nez v0, :cond_54

    const/4 v0, 0x1

    # setter for: Lfr/testudo/spacecorsair/mod/ModLaunch;->offered:Z
    invoke-static {v0}, Lfr/testudo/spacecorsair/mod/ModLaunch;->access$402(Z)Z

    iget-object v0, p0, Lfr/testudo/spacecorsair/mod/ModLaunch$5$1;->this$1:Lfr/testudo/spacecorsair/mod/ModLaunch$5;

    iget-object v0, v0, Lfr/testudo/spacecorsair/mod/ModLaunch$5;->this$0:Lfr/testudo/spacecorsair/mod/ModLaunch;

    invoke-virtual {v0}, Lfr/testudo/spacecorsair/mod/ModLaunch;->offer()V

    goto :goto_e

    .line 197
    :cond_54
    iget-object v0, p0, Lfr/testudo/spacecorsair/mod/ModLaunch$5$1;->this$1:Lfr/testudo/spacecorsair/mod/ModLaunch$5;

    iget-object v0, v0, Lfr/testudo/spacecorsair/mod/ModLaunch$5;->this$0:Lfr/testudo/spacecorsair/mod/ModLaunch;

    invoke-virtual {v0}, Lfr/testudo/spacecorsair/mod/ModLaunch;->proceed()V

    goto :goto_e
.end method
