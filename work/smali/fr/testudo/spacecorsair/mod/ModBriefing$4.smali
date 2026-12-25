.class Lfr/testudo/spacecorsair/mod/ModBriefing$4;
.super Ljava/lang/Object;
.source "ModBriefing.java"

# interfaces
.implements Landroid/media/MediaPlayer$OnCompletionListener;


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

.field final synthetic val$id:I

.field final synthetic val$v:Landroid/widget/VideoView;


# direct methods
.method constructor <init>(Lfr/testudo/spacecorsair/mod/ModBriefing;Landroid/widget/VideoView;I)V
    .registers 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .prologue
    .line 166
    iput-object p1, p0, Lfr/testudo/spacecorsair/mod/ModBriefing$4;->this$0:Lfr/testudo/spacecorsair/mod/ModBriefing;

    iput-object p2, p0, Lfr/testudo/spacecorsair/mod/ModBriefing$4;->val$v:Landroid/widget/VideoView;

    iput p3, p0, Lfr/testudo/spacecorsair/mod/ModBriefing$4;->val$id:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onCompletion(Landroid/media/MediaPlayer;)V
    .registers 4

    .prologue
    .line 167
    iget-object v0, p0, Lfr/testudo/spacecorsair/mod/ModBriefing$4;->val$v:Landroid/widget/VideoView;

    iget-object v1, p0, Lfr/testudo/spacecorsair/mod/ModBriefing$4;->this$0:Lfr/testudo/spacecorsair/mod/ModBriefing;

    iget-object v1, v1, Lfr/testudo/spacecorsair/mod/ModBriefing;->video:Landroid/widget/VideoView;

    if-ne v0, v1, :cond_19

    iget-object v0, p0, Lfr/testudo/spacecorsair/mod/ModBriefing$4;->this$0:Lfr/testudo/spacecorsair/mod/ModBriefing;

    iget v1, p0, Lfr/testudo/spacecorsair/mod/ModBriefing$4;->val$id:I

    invoke-virtual {v0, v1}, Lfr/testudo/spacecorsair/mod/ModBriefing;->live(I)Z

    move-result v0

    if-eqz v0, :cond_19

    iget-object v0, p0, Lfr/testudo/spacecorsair/mod/ModBriefing$4;->this$0:Lfr/testudo/spacecorsair/mod/ModBriefing;

    const-string v1, "end"

    invoke-virtual {v0, v1}, Lfr/testudo/spacecorsair/mod/ModBriefing;->go(Ljava/lang/String;)V

    :cond_19
    return-void
.end method
