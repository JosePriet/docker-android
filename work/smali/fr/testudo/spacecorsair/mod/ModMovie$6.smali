.class Lfr/testudo/spacecorsair/mod/ModMovie$6;
.super Ljava/lang/Object;
.source "ModMovie.java"

# interfaces
.implements Landroid/media/MediaPlayer$OnPreparedListener;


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
    .line 107
    iput-object p1, p0, Lfr/testudo/spacecorsair/mod/ModMovie$6;->this$0:Lfr/testudo/spacecorsair/mod/ModMovie;

    iput-object p2, p0, Lfr/testudo/spacecorsair/mod/ModMovie$6;->val$p:Landroid/media/MediaPlayer;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onPrepared(Landroid/media/MediaPlayer;)V
    .registers 4

    .prologue
    .line 108
    iget-object v0, p0, Lfr/testudo/spacecorsair/mod/ModMovie$6;->val$p:Landroid/media/MediaPlayer;

    iget-object v1, p0, Lfr/testudo/spacecorsair/mod/ModMovie$6;->this$0:Lfr/testudo/spacecorsair/mod/ModMovie;

    # getter for: Lfr/testudo/spacecorsair/mod/ModMovie;->player:Landroid/media/MediaPlayer;
    invoke-static {v1}, Lfr/testudo/spacecorsair/mod/ModMovie;->access$200(Lfr/testudo/spacecorsair/mod/ModMovie;)Landroid/media/MediaPlayer;

    move-result-object v1

    if-ne v0, v1, :cond_11

    iget-object v0, p0, Lfr/testudo/spacecorsair/mod/ModMovie$6;->this$0:Lfr/testudo/spacecorsair/mod/ModMovie;

    iget-object v1, p0, Lfr/testudo/spacecorsair/mod/ModMovie$6;->val$p:Landroid/media/MediaPlayer;

    # invokes: Lfr/testudo/spacecorsair/mod/ModMovie;->prepared(Landroid/media/MediaPlayer;)V
    invoke-static {v0, v1}, Lfr/testudo/spacecorsair/mod/ModMovie;->access$700(Lfr/testudo/spacecorsair/mod/ModMovie;Landroid/media/MediaPlayer;)V

    :cond_11
    return-void
.end method
