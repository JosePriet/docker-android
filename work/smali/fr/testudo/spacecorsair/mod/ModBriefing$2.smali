.class Lfr/testudo/spacecorsair/mod/ModBriefing$2;
.super Ljava/lang/Object;
.source "ModBriefing.java"

# interfaces
.implements Lfr/testudo/spacecorsair/mod/ModMovie$Events;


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


# direct methods
.method constructor <init>(Lfr/testudo/spacecorsair/mod/ModBriefing;I)V
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .prologue
    .line 162
    iput-object p1, p0, Lfr/testudo/spacecorsair/mod/ModBriefing$2;->this$0:Lfr/testudo/spacecorsair/mod/ModBriefing;

    iput p2, p0, Lfr/testudo/spacecorsair/mod/ModBriefing$2;->val$id:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public ended()V
    .registers 3

    .prologue
    .line 168
    iget-object v0, p0, Lfr/testudo/spacecorsair/mod/ModBriefing$2;->this$0:Lfr/testudo/spacecorsair/mod/ModBriefing;

    iget v1, p0, Lfr/testudo/spacecorsair/mod/ModBriefing$2;->val$id:I

    invoke-virtual {v0, v1}, Lfr/testudo/spacecorsair/mod/ModBriefing;->live(I)Z

    move-result v0

    if-eqz v0, :cond_11

    iget-object v0, p0, Lfr/testudo/spacecorsair/mod/ModBriefing$2;->this$0:Lfr/testudo/spacecorsair/mod/ModBriefing;

    const-string v1, "end"

    invoke-virtual {v0, v1}, Lfr/testudo/spacecorsair/mod/ModBriefing;->go(Ljava/lang/String;)V

    :cond_11
    return-void
.end method

.method public failed()V
    .registers 2

    .prologue
    .line 169
    iget-object v0, p0, Lfr/testudo/spacecorsair/mod/ModBriefing$2;->this$0:Lfr/testudo/spacecorsair/mod/ModBriefing;

    invoke-virtual {v0}, Lfr/testudo/spacecorsair/mod/ModBriefing;->stop()V

    return-void
.end method

.method public ready()V
    .registers 3

    .prologue
    .line 164
    iget-object v0, p0, Lfr/testudo/spacecorsair/mod/ModBriefing$2;->this$0:Lfr/testudo/spacecorsair/mod/ModBriefing;

    iget-object v0, v0, Lfr/testudo/spacecorsair/mod/ModBriefing;->follow:Lfr/testudo/spacecorsair/mod/ModBriefing$Follow;

    invoke-virtual {v0}, Lfr/testudo/spacecorsair/mod/ModBriefing$Follow;->restart()V

    .line 165
    iget-object v0, p0, Lfr/testudo/spacecorsair/mod/ModBriefing$2;->this$0:Lfr/testudo/spacecorsair/mod/ModBriefing;

    const/4 v1, 0x1

    iput-boolean v1, v0, Lfr/testudo/spacecorsair/mod/ModBriefing;->playing:Z

    .line 166
    iget-object v0, p0, Lfr/testudo/spacecorsair/mod/ModBriefing$2;->this$0:Lfr/testudo/spacecorsair/mod/ModBriefing;

    iget-object v0, v0, Lfr/testudo/spacecorsair/mod/ModBriefing;->video:Lfr/testudo/spacecorsair/mod/ModMovie;

    iget-object v1, p0, Lfr/testudo/spacecorsair/mod/ModBriefing$2;->this$0:Lfr/testudo/spacecorsair/mod/ModBriefing;

    iget-object v1, v1, Lfr/testudo/spacecorsair/mod/ModBriefing;->root:Landroid/widget/FrameLayout;

    invoke-virtual {v1}, Landroid/widget/FrameLayout;->hasWindowFocus()Z

    move-result v1

    invoke-virtual {v0, v1}, Lfr/testudo/spacecorsair/mod/ModMovie;->play(Z)V

    .line 167
    return-void
.end method
