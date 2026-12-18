.class Lfr/testudo/spacecorsair/mod/ModLaunch$4$1;
.super Ljava/lang/Object;
.source "ModLaunch.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lfr/testudo/spacecorsair/mod/ModLaunch$4;->run()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lfr/testudo/spacecorsair/mod/ModLaunch$4;

.field final synthetic val$found:Lfr/testudo/spacecorsair/mod/ModUpdate$Plan;


# direct methods
.method constructor <init>(Lfr/testudo/spacecorsair/mod/ModLaunch$4;Lfr/testudo/spacecorsair/mod/ModUpdate$Plan;)V
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .prologue
    .line 159
    iput-object p1, p0, Lfr/testudo/spacecorsair/mod/ModLaunch$4$1;->this$1:Lfr/testudo/spacecorsair/mod/ModLaunch$4;

    iput-object p2, p0, Lfr/testudo/spacecorsair/mod/ModLaunch$4$1;->val$found:Lfr/testudo/spacecorsair/mod/ModUpdate$Plan;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 3

    .prologue
    .line 161
    iget-object v0, p0, Lfr/testudo/spacecorsair/mod/ModLaunch$4$1;->this$1:Lfr/testudo/spacecorsair/mod/ModLaunch$4;

    iget-object v0, v0, Lfr/testudo/spacecorsair/mod/ModLaunch$4;->this$0:Lfr/testudo/spacecorsair/mod/ModLaunch;

    iget-object v1, p0, Lfr/testudo/spacecorsair/mod/ModLaunch$4$1;->this$1:Lfr/testudo/spacecorsair/mod/ModLaunch$4;

    iget v1, v1, Lfr/testudo/spacecorsair/mod/ModLaunch$4;->val$id:I

    invoke-virtual {v0, v1}, Lfr/testudo/spacecorsair/mod/ModLaunch;->live(I)Z

    move-result v0

    if-nez v0, :cond_f

    .line 172
    :goto_e
    return-void

    .line 162
    :cond_f
    iget-object v0, p0, Lfr/testudo/spacecorsair/mod/ModLaunch$4$1;->val$found:Lfr/testudo/spacecorsair/mod/ModUpdate$Plan;

    if-nez v0, :cond_2d

    .line 163
    iget-object v0, p0, Lfr/testudo/spacecorsair/mod/ModLaunch$4$1;->this$1:Lfr/testudo/spacecorsair/mod/ModLaunch$4;

    iget-object v0, v0, Lfr/testudo/spacecorsair/mod/ModLaunch$4;->this$0:Lfr/testudo/spacecorsair/mod/ModLaunch;

    # getter for: Lfr/testudo/spacecorsair/mod/ModLaunch;->required:Z
    invoke-static {v0}, Lfr/testudo/spacecorsair/mod/ModLaunch;->access$000(Lfr/testudo/spacecorsair/mod/ModLaunch;)Z

    move-result v0

    if-eqz v0, :cond_25

    iget-object v0, p0, Lfr/testudo/spacecorsair/mod/ModLaunch$4$1;->this$1:Lfr/testudo/spacecorsair/mod/ModLaunch$4;

    iget-object v0, v0, Lfr/testudo/spacecorsair/mod/ModLaunch$4;->this$0:Lfr/testudo/spacecorsair/mod/ModLaunch;

    invoke-virtual {v0}, Lfr/testudo/spacecorsair/mod/ModLaunch;->retry()V

    goto :goto_e

    .line 164
    :cond_25
    iget-object v0, p0, Lfr/testudo/spacecorsair/mod/ModLaunch$4$1;->this$1:Lfr/testudo/spacecorsair/mod/ModLaunch$4;

    iget-object v0, v0, Lfr/testudo/spacecorsair/mod/ModLaunch$4;->this$0:Lfr/testudo/spacecorsair/mod/ModLaunch;

    invoke-virtual {v0}, Lfr/testudo/spacecorsair/mod/ModLaunch;->preload()V

    goto :goto_e

    .line 166
    :cond_2d
    iget-object v0, p0, Lfr/testudo/spacecorsair/mod/ModLaunch$4$1;->this$1:Lfr/testudo/spacecorsair/mod/ModLaunch$4;

    iget-object v0, v0, Lfr/testudo/spacecorsair/mod/ModLaunch$4;->this$0:Lfr/testudo/spacecorsair/mod/ModLaunch;

    iget-object v1, p0, Lfr/testudo/spacecorsair/mod/ModLaunch$4$1;->val$found:Lfr/testudo/spacecorsair/mod/ModUpdate$Plan;

    # setter for: Lfr/testudo/spacecorsair/mod/ModLaunch;->plan:Lfr/testudo/spacecorsair/mod/ModUpdate$Plan;
    invoke-static {v0, v1}, Lfr/testudo/spacecorsair/mod/ModLaunch;->access$102(Lfr/testudo/spacecorsair/mod/ModLaunch;Lfr/testudo/spacecorsair/mod/ModUpdate$Plan;)Lfr/testudo/spacecorsair/mod/ModUpdate$Plan;

    .line 167
    iget-object v0, p0, Lfr/testudo/spacecorsair/mod/ModLaunch$4$1;->this$1:Lfr/testudo/spacecorsair/mod/ModLaunch$4;

    iget-object v0, v0, Lfr/testudo/spacecorsair/mod/ModLaunch$4;->this$0:Lfr/testudo/spacecorsair/mod/ModLaunch;

    # getter for: Lfr/testudo/spacecorsair/mod/ModLaunch;->plan:Lfr/testudo/spacecorsair/mod/ModUpdate$Plan;
    invoke-static {v0}, Lfr/testudo/spacecorsair/mod/ModLaunch;->access$100(Lfr/testudo/spacecorsair/mod/ModLaunch;)Lfr/testudo/spacecorsair/mod/ModUpdate$Plan;

    move-result-object v0

    iget-object v0, v0, Lfr/testudo/spacecorsair/mod/ModUpdate$Plan;->content:Lfr/testudo/spacecorsair/mod/ModUpdate$Packs;

    iget-boolean v0, v0, Lfr/testudo/spacecorsair/mod/ModUpdate$Packs;->changed:Z

    if-eqz v0, :cond_63

    iget-object v0, p0, Lfr/testudo/spacecorsair/mod/ModLaunch$4$1;->this$1:Lfr/testudo/spacecorsair/mod/ModLaunch$4;

    iget-object v0, v0, Lfr/testudo/spacecorsair/mod/ModLaunch$4;->val$app:Landroid/content/Context;

    invoke-static {v0}, Lfr/testudo/spacecorsair/mod/ModContent;->safeMode(Landroid/content/Context;)Z

    move-result v0

    if-nez v0, :cond_63

    sget-object v0, Lfr/testudo/spacecorsair/mod/ModContent;->notice:Ljava/lang/String;

    if-nez v0, :cond_63

    .line 168
    iget-object v0, p0, Lfr/testudo/spacecorsair/mod/ModLaunch$4$1;->this$1:Lfr/testudo/spacecorsair/mod/ModLaunch$4;

    iget-object v0, v0, Lfr/testudo/spacecorsair/mod/ModLaunch$4;->this$0:Lfr/testudo/spacecorsair/mod/ModLaunch;

    const/4 v1, 0x1

    # setter for: Lfr/testudo/spacecorsair/mod/ModLaunch;->required:Z
    invoke-static {v0, v1}, Lfr/testudo/spacecorsair/mod/ModLaunch;->access$002(Lfr/testudo/spacecorsair/mod/ModLaunch;Z)Z

    .line 169
    iget-object v0, p0, Lfr/testudo/spacecorsair/mod/ModLaunch$4$1;->this$1:Lfr/testudo/spacecorsair/mod/ModLaunch$4;

    iget-object v0, v0, Lfr/testudo/spacecorsair/mod/ModLaunch$4;->this$0:Lfr/testudo/spacecorsair/mod/ModLaunch;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Lfr/testudo/spacecorsair/mod/ModLaunch;->choice(Z)V

    goto :goto_e

    .line 170
    :cond_63
    iget-object v0, p0, Lfr/testudo/spacecorsair/mod/ModLaunch$4$1;->this$1:Lfr/testudo/spacecorsair/mod/ModLaunch$4;

    iget-object v0, v0, Lfr/testudo/spacecorsair/mod/ModLaunch$4;->this$0:Lfr/testudo/spacecorsair/mod/ModLaunch;

    invoke-virtual {v0}, Lfr/testudo/spacecorsair/mod/ModLaunch;->preload()V

    goto :goto_e
.end method
