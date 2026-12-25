.class Lfr/testudo/spacecorsair/mod/ModBriefing$3;
.super Ljava/lang/Object;
.source "ModBriefing.java"

# interfaces
.implements Landroid/media/MediaPlayer$OnPreparedListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lfr/testudo/spacecorsair/mod/ModBriefing;->play(Ljava/io/File;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lfr/testudo/spacecorsair/mod/ModBriefing;

.field final synthetic val$v:Landroid/widget/VideoView;


# direct methods
.method constructor <init>(Lfr/testudo/spacecorsair/mod/ModBriefing;Landroid/widget/VideoView;)V
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .prologue
    .line 126
    iput-object p1, p0, Lfr/testudo/spacecorsair/mod/ModBriefing$3;->this$0:Lfr/testudo/spacecorsair/mod/ModBriefing;

    iput-object p2, p0, Lfr/testudo/spacecorsair/mod/ModBriefing$3;->val$v:Landroid/widget/VideoView;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onPrepared(Landroid/media/MediaPlayer;)V
    .registers 4

    .prologue
    .line 128
    iget-object v0, p0, Lfr/testudo/spacecorsair/mod/ModBriefing$3;->val$v:Landroid/widget/VideoView;

    iget-object v1, p0, Lfr/testudo/spacecorsair/mod/ModBriefing$3;->this$0:Lfr/testudo/spacecorsair/mod/ModBriefing;

    iget-object v1, v1, Lfr/testudo/spacecorsair/mod/ModBriefing;->video:Landroid/widget/VideoView;

    if-eq v0, v1, :cond_9

    .line 132
    :goto_8
    return-void

    .line 129
    :cond_9
    iget-object v0, p0, Lfr/testudo/spacecorsair/mod/ModBriefing$3;->val$v:Landroid/widget/VideoView;

    iget-object v1, p0, Lfr/testudo/spacecorsair/mod/ModBriefing$3;->this$0:Lfr/testudo/spacecorsair/mod/ModBriefing;

    iget v1, v1, Lfr/testudo/spacecorsair/mod/ModBriefing;->elapsed:I

    invoke-virtual {v0, v1}, Landroid/widget/VideoView;->seekTo(I)V

    .line 130
    iget-object v0, p0, Lfr/testudo/spacecorsair/mod/ModBriefing$3;->this$0:Lfr/testudo/spacecorsair/mod/ModBriefing;

    iget-object v0, v0, Lfr/testudo/spacecorsair/mod/ModBriefing;->root:Landroid/widget/FrameLayout;

    invoke-virtual {v0}, Landroid/widget/FrameLayout;->hasWindowFocus()Z

    move-result v0

    if-eqz v0, :cond_21

    iget-object v0, p0, Lfr/testudo/spacecorsair/mod/ModBriefing$3;->val$v:Landroid/widget/VideoView;

    invoke-virtual {v0}, Landroid/widget/VideoView;->start()V

    .line 131
    :cond_21
    iget-object v0, p0, Lfr/testudo/spacecorsair/mod/ModBriefing$3;->this$0:Lfr/testudo/spacecorsair/mod/ModBriefing;

    const/4 v1, 0x1

    iput-boolean v1, v0, Lfr/testudo/spacecorsair/mod/ModBriefing;->playing:Z

    goto :goto_8
.end method
