.class Lfr/testudo/spacecorsair/mod/ModBriefing$2;
.super Ljava/lang/Object;
.source "ModBriefing.java"

# interfaces
.implements Landroid/media/MediaPlayer$OnErrorListener;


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
    .line 123
    iput-object p1, p0, Lfr/testudo/spacecorsair/mod/ModBriefing$2;->this$0:Lfr/testudo/spacecorsair/mod/ModBriefing;

    iput-object p2, p0, Lfr/testudo/spacecorsair/mod/ModBriefing$2;->val$v:Landroid/widget/VideoView;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onError(Landroid/media/MediaPlayer;II)Z
    .registers 6

    .prologue
    .line 124
    iget-object v0, p0, Lfr/testudo/spacecorsair/mod/ModBriefing$2;->val$v:Landroid/widget/VideoView;

    iget-object v1, p0, Lfr/testudo/spacecorsair/mod/ModBriefing$2;->this$0:Lfr/testudo/spacecorsair/mod/ModBriefing;

    iget-object v1, v1, Lfr/testudo/spacecorsair/mod/ModBriefing;->video:Landroid/widget/VideoView;

    if-ne v0, v1, :cond_d

    iget-object v0, p0, Lfr/testudo/spacecorsair/mod/ModBriefing$2;->this$0:Lfr/testudo/spacecorsair/mod/ModBriefing;

    invoke-virtual {v0}, Lfr/testudo/spacecorsair/mod/ModBriefing;->stop()V

    :cond_d
    const/4 v0, 0x1

    return v0
.end method
