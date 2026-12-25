.class Lfr/testudo/spacecorsair/mod/ModMovie$6$1;
.super Ljava/lang/Object;
.source "ModMovie.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lfr/testudo/spacecorsair/mod/ModMovie$6;->onCompletion(Landroid/media/MediaPlayer;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lfr/testudo/spacecorsair/mod/ModMovie$6;


# direct methods
.method constructor <init>(Lfr/testudo/spacecorsair/mod/ModMovie$6;)V
    .registers 2

    .prologue
    .line 90
    iput-object p1, p0, Lfr/testudo/spacecorsair/mod/ModMovie$6$1;->this$1:Lfr/testudo/spacecorsair/mod/ModMovie$6;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 2

    .prologue
    .line 90
    iget-object v0, p0, Lfr/testudo/spacecorsair/mod/ModMovie$6$1;->this$1:Lfr/testudo/spacecorsair/mod/ModMovie$6;

    iget-object v0, v0, Lfr/testudo/spacecorsair/mod/ModMovie$6;->this$0:Lfr/testudo/spacecorsair/mod/ModMovie;

    # getter for: Lfr/testudo/spacecorsair/mod/ModMovie;->events:Lfr/testudo/spacecorsair/mod/ModMovie$Events;
    invoke-static {v0}, Lfr/testudo/spacecorsair/mod/ModMovie;->access$700(Lfr/testudo/spacecorsair/mod/ModMovie;)Lfr/testudo/spacecorsair/mod/ModMovie$Events;

    move-result-object v0

    invoke-interface {v0}, Lfr/testudo/spacecorsair/mod/ModMovie$Events;->ended()V

    return-void
.end method
