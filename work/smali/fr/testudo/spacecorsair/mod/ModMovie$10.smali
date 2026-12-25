.class Lfr/testudo/spacecorsair/mod/ModMovie$10;
.super Ljava/lang/Object;
.source "ModMovie.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lfr/testudo/spacecorsair/mod/ModMovie;->fail(Landroid/media/MediaPlayer;)V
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
    .line 132
    iput-object p1, p0, Lfr/testudo/spacecorsair/mod/ModMovie$10;->this$0:Lfr/testudo/spacecorsair/mod/ModMovie;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 2

    .prologue
    .line 132
    iget-object v0, p0, Lfr/testudo/spacecorsair/mod/ModMovie$10;->this$0:Lfr/testudo/spacecorsair/mod/ModMovie;

    # getter for: Lfr/testudo/spacecorsair/mod/ModMovie;->events:Lfr/testudo/spacecorsair/mod/ModMovie$Events;
    invoke-static {v0}, Lfr/testudo/spacecorsair/mod/ModMovie;->access$700(Lfr/testudo/spacecorsair/mod/ModMovie;)Lfr/testudo/spacecorsair/mod/ModMovie$Events;

    move-result-object v0

    invoke-interface {v0}, Lfr/testudo/spacecorsair/mod/ModMovie$Events;->failed()V

    return-void
.end method
