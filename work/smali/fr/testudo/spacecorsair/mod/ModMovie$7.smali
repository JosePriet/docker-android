.class Lfr/testudo/spacecorsair/mod/ModMovie$7;
.super Ljava/lang/Object;
.source "ModMovie.java"

# interfaces
.implements Landroid/media/MediaPlayer$OnCompletionListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lfr/testudo/spacecorsair/mod/ModMovie;->open(Landroid/view/SurfaceHolder;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lfr/testudo/spacecorsair/mod/ModMovie;

.field final synthetic val$p:Landroid/media/MediaPlayer;


# direct methods
.method constructor <init>(Lfr/testudo/spacecorsair/mod/ModMovie;Landroid/media/MediaPlayer;)V
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .prologue
    .line 110
    iput-object p1, p0, Lfr/testudo/spacecorsair/mod/ModMovie$7;->this$0:Lfr/testudo/spacecorsair/mod/ModMovie;

    iput-object p2, p0, Lfr/testudo/spacecorsair/mod/ModMovie$7;->val$p:Landroid/media/MediaPlayer;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onCompletion(Landroid/media/MediaPlayer;)V
    .registers 4

    .prologue
    .line 112
    iget-object v0, p0, Lfr/testudo/spacecorsair/mod/ModMovie$7;->val$p:Landroid/media/MediaPlayer;

    iget-object v1, p0, Lfr/testudo/spacecorsair/mod/ModMovie$7;->this$0:Lfr/testudo/spacecorsair/mod/ModMovie;

    # getter for: Lfr/testudo/spacecorsair/mod/ModMovie;->player:Landroid/media/MediaPlayer;
    invoke-static {v1}, Lfr/testudo/spacecorsair/mod/ModMovie;->access$200(Lfr/testudo/spacecorsair/mod/ModMovie;)Landroid/media/MediaPlayer;

    move-result-object v1

    if-ne v0, v1, :cond_14

    iget-object v0, p0, Lfr/testudo/spacecorsair/mod/ModMovie$7;->this$0:Lfr/testudo/spacecorsair/mod/ModMovie;

    new-instance v1, Lfr/testudo/spacecorsair/mod/ModMovie$7$1;

    invoke-direct {v1, p0}, Lfr/testudo/spacecorsair/mod/ModMovie$7$1;-><init>(Lfr/testudo/spacecorsair/mod/ModMovie$7;)V

    # invokes: Lfr/testudo/spacecorsair/mod/ModMovie;->tell(Ljava/lang/Runnable;)V
    invoke-static {v0, v1}, Lfr/testudo/spacecorsair/mod/ModMovie;->access$900(Lfr/testudo/spacecorsair/mod/ModMovie;Ljava/lang/Runnable;)V

    .line 113
    :cond_14
    return-void
.end method
