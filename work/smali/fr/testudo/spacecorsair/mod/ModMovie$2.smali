.class Lfr/testudo/spacecorsair/mod/ModMovie$2;
.super Ljava/lang/Object;
.source "ModMovie.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lfr/testudo/spacecorsair/mod/ModMovie;->play(Z)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lfr/testudo/spacecorsair/mod/ModMovie;

.field final synthetic val$on:Z


# direct methods
.method constructor <init>(Lfr/testudo/spacecorsair/mod/ModMovie;Z)V
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .prologue
    .line 55
    iput-object p1, p0, Lfr/testudo/spacecorsair/mod/ModMovie$2;->this$0:Lfr/testudo/spacecorsair/mod/ModMovie;

    iput-boolean p2, p0, Lfr/testudo/spacecorsair/mod/ModMovie$2;->val$on:Z

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 3

    .prologue
    .line 57
    iget-object v0, p0, Lfr/testudo/spacecorsair/mod/ModMovie$2;->this$0:Lfr/testudo/spacecorsair/mod/ModMovie;

    # getter for: Lfr/testudo/spacecorsair/mod/ModMovie;->prepared:Z
    invoke-static {v0}, Lfr/testudo/spacecorsair/mod/ModMovie;->access$000(Lfr/testudo/spacecorsair/mod/ModMovie;)Z

    move-result v0

    if-nez v0, :cond_9

    .line 60
    :cond_8
    :goto_8
    return-void

    .line 58
    :cond_9
    iget-object v0, p0, Lfr/testudo/spacecorsair/mod/ModMovie$2;->this$0:Lfr/testudo/spacecorsair/mod/ModMovie;

    iget-boolean v1, p0, Lfr/testudo/spacecorsair/mod/ModMovie$2;->val$on:Z

    # invokes: Lfr/testudo/spacecorsair/mod/ModMovie;->focus(Z)V
    invoke-static {v0, v1}, Lfr/testudo/spacecorsair/mod/ModMovie;->access$100(Lfr/testudo/spacecorsair/mod/ModMovie;Z)V

    .line 59
    :try_start_10
    iget-boolean v0, p0, Lfr/testudo/spacecorsair/mod/ModMovie$2;->val$on:Z

    if-eqz v0, :cond_2b

    iget-object v0, p0, Lfr/testudo/spacecorsair/mod/ModMovie$2;->this$0:Lfr/testudo/spacecorsair/mod/ModMovie;

    # getter for: Lfr/testudo/spacecorsair/mod/ModMovie;->player:Landroid/media/MediaPlayer;
    invoke-static {v0}, Lfr/testudo/spacecorsair/mod/ModMovie;->access$200(Lfr/testudo/spacecorsair/mod/ModMovie;)Landroid/media/MediaPlayer;

    move-result-object v0

    invoke-virtual {v0}, Landroid/media/MediaPlayer;->start()V
    :try_end_1d
    .catch Ljava/lang/RuntimeException; {:try_start_10 .. :try_end_1d} :catch_1e

    goto :goto_8

    :catch_1e
    move-exception v0

    iget-object v0, p0, Lfr/testudo/spacecorsair/mod/ModMovie$2;->this$0:Lfr/testudo/spacecorsair/mod/ModMovie;

    iget-object v1, p0, Lfr/testudo/spacecorsair/mod/ModMovie$2;->this$0:Lfr/testudo/spacecorsair/mod/ModMovie;

    # getter for: Lfr/testudo/spacecorsair/mod/ModMovie;->player:Landroid/media/MediaPlayer;
    invoke-static {v1}, Lfr/testudo/spacecorsair/mod/ModMovie;->access$200(Lfr/testudo/spacecorsair/mod/ModMovie;)Landroid/media/MediaPlayer;

    move-result-object v1

    # invokes: Lfr/testudo/spacecorsair/mod/ModMovie;->fail(Landroid/media/MediaPlayer;)V
    invoke-static {v0, v1}, Lfr/testudo/spacecorsair/mod/ModMovie;->access$300(Lfr/testudo/spacecorsair/mod/ModMovie;Landroid/media/MediaPlayer;)V

    goto :goto_8

    :cond_2b
    :try_start_2b
    iget-object v0, p0, Lfr/testudo/spacecorsair/mod/ModMovie$2;->this$0:Lfr/testudo/spacecorsair/mod/ModMovie;

    # getter for: Lfr/testudo/spacecorsair/mod/ModMovie;->player:Landroid/media/MediaPlayer;
    invoke-static {v0}, Lfr/testudo/spacecorsair/mod/ModMovie;->access$200(Lfr/testudo/spacecorsair/mod/ModMovie;)Landroid/media/MediaPlayer;

    move-result-object v0

    invoke-virtual {v0}, Landroid/media/MediaPlayer;->isPlaying()Z

    move-result v0

    if-eqz v0, :cond_8

    iget-object v0, p0, Lfr/testudo/spacecorsair/mod/ModMovie$2;->this$0:Lfr/testudo/spacecorsair/mod/ModMovie;

    # getter for: Lfr/testudo/spacecorsair/mod/ModMovie;->player:Landroid/media/MediaPlayer;
    invoke-static {v0}, Lfr/testudo/spacecorsair/mod/ModMovie;->access$200(Lfr/testudo/spacecorsair/mod/ModMovie;)Landroid/media/MediaPlayer;

    move-result-object v0

    invoke-virtual {v0}, Landroid/media/MediaPlayer;->pause()V
    :try_end_40
    .catch Ljava/lang/RuntimeException; {:try_start_2b .. :try_end_40} :catch_1e

    goto :goto_8
.end method
