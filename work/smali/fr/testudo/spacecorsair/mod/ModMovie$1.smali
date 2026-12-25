.class Lfr/testudo/spacecorsair/mod/ModMovie$1;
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
    .line 48
    iput-object p1, p0, Lfr/testudo/spacecorsair/mod/ModMovie$1;->this$0:Lfr/testudo/spacecorsair/mod/ModMovie;

    iput-boolean p2, p0, Lfr/testudo/spacecorsair/mod/ModMovie$1;->val$on:Z

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 3

    .prologue
    .line 50
    iget-object v0, p0, Lfr/testudo/spacecorsair/mod/ModMovie$1;->this$0:Lfr/testudo/spacecorsair/mod/ModMovie;

    # getter for: Lfr/testudo/spacecorsair/mod/ModMovie;->prepared:Z
    invoke-static {v0}, Lfr/testudo/spacecorsair/mod/ModMovie;->access$000(Lfr/testudo/spacecorsair/mod/ModMovie;)Z

    move-result v0

    if-nez v0, :cond_9

    .line 52
    :goto_8
    return-void

    .line 51
    :cond_9
    :try_start_9
    iget-boolean v0, p0, Lfr/testudo/spacecorsair/mod/ModMovie$1;->val$on:Z

    if-eqz v0, :cond_24

    iget-object v0, p0, Lfr/testudo/spacecorsair/mod/ModMovie$1;->this$0:Lfr/testudo/spacecorsair/mod/ModMovie;

    # getter for: Lfr/testudo/spacecorsair/mod/ModMovie;->player:Landroid/media/MediaPlayer;
    invoke-static {v0}, Lfr/testudo/spacecorsair/mod/ModMovie;->access$100(Lfr/testudo/spacecorsair/mod/ModMovie;)Landroid/media/MediaPlayer;

    move-result-object v0

    invoke-virtual {v0}, Landroid/media/MediaPlayer;->start()V
    :try_end_16
    .catch Ljava/lang/RuntimeException; {:try_start_9 .. :try_end_16} :catch_17

    goto :goto_8

    :catch_17
    move-exception v0

    iget-object v0, p0, Lfr/testudo/spacecorsair/mod/ModMovie$1;->this$0:Lfr/testudo/spacecorsair/mod/ModMovie;

    iget-object v1, p0, Lfr/testudo/spacecorsair/mod/ModMovie$1;->this$0:Lfr/testudo/spacecorsair/mod/ModMovie;

    # getter for: Lfr/testudo/spacecorsair/mod/ModMovie;->player:Landroid/media/MediaPlayer;
    invoke-static {v1}, Lfr/testudo/spacecorsair/mod/ModMovie;->access$100(Lfr/testudo/spacecorsair/mod/ModMovie;)Landroid/media/MediaPlayer;

    move-result-object v1

    # invokes: Lfr/testudo/spacecorsair/mod/ModMovie;->fail(Landroid/media/MediaPlayer;)V
    invoke-static {v0, v1}, Lfr/testudo/spacecorsair/mod/ModMovie;->access$200(Lfr/testudo/spacecorsair/mod/ModMovie;Landroid/media/MediaPlayer;)V

    goto :goto_8

    :cond_24
    :try_start_24
    iget-object v0, p0, Lfr/testudo/spacecorsair/mod/ModMovie$1;->this$0:Lfr/testudo/spacecorsair/mod/ModMovie;

    # getter for: Lfr/testudo/spacecorsair/mod/ModMovie;->player:Landroid/media/MediaPlayer;
    invoke-static {v0}, Lfr/testudo/spacecorsair/mod/ModMovie;->access$100(Lfr/testudo/spacecorsair/mod/ModMovie;)Landroid/media/MediaPlayer;

    move-result-object v0

    invoke-virtual {v0}, Landroid/media/MediaPlayer;->pause()V
    :try_end_2d
    .catch Ljava/lang/RuntimeException; {:try_start_24 .. :try_end_2d} :catch_17

    goto :goto_8
.end method
