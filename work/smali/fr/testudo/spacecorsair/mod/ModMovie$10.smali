.class Lfr/testudo/spacecorsair/mod/ModMovie$10;
.super Ljava/lang/Object;
.source "ModMovie.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lfr/testudo/spacecorsair/mod/ModMovie;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lfr/testudo/spacecorsair/mod/ModMovie;


# direct methods
.method constructor <init>(Lfr/testudo/spacecorsair/mod/ModMovie;)V
    .registers 2

    .prologue
    .line 142
    iput-object p1, p0, Lfr/testudo/spacecorsair/mod/ModMovie$10;->this$0:Lfr/testudo/spacecorsair/mod/ModMovie;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 5

    .prologue
    .line 144
    iget-object v0, p0, Lfr/testudo/spacecorsair/mod/ModMovie$10;->this$0:Lfr/testudo/spacecorsair/mod/ModMovie;

    # getter for: Lfr/testudo/spacecorsair/mod/ModMovie;->prepared:Z
    invoke-static {v0}, Lfr/testudo/spacecorsair/mod/ModMovie;->access$000(Lfr/testudo/spacecorsair/mod/ModMovie;)Z

    move-result v0

    if-nez v0, :cond_9

    .line 147
    :goto_8
    return-void

    .line 145
    :cond_9
    :try_start_9
    iget-object v0, p0, Lfr/testudo/spacecorsair/mod/ModMovie$10;->this$0:Lfr/testudo/spacecorsair/mod/ModMovie;

    iget-object v1, p0, Lfr/testudo/spacecorsair/mod/ModMovie$10;->this$0:Lfr/testudo/spacecorsair/mod/ModMovie;

    # getter for: Lfr/testudo/spacecorsair/mod/ModMovie;->player:Landroid/media/MediaPlayer;
    invoke-static {v1}, Lfr/testudo/spacecorsair/mod/ModMovie;->access$200(Lfr/testudo/spacecorsair/mod/ModMovie;)Landroid/media/MediaPlayer;

    move-result-object v1

    invoke-virtual {v1}, Landroid/media/MediaPlayer;->getCurrentPosition()I

    move-result v1

    # setter for: Lfr/testudo/spacecorsair/mod/ModMovie;->position:I
    invoke-static {v0, v1}, Lfr/testudo/spacecorsair/mod/ModMovie;->access$1202(Lfr/testudo/spacecorsair/mod/ModMovie;I)I
    :try_end_18
    .catch Ljava/lang/RuntimeException; {:try_start_9 .. :try_end_18} :catch_24

    .line 146
    iget-object v0, p0, Lfr/testudo/spacecorsair/mod/ModMovie$10;->this$0:Lfr/testudo/spacecorsair/mod/ModMovie;

    # getter for: Lfr/testudo/spacecorsair/mod/ModMovie;->work:Landroid/os/Handler;
    invoke-static {v0}, Lfr/testudo/spacecorsair/mod/ModMovie;->access$1300(Lfr/testudo/spacecorsair/mod/ModMovie;)Landroid/os/Handler;

    move-result-object v0

    const-wide/16 v2, 0x28

    invoke-virtual {v0, p0, v2, v3}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    goto :goto_8

    .line 145
    :catch_24
    move-exception v0

    iget-object v0, p0, Lfr/testudo/spacecorsair/mod/ModMovie$10;->this$0:Lfr/testudo/spacecorsair/mod/ModMovie;

    iget-object v1, p0, Lfr/testudo/spacecorsair/mod/ModMovie$10;->this$0:Lfr/testudo/spacecorsair/mod/ModMovie;

    # getter for: Lfr/testudo/spacecorsair/mod/ModMovie;->player:Landroid/media/MediaPlayer;
    invoke-static {v1}, Lfr/testudo/spacecorsair/mod/ModMovie;->access$200(Lfr/testudo/spacecorsair/mod/ModMovie;)Landroid/media/MediaPlayer;

    move-result-object v1

    # invokes: Lfr/testudo/spacecorsair/mod/ModMovie;->fail(Landroid/media/MediaPlayer;)V
    invoke-static {v0, v1}, Lfr/testudo/spacecorsair/mod/ModMovie;->access$300(Lfr/testudo/spacecorsair/mod/ModMovie;Landroid/media/MediaPlayer;)V

    goto :goto_8
.end method
